class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.34/edgefetch_2.9.34_darwin_arm64.tar.gz"
      sha256 "cc20dd02da504c900647c4ed7186fbbc3d7a2502597e69ac6b5b848458a757b0"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.34/edgefetch_2.9.34_darwin_amd64.tar.gz"
      sha256 "4ad7a973c86d7c9d5f363223fbce20f1a32dcf303da1b0879924f9fdc183bcbc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.34/edgefetch_2.9.34_linux_arm64.tar.gz"
      sha256 "7dee97f3fcd578f8b74c3a212cc5229e0ec2526be53727e2f439c62416108a16"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.34/edgefetch_2.9.34_linux_amd64.tar.gz"
      sha256 "4b762492de78f9888f1a5dd9e6334eeededef647b1c8769d61c4ab44a0f7f38e"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
