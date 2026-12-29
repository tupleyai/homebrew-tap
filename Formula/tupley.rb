class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.2.2/tupley_darwin_arm64"
      sha256 "c7bddff79ff1efa0b8db16b3f88c10eeec8c9d7ecaae824bd7256a034c9767e9"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.2.2/tupley_darwin_amd64"
      sha256 "0afe5f7f8c7827d0641068df092564a30ca9620824586fefdcf9de5b16793153"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.2.2/tupley_linux_arm64"
      sha256 "3a91ac2c46309ea229ca4783a91e6bd1836752777cb7bf7968deba1c6d9b39c9"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.2.2/tupley_linux_amd64"
      sha256 "8c1d42b00e26c9d63d5d782dd2eba833c8cabcc87324a8b87653270d7b8c6c3a"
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
