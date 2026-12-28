class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.29/edgefetch_2.9.29_darwin_arm64.tar.gz"
      sha256 "f46575d3583a955bd9c461119b9698ad82874956568da07bb594bb277a00e478"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.29/edgefetch_2.9.29_darwin_amd64.tar.gz"
      sha256 "ff6531f53629ac230c972623ad5884c4008d7690e558201bbac519cea8babfed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.29/edgefetch_2.9.29_linux_arm64.tar.gz"
      sha256 "ce0a08103bbb3696f46c9eaf0fdfa5c49bdaf7b291e6100914519960d6c33218"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.29/edgefetch_2.9.29_linux_amd64.tar.gz"
      sha256 "0da48dd8f158b8bcf83d7d2753170b7fe770994b94c091d40078cd8a6b50ba2b"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
