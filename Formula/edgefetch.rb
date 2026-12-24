class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.13/edgefetch_2.9.13_darwin_arm64.tar.gz"
      sha256 "ca61ec2ad27730b8b71a3ad091a04d5f1a2bcfd00f1900bb49d2e84d2defc888"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.13/edgefetch_2.9.13_darwin_amd64.tar.gz"
      sha256 "32cad07395bae0fdd91a00046e76ea13fbe8604be04db16f918c643c94df2db3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.13/edgefetch_2.9.13_linux_arm64.tar.gz"
      sha256 "717e4e2ca6c3566b0031943c2126fdaff422753a2b850b296700128774d6a3e3"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.13/edgefetch_2.9.13_linux_amd64.tar.gz"
      sha256 "80c6217f492f7d4a91750dd3f7b43b2452f1802b1c15d72034af4fda8d9a2ea4"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
