class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.4.0/tupley_darwin_arm64"
      sha256 "69e7ed4f9e1615c933a43286a4113105c395b241b89a8688ea2fd8762730485b"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.4.0/tupley_darwin_amd64"
      sha256 "e3f318d594dd6da0867a1bd1ade92f3b284f5f2f0617374b721aa52f2b1c8f37"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.4.0/tupley_linux_arm64"
      sha256 "b01fe917439993673e5f595e961ef6faa7b4c6013b2cf26a8db0ef515d76ab62"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.4.0/tupley_linux_amd64"
      sha256 "8b140013f5bc76c1494148e273eb86202b4df148ccf7935c9a65f4f6e337938a"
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
