#!/bin/bash
set -euo pipefail
mkdir -p /mnt/marble-blfix-independent /mnt/marble-blfix-base-independent
if mountpoint -q /mnt/marble-blfix-independent; then echo 'Independent mount occupied' >&2; exit 1; fi
mount -t erofs -o ro,loop <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/candidate-v7-backlight-fix/vendor.img /mnt/marble-blfix-independent
trap 'umount /mnt/marble-blfix-independent; umount /mnt/marble-blfix-base-independent' EXIT
mount -t erofs -o ro,loop <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/candidate-v7-module-loader/vendor.img /mnt/marble-blfix-base-independent
python3 <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/backlight-hal-audit/audit_final_candidate.py --candidate <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/candidate-v7-backlight-fix --old-mount /mnt/marble-blfix-base-independent --new-mount /mnt/marble-blfix-independent
