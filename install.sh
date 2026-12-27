#!/bin/bash
set -Eeuo pipefail
umask 077
admin=()
if (( EUID != 0 )); then
    command -v sudo >/dev/null || { echo 'Run as root or with a sudo-enabled account.' >&2; exit 1; }
    sudo -v
    admin=(sudo)
fi
[[ -r /etc/os-release && -d /run/systemd/system ]] || { echo 'Requires systemd Linux.' >&2; exit 1; }
. /etc/os-release
case "$ID" in ubuntu|debian) ;; *) echo 'Requires Ubuntu or Debian.' >&2; exit 1;; esac
arch=$(dpkg --print-architecture)
case "$arch" in
  amd64) expected=adf43b7b093e795929a7d982e4faf402a98a621cffd74de1f78041de12ba96f3 ;;
  arm64) expected=706282c599b317cee7048746cd38c691d22bc67d7b8f04f0b18ace3095b05804 ;;
  *) echo 'Unsupported architecture.' >&2; exit 1 ;;
esac
base='https://github.com/shantiashariati1389-bot/VELTRIX-Distribution/releases/download/v3.12.0-preview.1'
file=veltrix-$arch.run
work=$(mktemp -d /var/tmp/veltrix-fetch.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
if ! command -v curl >/dev/null || [[ ! -s /etc/ssl/certs/ca-certificates.crt ]]; then
    "${admin[@]}" apt-get update
    "${admin[@]}" apt-get install -y curl ca-certificates
fi
echo "Downloading VELTRIX for $arch"
curl -q --proto '=https' --proto-redir '=https' --fail --show-error --location --max-redirs 3 --retry 3 --connect-timeout 15 --max-time 1200 --output "$file" "$base/$expected.run"
printf '%s  %s\n' "$expected" "$file" >"$file.sha256"
sha256sum -c - <"$file.sha256"
if [[ -f /opt/veltrix/.managed ]]; then
    "${admin[@]}" bash "$file" --update
else
    "${admin[@]}" bash "$file"
fi
