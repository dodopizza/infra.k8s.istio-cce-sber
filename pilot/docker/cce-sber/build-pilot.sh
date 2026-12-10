#!/usr/bin/env bash
set -euo pipefail

output_dir=${1:?Usage: build-pilot.sh OUTPUT_DIR VERSION REVISION}
version=${2:?Missing image version}
revision=${3:?Missing source revision}
repo_root=$(git rev-parse --show-toplevel)

mkdir -p "$output_dir"
output_dir=$(cd "$output_dir" && pwd)
cd "$repo_root"

version_pkg=istio.io/istio/pkg/version
GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -trimpath -buildvcs=false \
  -ldflags "-s -w -X $version_pkg.buildVersion=$version -X $version_pkg.buildGitRevision=$revision -X $version_pkg.buildStatus=Clean -X $version_pkg.buildOS=linux -X $version_pkg.buildArch=amd64" \
  -o "$output_dir/pilot-discovery" ./pilot/cmd/pilot-discovery
