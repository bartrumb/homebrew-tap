#!/usr/bin/env bash
# Writes Formula/edgefetch.rb for a release of bartrumb/edgefetch. Usage: ./update.sh [vX.Y.Z]  (default: latest)
set -euo pipefail
shopt -s inherit_errexit # a failed check inside $(...) must stop the script
cd "$(dirname "$0")"

repo=bartrumb/edgefetch
tag=${1:-$(gh release view -R "$repo" --json tagName --jq .tagName)}
version=${tag#v}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "not a release version: $tag" >&2; exit 1; }

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
gh release download "$tag" -R "$repo" -D "$dir" -p checksums.txt -p '*_darwin_*.tar.gz' -p '*_linux_amd64.tar.gz' -p '*_linux_arm64.tar.gz'
(cd "$dir" && sha256sum --check --ignore-missing --strict checksums.txt)

# block <os> <arch> <indent>: url and sha256 lines for one archive, after checking where it was built.
block() {
  local file="edgefetch_${version}_$1_$2.tar.gz"
  gh attestation verify "$dir/$file" -R "$repo" >&2
  printf '      url "https://github.com/%s/releases/download/%s/%s"\n' "$repo" "$tag" "$file"
  printf '      sha256 "%s"\n' "$(sha256sum "$dir/$file" | cut -d' ' -f1)"
}

darwin_arm=$(block darwin arm64)
darwin_intel=$(block darwin amd64)
linux_arm=$(block linux arm64)
linux_intel=$(block linux amd64)

cat > Formula/edgefetch.rb <<RUBY
class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "$version"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
$darwin_arm
    else
$darwin_intel
    end
  end

  on_linux do
    if Hardware::CPU.arm?
$linux_arm
    else
$linux_intel
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
RUBY
echo "Formula/edgefetch.rb is at $version"
