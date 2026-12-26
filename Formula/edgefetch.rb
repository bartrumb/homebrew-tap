class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.21/edgefetch_2.9.21_darwin_arm64.tar.gz"
      sha256 "d8a8ecb65a7d82e15257c9afb6dee45cf1d69c8d2cbee83cafa27128b5882682"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.21/edgefetch_2.9.21_darwin_amd64.tar.gz"
      sha256 "78766d6181250fdd69b67119cd0bc41b06be40a26d32811428ef6208aed5bab4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.21/edgefetch_2.9.21_linux_arm64.tar.gz"
      sha256 "87c112281a19f187f4d7eebcb689652737df83fb08f184ad6040c554e7b06a2c"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.21/edgefetch_2.9.21_linux_amd64.tar.gz"
      sha256 "168565c74a04fbd4e5113a32e709a7fc5efa5554ace9c1b19574dd8f98a5885c"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
