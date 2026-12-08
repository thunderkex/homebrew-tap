class Tinkr < Formula
  desc "Optimize your agent's context automatically"
  homepage "https://github.com/thunderkex/Tinkr"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-arm64.tar.gz"
      sha256 "e0793aa4f716ee430c566892a1814b5935564a0c74e4c35971ddcfc26a8896e3"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-darwin-x64.tar.gz"
      sha256 "30bb6b0b8cfbcbf2251fbb27f4445461889807ef72e84115946fb9030062c7bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-arm64.tar.gz"
      sha256 "45faa6e7613475246d668fdcdb1f2ffc91f3099269e772492dee5b5decd21fcf"
    end
    on_intel do
      url "https://github.com/thunderkex/Tinkr/releases/download/v1.1.0/tinkr-1.1.0-linux-x64.tar.gz"
      sha256 "2b59cc7e8ced1bbadb1f633d3d42d0ee4b711d6eefa9f48c3d3c1c4e081f2188"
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
