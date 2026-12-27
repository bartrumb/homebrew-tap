class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.26/edgefetch_2.9.26_darwin_arm64.tar.gz"
      sha256 "e0ba6ae3c66552763d8044c0c648de52af104860095ca78226eefe63d54df5fc"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.26/edgefetch_2.9.26_darwin_amd64.tar.gz"
      sha256 "82254cd769ac4b402aa06c57d3ad57956a8e2da751b3bc09be8f8f4e07d79397"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.26/edgefetch_2.9.26_linux_arm64.tar.gz"
      sha256 "fe1903af326c0f2edacc1adcdf40040ef3653ec1a44cbbef2afd0caeb6a9a158"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.26/edgefetch_2.9.26_linux_amd64.tar.gz"
      sha256 "25824704b9896f785023d28b81649803525f7594af7eb30e302492088c9c71e7"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
