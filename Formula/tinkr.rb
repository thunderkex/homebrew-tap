class Tinkr < Formula
  desc "Optimize your agent's context automatically"
  homepage "https://github.com/thunderkex/Tinkr"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-arm64.tar.gz"
      sha256 "d7537a2d8fd1f25f2ce478c20c6698697d3034e14027c150dcae6c72e9472faa"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-x64.tar.gz"
      sha256 "73fb3e23cd7c56c72bcb6447e51cd998287b4da52c27b3579e2c9769e933d33f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-arm64.tar.gz"
      sha256 "9daa706634f0c2f103894a39af07a8bc64c4280eed54cf722387ebe20e510184"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-x64.tar.gz"
      sha256 "724aef4226be283a8347b5a2532c87d3bed0dcf957891bb065dc37f7d6839952"
    end
  end

  def install
    bin.install "tinkr"
    bin.install "tinkr-proxy"
  end

  test do
    assert_match "tinkr", shell_output("#{bin}/tinkr --version")
  end
end
