class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.14/edgefetch_2.9.14_darwin_arm64.tar.gz"
      sha256 "c57ca9f709b08af8296d4ccb95c605fc1b706e1c533e5c98b0baeae1dd001f17"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.14/edgefetch_2.9.14_darwin_amd64.tar.gz"
      sha256 "d915a5db1f9f05b865af184b187dd7960f040d996f67120ae75223ea4f784ed1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.14/edgefetch_2.9.14_linux_arm64.tar.gz"
      sha256 "81072bcbe48d037c1da5335ee39912864bf92954dccdeb65bdcc688ca57deda5"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.14/edgefetch_2.9.14_linux_amd64.tar.gz"
      sha256 "f223fc796798bd6f660d1b879c87b2302108778525bd2b6399b2a62398554bc1"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
