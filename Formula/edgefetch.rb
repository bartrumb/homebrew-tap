class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.17/edgefetch_2.9.17_darwin_arm64.tar.gz"
      sha256 "09ea258da2cf305b4f25e46ab7ab15a7b4fedb54d17af5d5c02a8295a966b636"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.17/edgefetch_2.9.17_darwin_amd64.tar.gz"
      sha256 "1d458f7fcb6d7fa64bf2f79a7a6fb4c2013528344c9244da226130e3e706117d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.17/edgefetch_2.9.17_linux_arm64.tar.gz"
      sha256 "92ff690264932da627ec4cd0a4ca6f93d2a3e75964239ee26d0723bd0eddfbef"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.17/edgefetch_2.9.17_linux_amd64.tar.gz"
      sha256 "631c935250e29d8bd2458026f90183855ce48a859a23cb806a4db7e2016c5440"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
