class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.16/edgefetch_2.9.16_darwin_arm64.tar.gz"
      sha256 "ffaa267a9e807447c1008d3031e6b0d80f314d9efb4cbe53126787a04752c868"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.16/edgefetch_2.9.16_darwin_amd64.tar.gz"
      sha256 "0743a96a148a553a5ef2bfa957ce7c7cf3553d194ed59c78c963e70af383b1d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.16/edgefetch_2.9.16_linux_arm64.tar.gz"
      sha256 "bf4a440473a05f1a24cd17cb613f131d3d511db30b933993725bc01bd57f22b4"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.16/edgefetch_2.9.16_linux_amd64.tar.gz"
      sha256 "b86fed789c8c65edbf9aad8c804c153b92412f10ec35ea78ef4481958cc38482"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
