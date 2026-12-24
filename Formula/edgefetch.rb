class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.11/edgefetch_2.9.11_darwin_arm64.tar.gz"
      sha256 "d7b43cda19b5eb2cc47f3bd48580093de25aaf8c7f8fb7f05d907e2bc123ca94"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.11/edgefetch_2.9.11_darwin_amd64.tar.gz"
      sha256 "115c687eaa7da7e954ed5638307064d1d7c99baf1cb9fcff05953ce17b0452ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.11/edgefetch_2.9.11_linux_arm64.tar.gz"
      sha256 "024a8bf23c35967579b27974f5fc66f9e30b5e93cbeef552942e30a52b48d0fc"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.11/edgefetch_2.9.11_linux_amd64.tar.gz"
      sha256 "a5cc9d611878db3c9d278b86c6485be6c60d2fb72b7a0de5e872f72a3e2ca5a3"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
