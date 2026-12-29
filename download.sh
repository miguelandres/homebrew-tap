#!/usr/bin/env bash
set -euo pipefail

repo="${2:-miguelandres/dotfiles-rs}"

if [[ -n "${1:-}" ]]
then
  targets=("$1")
else
  targets=(
    "aarch64-apple-darwin"
    "x86_64-apple-darwin"
    "x86_64-unknown-linux-musl"
    "aarch64-unknown-linux-gnu"
    "armv7-unknown-linux-gnueabihf"
  )
fi

release_json=$(curl -fsSL "https://api.github.com/repos/${repo}/releases/latest")
tag=$(jq -r '.tag_name' <<<"${release_json}")
echo "Latest release: ${tag}"
echo

tmpfile=$(mktemp)
trap 'rm -f "${tmpfile}"' EXIT

for target in "${targets[@]}"
do
  url=$(jq -r --arg t "${target}" '.assets[] | select(.name | contains($t)) | .browser_download_url' <<<"${release_json}" | head -n 1)
  if [[ -z "${url}" ]]
  then
    echo "Warning: no asset found matching '${target}'" >&2
    continue
  fi

  digest=$(jq -r --arg t "${target}" '.assets[] | select(.name | contains($t)) | .digest // empty' <<<"${release_json}" | head -n 1)
  if [[ "${digest}" == sha256:* ]]
  then
    sha="${digest#sha256:}"
  else
    curl -fsSL "${url}" -o "${tmpfile}"
    sha=$(shasum -a 256 "${tmpfile}" | awk '{print $1}')
  fi

  echo "# ${target}"
  echo "url \"${url}\""
  echo "sha256 \"${sha}\""
  echo
done
