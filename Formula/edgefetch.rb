class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.31/edgefetch_2.9.31_darwin_arm64.tar.gz"
      sha256 "08d2a7ec85823f6fd2e0b2ea0569e2a2586209c587b8d29e921d39da6126c6e1"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.31/edgefetch_2.9.31_darwin_amd64.tar.gz"
      sha256 "fb4b364b299d972856776e2e713d5ac98b717dd06eb4e7439fa364a4a7cb1478"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.31/edgefetch_2.9.31_linux_arm64.tar.gz"
      sha256 "4402aeca24aa6baef41927d4dd720409d97a855e853c6085ba1b4529c24fa747"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.31/edgefetch_2.9.31_linux_amd64.tar.gz"
      sha256 "19a3adf1c99a6b0d4edd164957d4846df722945eb1c7088dd619fed32c1407af"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
