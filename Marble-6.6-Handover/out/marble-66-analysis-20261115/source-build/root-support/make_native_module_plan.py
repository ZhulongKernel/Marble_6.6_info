#!/usr/bin/env python3
import json,hashlib
from pathlib import Path
r=Path('<WSL_HOME>/marble66-build-sources-20261115/modules');here=Path(__file__).resolve().parent
steps=[]
def add(path,vars=None,configs=None):
 p='qcom/opensource/'+path if not path.startswith(('nxp/','st/')) else path
 step={'path':p,'make_vars':vars or {},'config_files':configs or []}
 assert (r/p/'Kbuild').is_file(),p
 step['Kbuild_sha256']=hashlib.sha256((r/p/'Kbuild').read_bytes()).hexdigest();steps.append(step)
add('mmrm-driver',{'MMRM_ROOT':'{ROOT}'})
add('securemsm-kernel',{'SSG_MODULE_ROOT':'{ROOT}','CONFIG_DISABLE_TEST_MODULES':'y'})
add('synx-kernel-v1',{'SYNX_ROOT':'{ROOT}'})
add('mm-drivers/sync_fence',{'SYNC_FENCE_ROOT':'{MODULES}/qcom/opensource/mm-drivers/','CONFIG_QCOM_SPEC_SYNC':'m'})
add('mm-drivers/msm_ext_display',{'MSM_EXT_DISPLAY_ROOT':'{MODULES}/qcom/opensource/mm-drivers','CONFIG_MSM_EXT_DISPLAY':'m'})
add('display-drivers',{'DISPLAY_ROOT':'{ROOT}','CONFIG_DRM_MSM':'m'})
add('graphics-kernel',{'KGSL_PATH':'{ROOT}','CONFIG_QCOM_KGSL':'m'})
add('dsp-kernel',{'DSP_ROOT':'{ROOT}'})
add('audio-kernel',{'AUDIO_ROOT':'{ROOT}','MODNAME':'audio_dlkm'})
add('bt-kernel',{'BT_ROOT':'{ROOT}'})
add('camera-kernel',{'CAMERA_KERNEL_ROOT':'{ROOT}','KERNEL_ROOT':'{KERNEL}'})
add('video-driver',{'VIDEO_ROOT':'{ROOT}'})
add('eva-kernel-v1',{'EVA_ROOT':'{ROOT}'})
add('spu-kernel',{'SPU_ROOT':'{ROOT}'})
platform='qcom/opensource/wlan/platform/'
add('wlan/platform',{'WLAN_PLATFORM_ROOT':'{ROOT}'},[platform+x+'/waipio_gki_defconfig' for x in ['cnss2','cnss_genl','cnss_prealloc','cnss_utils']])
add('wlan/qcacld-3.0',{'WLAN_ROOT':'{ROOT}','MODNAME':'qca_cld3','CONFIG_QCA_CLD_WLAN':'m','CONFIG_QCA_CLD_WLAN_PROFILE':'waipio_gki_qca6490','WLAN_COMMON_ROOT':'cmn','WLAN_FW_API':'{MODULES}/qcom/opensource/wlan/fw-api/','WLAN_PLATFORM_INC':'{MODULES}/qcom/opensource/wlan/platform/inc'})
add('datarmnet/core',{'CONFIG_RMNET_DATA':'m'})
for n in ['aps','mem','offload','perf','perf_tether','sch','shs','wlan']:add('datarmnet-ext/'+n)
add('nxp/opensource/driver');add('st/opensource/driver');add('touch-drivers',{'TOUCH_ROOT':'{ROOT}'})
plan={'status':'NATIVE_COMMANDS_PREPARED_NOT_COMPILED','kernel_commit':'225ffe72c6f3d2a285bb682b33157d9b85daf52b','modules_commit':'65014260f19ab34922f2a3a2069a90fc0191bf95','target':'waipio/perf + marble','steps':steps,'limits':['First real build may reveal missing per-driver local_defines/DDK-only source selection; fix explicitly then rerun in a fresh isolated source/output copy','WLAN native Kbuild has parrot-only auto include; pass existing exact waipio configs and qca6490 profile without altering original sources','Do not infer output completeness from these commands; all441 expected filenames, CRC/CFI/signature/cert gates must pass','Bazel DDK build not available without full pinned build/kleaf workspace; native route preserves same effective base headers but needs actual verification']}
for s in steps:
 for name in s['config_files']:assert (r/name).is_file(),name
(here/'native-module-plan.json').write_text(json.dumps(plan,indent=2)+'\n');print(len(steps),'steps prepared; NOT compiled')
