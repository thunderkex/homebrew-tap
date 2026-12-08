class Tinkr < Formula
  desc "Optimize your agent's context automatically"
  homepage "https://github.com/thunderkex/Tinkr"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-arm64.tar.gz"
      sha256 "54c47c11d99d32e647a76f02c0bcae0157c0419a3dca5f06795a3ddb5c6e7e83"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-x64.tar.gz"
      sha256 "2100c98a771b45f7ad31a3e57a6f0431a6f426c4ddfd62aa4422297b951b0146"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-arm64.tar.gz"
      sha256 "896fe92700fcec19eeca644f328b63726c0ef4cf47492a6bce6de512f9738618"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-x64.tar.gz"
      sha256 "f280a486cba01ee9b5159faf04539dd27fec09f84101a50abd67d9468dbe164a"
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
