from pathlib import Path
r=Path('<WSL_HOME>/marble66-build-sources-20261115/modules')
for n in ['dsp-kernel','audio-kernel','video-driver','display-drivers','wlan/qcacld-3.0','wlan/platform','camera-kernel','bt-kernel','datarmnet','datarmnet-ext','synx-kernel-v1/msm','eva-kernel-v1/msm','spu-kernel']:
 p=r/'qcom/opensource'/n/'Kbuild';print('\n'+n)
 if p.exists():
  lines=p.read_text().splitlines();print('\n'.join(x for x in lines if any(k in x for k in ['ROOT','include ','obj-','config/','MODNAME']))[:3200])
