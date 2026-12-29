class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.32/edgefetch_2.9.32_darwin_arm64.tar.gz"
      sha256 "e65db24b5d94d6e4143846a90c68778a0ea3fd51cc433dd71fc953135860489a"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.32/edgefetch_2.9.32_darwin_amd64.tar.gz"
      sha256 "30af7c1f98a50659a96f4e87ec34f8f2ac818be1c530710e484d1c6710bdf496"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.32/edgefetch_2.9.32_linux_arm64.tar.gz"
      sha256 "d45d50da4a95a399fac081bd2f3ef877035d44fc90c4b53ef2b032add4d5c1cd"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.32/edgefetch_2.9.32_linux_amd64.tar.gz"
      sha256 "e384f4c1f6560842d93fc99cc63161905dd61e5ab506457103555636a6fd4da6"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
