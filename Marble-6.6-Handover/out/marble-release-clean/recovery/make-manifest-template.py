"""Create an intentionally non-passing manifest skeleton from the read-only pinned baseline."""
import json
from pathlib import Path
r=json.loads((Path(__file__).parent/'packing-baseline.json').read_text());print(json.dumps({'baseline_sha256':r['r20_full_sha256'],'kernel_acceptance':{'all_new_module_signatures_verified':False,'crc_and_trust_verified_for_rootless_and_nova':False,'recovery_display_source_verified':False,'report':'','report_sha256':''},'modules':{n:{'purpose':'recovery-frozen-display' if n=='msm_drm.ko' else 'recovery-fastbootd','baseline_sha256':h,'rebuilt_sha256':'','source_revision':''} for n,h in r['required_module_baseline_sha256'].items()}},indent=2))
