class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.3.0/tupley_darwin_arm64"
      sha256 "15afdc80d0eb6fce98d13d6da82764781196e8ea828c17539359781a2e417aee"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.0/tupley_darwin_amd64"
      sha256 "2380510ced75fed541a2bd7835ad6df6cdf79906f4bdc9cad37daa33cec84211"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.3.0/tupley_linux_arm64"
      sha256 "3cd66c341daee96958aefec75e5c869e5aa57d5a3184b669e6cceb4ca1531d72"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.0/tupley_linux_amd64"
      sha256 "4105ead1cc6ecbd34b6cbd9aed3ab62c5e0ffccf2e21fb9a40c52387eb27a69a"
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
