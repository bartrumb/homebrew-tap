class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.30/edgefetch_2.9.30_darwin_arm64.tar.gz"
      sha256 "4f8819fab13eb5e08758306ad35f390d3061d243424d854d3a3533b5d2116f9e"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.30/edgefetch_2.9.30_darwin_amd64.tar.gz"
      sha256 "e313721c0bbf0a6e47ba6c105104b3c9c97ae691dc82b6aa387d77b1734856fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.30/edgefetch_2.9.30_linux_arm64.tar.gz"
      sha256 "28e6c8043b74329324772dd03ad168b41ec35f3d0502dfa8d4e702d9db2ff157"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.30/edgefetch_2.9.30_linux_amd64.tar.gz"
      sha256 "aa8331f34d4cf6f787e502ba25e430ed57f25d03414e2c9c6c7b6891e4c26e03"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
