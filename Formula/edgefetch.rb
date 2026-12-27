class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.25/edgefetch_2.9.25_darwin_arm64.tar.gz"
      sha256 "20d7e8a00e148240e8c7f19339d10be7a600600a67c41de3ff20adcbad253813"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.25/edgefetch_2.9.25_darwin_amd64.tar.gz"
      sha256 "a762c4ea440f6452986cc259114f77994613137d1096c447e05ce6b16bfca8c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.25/edgefetch_2.9.25_linux_arm64.tar.gz"
      sha256 "aa7efd799a72d8b836d2a031b915a050be3cc9ffd8249f66f633dc1b12158389"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.25/edgefetch_2.9.25_linux_amd64.tar.gz"
      sha256 "363978b5736551124f115c438a29caec12e67120f5c23181d7396c5919dbbe1c"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
