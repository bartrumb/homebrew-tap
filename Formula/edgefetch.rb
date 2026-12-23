class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.5/edgefetch_2.9.5_darwin_arm64.tar.gz"
      sha256 "5b1658e3aca04001070ef35da46f3a81bdd8800fddcf6631975b03859b348dfd"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.5/edgefetch_2.9.5_darwin_amd64.tar.gz"
      sha256 "7ea97bd285ea4911b3183a857bfc5083fe5b072f2b884e5cf45662ad60eaa290"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.5/edgefetch_2.9.5_linux_arm64.tar.gz"
      sha256 "d0e13e9b15879a71dc682d73d97061e5f17672beb4689c914da28af87a7297ca"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.5/edgefetch_2.9.5_linux_amd64.tar.gz"
      sha256 "1b282df8a49c8c2b62250129c41175936a57e83df56c04d8d1c12fd4f20b869c"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
