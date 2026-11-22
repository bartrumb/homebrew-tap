class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.1/edgefetch_2.7.1_darwin_arm64.tar.gz"
      sha256 "0847dd5ed9eec723e607fd70b2fdb1288d1716abea2b06c978709a5357c39c87"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.1/edgefetch_2.7.1_darwin_amd64.tar.gz"
      sha256 "e15c798e53f023b99b0940108058a3f77938f2072357b5b1181c1918fbd30342"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.1/edgefetch_2.7.1_linux_arm64.tar.gz"
      sha256 "ff1a95d037782f11267e80baae747393a2f7be4e6afb9e25233c4133139080c4"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.1/edgefetch_2.7.1_linux_amd64.tar.gz"
      sha256 "8c15b6d5ede1a9b87e37bfe7854e6a32041ddccefa0f9dcd24bfbfb51d672c11"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match "2.7.1", shell_output("#{bin}/edgefetch --version")
  end
end