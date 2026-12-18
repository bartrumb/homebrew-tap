class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.3/edgefetch_2.9.3_darwin_arm64.tar.gz"
      sha256 "16e014efab1db56103dc88d24105b32ed7792e4611eee8e6212fd2387558a3c2"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.3/edgefetch_2.9.3_darwin_amd64.tar.gz"
      sha256 "6eae75e0f30f19a5962725bf911217109c5e018e2680fe562f2e5ece476f7402"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.3/edgefetch_2.9.3_linux_arm64.tar.gz"
      sha256 "b52946f06929a32d9d45aab756338907a1ffb18194d0c292c6d5c06f317100e2"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.3/edgefetch_2.9.3_linux_amd64.tar.gz"
      sha256 "23ff47c0e839f9d73e5e50d39d09c2d631c3ef48a0735263c9492aad0411701f"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
