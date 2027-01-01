class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.35/edgefetch_2.9.35_darwin_arm64.tar.gz"
      sha256 "810c696f2c5ed66b465473a31277f2c19d0228ad8cac940124146ad7d2123237"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.35/edgefetch_2.9.35_darwin_amd64.tar.gz"
      sha256 "c23db8828387385c1c41b3ddd60ce7f56c3f51699c0189a8c709e303072355ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.35/edgefetch_2.9.35_linux_arm64.tar.gz"
      sha256 "36af4d2d983527f566799576aae7043f0df90a48c601f59f011197f8c3b2dcc8"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.35/edgefetch_2.9.35_linux_amd64.tar.gz"
      sha256 "e09cbe8b43f9fdf3dd726384262ed22e1256ff20d8564f10f40f12f8fdd6255b"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
