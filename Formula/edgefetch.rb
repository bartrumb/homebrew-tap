class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.12/edgefetch_2.9.12_darwin_arm64.tar.gz"
      sha256 "92a979be9cf39fee2edcdbe38a10f800ec0965a21f0c7db4394092300c341cef"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.12/edgefetch_2.9.12_darwin_amd64.tar.gz"
      sha256 "33d6bd05753058ac76982e4e4a9591b105cbeb7eea53655e788dd5945aeadcad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.12/edgefetch_2.9.12_linux_arm64.tar.gz"
      sha256 "3234624d89e80ad73da9fe62372128bf8319b5bd83766ebac1a77a3484fe2489"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.12/edgefetch_2.9.12_linux_amd64.tar.gz"
      sha256 "f5f9d8fefa26257156dacb04c32e33289bdc9700f94940c81482e45574057950"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
