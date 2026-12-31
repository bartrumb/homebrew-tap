class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.33/edgefetch_2.9.33_darwin_arm64.tar.gz"
      sha256 "5ab9ebe8a01c2a6d171b349b25c2be33d9903c31dbd7edd61680f6d39ec4da5d"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.33/edgefetch_2.9.33_darwin_amd64.tar.gz"
      sha256 "fb824a76c5b8bc506d92867d1ec697425467a9f941c47eead71cfcf5192a7bec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.33/edgefetch_2.9.33_linux_arm64.tar.gz"
      sha256 "1c1350fdeb722dd072594169c11140f663afbd827278c874a35f91b3d125b098"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.33/edgefetch_2.9.33_linux_amd64.tar.gz"
      sha256 "e32aa936d20372c55a4da9a590b43fb31185a98218c1b1db145eed9db2c7ca0e"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
