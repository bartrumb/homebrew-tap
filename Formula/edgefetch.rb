class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.9/edgefetch_2.9.9_darwin_arm64.tar.gz"
      sha256 "837c45fb4db0d177161afbc975ef2ac13b3418d73b30089e9bab99e5375623e3"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.9/edgefetch_2.9.9_darwin_amd64.tar.gz"
      sha256 "534a4a8635922972578758ae0616ca32e11448e2b09e72d08ca7a32c2df9b960"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.9/edgefetch_2.9.9_linux_arm64.tar.gz"
      sha256 "2ffa400d91248bb92f267036fbc7d8b5b4ac2e2d68eeb56bbba4b77e54332702"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.9/edgefetch_2.9.9_linux_amd64.tar.gz"
      sha256 "79ae844f1e782082b2361ca8b1c14d5a8e454ddba97b6f28f007c96e8e6fa2bd"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
