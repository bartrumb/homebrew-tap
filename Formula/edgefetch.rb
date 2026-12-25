class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.19/edgefetch_2.9.19_darwin_arm64.tar.gz"
      sha256 "9d1706d1ba6f0038e40b9944d1059f590b6b9f2c49739e69b1b78e64deb1335f"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.19/edgefetch_2.9.19_darwin_amd64.tar.gz"
      sha256 "0da2d4238a4d4fd4c0aa5ac2733eaf876f68ef9843b2f1e989140c94a01c3d05"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.19/edgefetch_2.9.19_linux_arm64.tar.gz"
      sha256 "8c8b7aa2d55242025a4c5860020e81a08549f97dedb537d285582f961ed9e2be"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.19/edgefetch_2.9.19_linux_amd64.tar.gz"
      sha256 "753e49aa9a7dad31b22d064425e04a538f5bb999da3bc1660026c97f9a97abea"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
