class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.10/edgefetch_2.9.10_darwin_arm64.tar.gz"
      sha256 "73ae269c12c17a2512993398553b37d357b030fcd16b18eaca2e63610e0d03fd"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.10/edgefetch_2.9.10_darwin_amd64.tar.gz"
      sha256 "de659e2a989e28effca75617f5ac8d5b6bf2973cb7f00fda5a45596324095797"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.10/edgefetch_2.9.10_linux_arm64.tar.gz"
      sha256 "45c9a48c41afed36f2f232b76c6ac7f0cbb34cbfaa70a02b0f4a35448a3a49a2"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.10/edgefetch_2.9.10_linux_amd64.tar.gz"
      sha256 "e895576e3cc41292e99f09970e19044869749c6619b38ccd4728123f1ff79640"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
