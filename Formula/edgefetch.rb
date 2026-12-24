class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.15/edgefetch_2.9.15_darwin_arm64.tar.gz"
      sha256 "5e2296efdb3a7066b244ccc1b97cbafd1ff59bb3c422d910123d16ec395393c9"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.15/edgefetch_2.9.15_darwin_amd64.tar.gz"
      sha256 "0b3fdf96674f24ddc2c4956fd209c363a90d37859d6a094fd8e8d0804bc1f043"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.15/edgefetch_2.9.15_linux_arm64.tar.gz"
      sha256 "f13caccc71929dda46fc20801ca704565d77e805535108b63f29fb271c7e97b1"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.15/edgefetch_2.9.15_linux_amd64.tar.gz"
      sha256 "a7023b515a41bd06cc848e08c4f6ec539944eaa1069f4d5036cd743249d64a7c"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
