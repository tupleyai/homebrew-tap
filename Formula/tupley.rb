class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.4.1/tupley_darwin_arm64"
      sha256 "1eca0acf943fd6b2c0f52f1cca7bc1484b21d53a71b420217947d2a2f20d743e"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.4.1/tupley_darwin_amd64"
      sha256 "ae0eea877470b7be6247cdbb94498a8581c2e07a711aa306fc5052bbe89d19df"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.4.1/tupley_linux_arm64"
      sha256 "fe54bdb2e9ff89ab075ca11e1e3933daf8425597895cb04cd6bca2b6bfd4df6d"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.4.1/tupley_linux_amd64"
      sha256 "0136aa3df3aa96c702bc00a76b31ca904f3ad921a7176f8998c52778dfabf1d2"
    end
  end

  def install
    # The download is the program itself, one static file named after the platform.
    bin.install Dir["tupley_*"].first => "tupley"
  end

  test do
    assert_match "tupley v#{version}", shell_output("#{bin}/tupley version")
  end
end
