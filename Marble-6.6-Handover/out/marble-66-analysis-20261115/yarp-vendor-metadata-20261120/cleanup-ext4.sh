#!/bin/bash
set -Eeuo pipefail
e=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/yarp-vendor-metadata-20261120
scratch=$(<"$e/wslscratch.txt")
[[ "$scratch" =~ ^/var/tmp/marble-vendor-meta\.[a-zA-Z0-9]{6}$ ]]
test ! -L "$scratch" && test "$(realpath "$scratch")" = "$scratch"
test "$(findmnt -n -o FSTYPE -T "$scratch")" = ext4
if findmnt -rn -o TARGET | awk -v p="$scratch" '$0==p || index($0,p"/")==1 {a=1} END{exit !a}'; then exit 23; fi
du -shx "$scratch"
rm -rf --one-file-system -- "$scratch"
test ! -e "$scratch"
echo WSL_SCRATCH_CLEANED
