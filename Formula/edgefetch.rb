class Edgefetch < Formula
  desc "Self-hosted polite web scraping, search, and MCP server for AI agents"
  homepage "https://edgefetch.dev"
  version "2.9.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.23/edgefetch_2.9.23_darwin_arm64.tar.gz"
      sha256 "ddf32754a031071d1f3d42b287000abb2584ff80748efdb32045df6094d1cc80"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.23/edgefetch_2.9.23_darwin_amd64.tar.gz"
      sha256 "f8aba39a7c35753661654785b4a0cc5765b7bebe2bd28f7296575e9bd9a1eaf1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.23/edgefetch_2.9.23_linux_arm64.tar.gz"
      sha256 "44dc8b906d4dba6556c10c5422542c891f3f5f354abdfdad8b8524838de6b584"
    else
      url "https://github.com/bartrumb/edgefetch/releases/download/v2.9.23/edgefetch_2.9.23_linux_amd64.tar.gz"
      sha256 "2b3e7d1373062b822d8b5f49fa4c49eb19b3d236a4962fd2af9c42e5d6818980"
    end
  end

  def install
    bin.install "edgefetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgefetch --version")
  end
end
