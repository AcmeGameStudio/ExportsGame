#!/usr/bin/env python3
"""Recover compiled GLES3 programs from the original package, never from DummyShader exports.

Requires UnityPy. Input assets remain read-only; source hashes and selected variants
are retained alongside the recovered text for a reviewable URP port.
"""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import re
import struct
import UnityPy
from UnityPy.helpers import CompressionHelper

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / '.unity_resource_work/Hexa_Sort/com.gamebrain.hexasort/assets/bin/Data'
OUT = ROOT / 'docs/binary-analysis/compiled-shader-recovery'


def inspect(path):
    found = []
    try:
        env = UnityPy.load(str(path))
        for obj in env.objects:
            if obj.type.name != 'Shader':
                continue
            shader = obj.read()
            found.append(dict(name=shader.m_ParsedForm.m_Name, file=path.name, path_id=obj.path_id))
    except (ValueError, EOFError, struct.error, UnicodeDecodeError):
        pass  # Non-serialized stream files are not shader candidates.
    return found


def decode(record):
    position = 24
    count = struct.unpack_from('<I', record, position)[0]
    if count >= 64:
        return None
    position += 4
    keywords = []
    for _ in range(count):
        length = struct.unpack_from('<I', record, position)[0]
        position += 4
        if not 0 < length < 256:
            return None
        keywords.append(record[position:position + length].rstrip(b'\0').decode('ascii'))
        position = (position + length + 3) & ~3
    size = struct.unpack_from('<I', record, position)[0]
    position += 4
    if position + size > len(record):
        return None
    payload = record[position:position + size].rstrip(b'\0')
    if not payload.startswith(b'#ifdef VERTEX') or b'#ifdef FRAGMENT' not in payload:
        return None
    return keywords, payload


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--all-variants', action='store_true', help='Write every recovered GLSL variant; default retains representative passes and all hashes.')
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    retained = set()
    cache = OUT / 'shader-index.json'
    if cache.exists():
        inventory = json.loads(cache.read_text())
        known = {item['file'] for item in inventory}
        for path in DATA.iterdir():
            if path.name.endswith('.split0') and path.name not in known:
                inventory.extend(inspect(path))
        cache.write_text(json.dumps(sorted(inventory, key=lambda x: x['name']), indent=2) + '\n')
    else:
        inventory = []
        files = [p for p in DATA.iterdir() if p.is_file() and
                 (re.fullmatch('[0-9a-f]{32}', p.name) or p.name.endswith('.split0'))]
        with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
            for found in pool.map(inspect, files):
                inventory.extend(found)
        cache.write_text(json.dumps(sorted(inventory, key=lambda x: x['name']), indent=2) + '\n')
    exported_names = set()
    manifest = json.loads((ROOT.parent / 'docs/hexa-presentation-source/manifest.json').read_text())
    source = ROOT / 'extracted_game_models/ExportedProject/Assets'
    for path in manifest['shaders']:
        exported_names.add(re.search(r'Shader "([^"]+)"', (source / path).read_text())[1])
    records = []
    for item in inventory:
        if item['name'] not in exported_names:
            continue
        env = UnityPy.load(str(DATA / item['file']))
        obj = next(o for o in env.objects if o.path_id == item['path_id'])
        shader = obj.read()
        record = dict(item, raw_sha256=hashlib.sha256(obj.get_raw_data()).hexdigest(), platforms=shader.platforms, variants=[])
        for platform_index, platform in enumerate(shader.platforms):
            if platform != 9:
                continue
            for segment_index, (offset, packed_size, size) in enumerate(zip(shader.offsets[platform_index],
                    shader.compressedLengths[platform_index], shader.decompressedLengths[platform_index])):
                blob = bytes(shader.compressedBlob)[offset:offset + packed_size]
                data = CompressionHelper.decompress_lz4(blob, size)
                assert len(data) == size
                count = struct.unpack_from('<I', data)[0]
                for index in range(count):
                    start, length, segment = struct.unpack_from('<III', data, 4 + 12 * index)
                    if segment != segment_index or start + length > len(data):
                        continue
                    body = data[start:start + length]
                    if b'#ifdef VERTEX' not in body:
                        continue
                    result = decode(body)
                    if result is None:
                        continue
                    keywords, program = result
                    filename = re.sub(r'[^A-Za-z0-9_-]', '_', item['name']) + f'-{index}.glsl'
                    keep = args.all_variants or not keywords or keywords == ['EVALUATE_SH_VERTEX'] or (item['name'] == 'FlatKit/Stylized Surface' and index == 354)
                    if keep:
                        (OUT / filename).write_bytes(program)
                        retained.add(filename)
                    record['variants'].append(dict(index=index, keywords=keywords, export=filename, retained=keep,
                        sha256=hashlib.sha256(program).hexdigest(), bytes=len(program)))
        records.append(record)
        print(item['name'], len(record['variants']), flush=True)
    for old in OUT.glob('*.glsl'):
        if old.name not in retained:
            old.unlink()
    (OUT / 'evidence.json').write_text(json.dumps(records, indent=2) + '\n')
    print('Recovered', len(records), 'original shaders from', len(inventory), 'indexed shaders.')


if __name__ == '__main__':
    main()
