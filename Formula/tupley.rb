class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.3.1/tupley_darwin_arm64"
      sha256 "e3e61ad018ad8984527015edea341bb772ed47c4a2f8d07633f862c8522f9355"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.1/tupley_darwin_amd64"
      sha256 "9039bbe5b9b99de6db92f2954c9e956317026454dccf3cb394990032e82dea33"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.3.1/tupley_linux_arm64"
      sha256 "6b9f66f01754d00c228b2dad4065de610394e168d5917c49d9b7c6da9f970a75"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.1/tupley_linux_amd64"
      sha256 "e0706ad5c38dab38bf29254d79cb88f4d90c2baddc032336f2cf3212807df982"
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
