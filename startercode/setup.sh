#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

install_conda() (
    if command -v conda >/dev/null 2>&1; then
        printf 'Conda is already available.\n'
        return
    fi

    local prefix="$HOME/miniforge3"
    if [[ ! -x "$prefix/bin/conda" ]]; then
        if [[ -e "$prefix" || -L "$prefix" ]]; then
            printf 'Conda setup cannot use the existing path: %s\n' "$prefix" >&2
            return 1
        fi

        local releases=https://github.com/conda-forge/miniforge/releases
        local arch release_url version checksum tmp installer asset_url
        local curl_flags=(--fail --silent --show-error --location --proto '=https')
        arch=$(uname -m)
        case "$(uname -s)/$arch" in
            Linux/x86_64|Linux/aarch64) ;;
            *) printf 'Conda setup supports Linux x86_64 and aarch64 only.\n' >&2; return 1 ;;
        esac

        # Resolve latest once so the installer and checksum come from the same release.
        release_url=$(curl "${curl_flags[@]}" --head --output /dev/null \
            --write-out '%{url_effective}' "$releases/latest")
        version=${release_url#"$releases/tag/"}
        if [[ $release_url != "$releases/tag/"* || ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+-[0-9]+$ ]]; then
            printf 'Could not resolve the latest Miniforge release.\n' >&2
            return 1
        fi

        tmp=$(mktemp -d)
        trap 'rm -rf -- "$tmp"' EXIT
        installer="Miniforge3-$version-Linux-$arch.sh"
        asset_url="$releases/download/$version/$installer"
        curl "${curl_flags[@]}" --output "$tmp/$installer.sha256" "$asset_url.sha256"
        read -r checksum _ < "$tmp/$installer.sha256"
        if [[ ! $checksum =~ ^[[:xdigit:]]{64}$ ]]; then
            printf 'Invalid checksum for Miniforge %s.\n' "$version" >&2
            return 1
        fi
        curl "${curl_flags[@]}" --output "$tmp/$installer" "$asset_url"
        (cd -- "$tmp" && printf '%s  %s\n' "$checksum" "$installer" | sha256sum -c -)
        bash "$tmp/$installer" -b -p "$prefix"
    fi
    printf '%s\n' 'To use Conda in this shell, run: source "$HOME/miniforge3/etc/profile.d/conda.sh"'
)

usage() {
    printf 'Usage: bash setup.sh [--with-conda | --conda-only]\n'
}

case "$#:${1-}" in
    0:|1:--with-conda) ;;
    1:--conda-only)
        install_conda
        printf 'Conda is ready. Create or activate your lab environment before installing requirements.txt.\n'
        exit 0
        ;;
    1:-h|1:--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
esac

python3 -m pip install --user -r requirements.txt
if [[ ${1-} == --with-conda ]]; then
    install_conda
fi
printf 'Lab setup complete. Run your assignment with python3.\n'
