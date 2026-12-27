class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.28/edgefetch_2.9.28_darwin_arm64.tar.gz"
      sha256 "f27fe6b80ca13b759d31da23a11584e4e03b0158b0a263f754732878f2cca9a8"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.28/edgefetch_2.9.28_darwin_amd64.tar.gz"
      sha256 "cbccfb7d23a4e9f729e00434c4f91bca2dad7bca14a23880efc3363b07260b79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.28/edgefetch_2.9.28_linux_arm64.tar.gz"
      sha256 "9c02f9fe4d753e09ab1c1d3ea279e0b3fcde31d468d63002d0ce6c6fd3f46916"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.28/edgefetch_2.9.28_linux_amd64.tar.gz"
      sha256 "361dbdcff4dec31e52f538b775fba51a575985b0280c369d11f598deafa5cdf6"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
