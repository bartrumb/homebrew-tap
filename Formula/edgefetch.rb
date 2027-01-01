class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.36/edgefetch_2.9.36_darwin_arm64.tar.gz"
      sha256 "ed079ba0cfec847ce68e0d4d6427c0d81269dfc7e70d12c60ab1ac7553369d1c"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.36/edgefetch_2.9.36_darwin_amd64.tar.gz"
      sha256 "c3827813f524ae604973755943db545de46be5d625d257fa6d045060d546abc3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.36/edgefetch_2.9.36_linux_arm64.tar.gz"
      sha256 "63b3d3b23cbdc2aabf78b0e97a8a85ce0e6d052f2a657031ec4cd21f08b9956e"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.36/edgefetch_2.9.36_linux_amd64.tar.gz"
      sha256 "3d8eedc8033bf4702e3fed5f54caafb6d9d2dedf31532cf885521a349ce4dbcc"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
