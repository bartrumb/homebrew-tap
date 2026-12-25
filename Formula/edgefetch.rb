class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.20/edgefetch_2.9.20_darwin_arm64.tar.gz"
      sha256 "ead2c0341fc1ca941bd33f648f83e35ab24036b4ec458d0de2b02ff27fd5d002"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.20/edgefetch_2.9.20_darwin_amd64.tar.gz"
      sha256 "82e7bf0199ddfdabac1d50ecbf6dc28a762def9775116fa72474f6c9d8ef7d5f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.20/edgefetch_2.9.20_linux_arm64.tar.gz"
      sha256 "9f2cbec1ba0c529034d8657f0b6da864bce4cb0f26f5e634cc704b8b5e60e66e"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.20/edgefetch_2.9.20_linux_amd64.tar.gz"
      sha256 "2128699b7fdc2d66af770380f1c8a852a53a9a76151b03299be2152dbbafe983"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
