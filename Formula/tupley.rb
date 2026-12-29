class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.2.1/tupley_darwin_arm64"
      sha256 "2e966253ac742791a289fba282e86785342f39200b9c2475dcaafdb62d0d99cf"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.2.1/tupley_darwin_amd64"
      sha256 "93ff0f3ffda3f98bc09e94ccb64a855642283986f67ecbf9fc690caee915e5b9"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.2.1/tupley_linux_arm64"
      sha256 "9056e973b3016bfddb12f6928dc4dac851311283657f38271b779b748ea9bc1b"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.2.1/tupley_linux_amd64"
      sha256 "fd601a6bead6727a753a512d0426df2f0de95cd2d8f65436229a7faf0c2b099e"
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
