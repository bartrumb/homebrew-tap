class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.0/edgefetch_2.7.0_darwin_arm64.tar.gz"
      sha256 "cc31a12022e6520b8638cb13b3400c26c6677b694c721dd17c1606fb9f4ca9d4"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.0/edgefetch_2.7.0_darwin_amd64.tar.gz"
      sha256 "b763ba1e37c89a566d51721684419ab4c03babeb86b177ba84c9c9e96d0bf192"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.0/edgefetch_2.7.0_linux_arm64.tar.gz"
      sha256 "df32dcc7fca42b7fcbf22399ed324fb4ba3d491fe9d8cccf815b92eeeb4beb40"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.7.0/edgefetch_2.7.0_linux_amd64.tar.gz"
      sha256 "a71593e0fff1132257844018da85276b9c48c3d8a10e6d1121531ad61f6b9c2d"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match "2.7.0", shell_output("#{bin}/edgefetch --version")
  end
end
