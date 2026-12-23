class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.7/edgefetch_2.9.7_darwin_arm64.tar.gz"
      sha256 "d88c84c9ea134606c99dde637db27d57358da68601b7392071f5243e2eb644d4"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.7/edgefetch_2.9.7_darwin_amd64.tar.gz"
      sha256 "4614315b747ef6733abddc686c2efcccb7e05b031ed28566e4928dfcaea0bf38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.7/edgefetch_2.9.7_linux_arm64.tar.gz"
      sha256 "f1b88683034420a3863035cc9015304fa18d59d787ccff34b8dd1e52f5a78bda"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.7/edgefetch_2.9.7_linux_amd64.tar.gz"
      sha256 "2e31c5542218fdd0609bc43e828e375da51d29ca2248d27f911e671287021f25"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
