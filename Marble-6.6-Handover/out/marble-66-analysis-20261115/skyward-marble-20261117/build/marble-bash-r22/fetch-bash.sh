#!/bin/bash
set -eu
job=${1:-$(mktemp -d /var/tmp/marble-bash-r22.XXXXXX)}
echo "$job"
cd "$job"
mkdir -p lists/partial
printf '%s\n' 'deb [arch=arm64 signed-by=/usr/share/keyrings/ubuntu-archive-keyring.gpg] https://ports.ubuntu.com/ubuntu-ports resolute universe' > arm64.list
opts=(-o APT::Architecture=arm64 -o APT::Architectures=arm64 -o Dir::Etc::sourcelist="$PWD/arm64.list" -o Dir::Etc::sourceparts=- -o Dir::State::lists="$PWD/lists" -o Dir::Cache::pkgcache= -o Dir::Cache::srcpkgcache= -o Acquire::Languages=none -o Acquire::Retries=1)
apt-get "${opts[@]}" update --error-on=any
apt-get "${opts[@]}" download bash-static:arm64
dpkg-deb -x ./bash-static_*_arm64.deb package
sha256sum ./bash-static_*_arm64.deb
