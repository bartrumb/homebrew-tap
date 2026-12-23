class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.6/edgefetch_2.9.6_darwin_arm64.tar.gz"
      sha256 "442659e3ad41aae6d4dddb172063e8f1e5f0949679921dc3a5b78c7e6259dcfd"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.6/edgefetch_2.9.6_darwin_amd64.tar.gz"
      sha256 "959c59259896667518da375ce9513777b9e98a798695c0345dd377e6c06e655c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.6/edgefetch_2.9.6_linux_arm64.tar.gz"
      sha256 "bce941856aa57633d726c28b6cc73bc127801eeb036de98d30aae733d536a655"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.6/edgefetch_2.9.6_linux_amd64.tar.gz"
      sha256 "17020e1a4688da09a6e35d4e4f4122866e073521e4f1556cb4eadc534a313a6f"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
