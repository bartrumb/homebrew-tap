class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.8/edgefetch_2.9.8_darwin_arm64.tar.gz"
      sha256 "5466a50890f2dfcdcce4c343400c0185b7e8663f84c1ff0f42111a2758134a40"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.8/edgefetch_2.9.8_darwin_amd64.tar.gz"
      sha256 "6ce60a9e915a8154c0c5418b2b5e9d8d5d27b460a1369494255b8a8dd8e7ec13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.8/edgefetch_2.9.8_linux_arm64.tar.gz"
      sha256 "049b08f9505061ca23fb29d16b88ca776c3b3828a53c0df3b0c7b17e017f10a9"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.8/edgefetch_2.9.8_linux_amd64.tar.gz"
      sha256 "6ecc4baba5dbec4fdb818a2212ebceb4108f741eadd88376f7935701886504ab"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
