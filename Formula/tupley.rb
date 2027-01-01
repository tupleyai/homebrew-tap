class Tupley < Formula
  desc "Undo for coding agents, even for what they did in bash"
  homepage "https://tupley.ai"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://dl.tupley.ai/v0.3.2/tupley_darwin_arm64"
      sha256 "94b4d6f03b8c19e28a5452ebec1f513a1c5c91996529d9b4e1471546df876469"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.2/tupley_darwin_amd64"
      sha256 "735f63005bd04c43e9a02c78fbf1a02b8cd6044d244f58c7a85fdc57d04fcb6f"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.tupley.ai/v0.3.2/tupley_linux_arm64"
      sha256 "d90463557ec00bc6f941164d6d8fdf037e18eb1e065d9967fdd38f7bc19d0cab"
    end
    on_intel do
      url "https://dl.tupley.ai/v0.3.2/tupley_linux_amd64"
      sha256 "7c130c919f20ce6004dfd8fb121733ea8268b22df6a73b9f00cd6443d9f10393"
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
