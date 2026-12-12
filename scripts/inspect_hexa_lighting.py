#!/usr/bin/env python3
"""Read original lighting/color-space facts; reconstructed ProjectSettings are not authoritative."""
import hashlib
import json
from pathlib import Path
import UnityPy

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / '.unity_resource_work/Hexa_Sort/com.gamebrain.hexasort/assets/bin/Data'
OUT = ROOT / 'docs/binary-analysis/compiled-shader-recovery'

def main():
    manager = DATA / 'globalgamemanagers'
    facts = {'source': str(manager.relative_to(ROOT)), 'sha256': hashlib.sha256(manager.read_bytes()).hexdigest()}
    for obj in UnityPy.load(str(manager)).objects:
        if obj.type.name in ('PlayerSettings', 'GraphicsSettings'):
            # UnityPy 1.25.4 leaves a four-byte tail in PlayerSettings on this package.
            data = obj.read_typetree(check_read=False)
            keys = ('m_ActiveColorSpace','m_ColorGamuts') if obj.type.name == 'PlayerSettings' else ('m_LightsUseLinearIntensity','m_LightsUseColorTemperature')
            facts[obj.type.name] = {key: data[key] for key in keys}
    scene = next(o for o in UnityPy.load(str(DATA / 'level1')).objects if o.type.name == 'RenderSettings').read_typetree()
    facts['game_scene_render_settings'] = {k:v for k,v in scene.items() if 'Ambient' in k or 'Reflection' in k or 'Skybox' in k}
    facts['source_unity_version'] = '6000.3.5f2'
    (OUT / 'raw-lighting-settings.json').write_text(json.dumps(facts, indent=2)+'\n')
    properties = []
    for record in json.loads((OUT / 'evidence.json').read_text()):
        shader = next(o for o in UnityPy.load(str(DATA / record['file'])).objects if o.path_id == record['path_id']).read()
        passes = [p for sub in shader.m_ParsedForm.m_SubShaders for p in sub.m_Passes]
        forward = next((p for p in passes if dict(p.m_State.m_Tags.tags).get('LIGHTMODE','') in ('UniversalForward','UniversalForwardOnly')),passes[0])
        state = forward.m_State
        def value(v): return {'property':v.name,'default':v.val}
        properties.append({'shader':record['name'],'properties':[{'name':p.m_Name,'type':p.m_Type,'flags':p.m_Flags} for p in shader.m_ParsedForm.m_PropInfo.m_Props],
            'forward_state':{'name':state.m_Name,'tags':dict(state.m_Tags.tags),'_SrcBlend':value(state.rtBlend0.srcBlend),'_DstBlend':value(state.rtBlend0.destBlend),'_SrcBlendAlpha':value(state.rtBlend0.srcBlendAlpha),'_DstBlendAlpha':value(state.rtBlend0.destBlendAlpha),'_ZWrite':value(state.zWrite),'_Cull':value(state.culling),'_AlphaToMask':value(state.alphaToMask)}})
    (OUT / 'raw-shader-properties.json').write_text(json.dumps(properties, indent=2)+'\n')
    print('Raw color space', facts['PlayerSettings']['m_ActiveColorSpace'], '; shader property inventories',len(properties))

if __name__ == '__main__':
    main()
