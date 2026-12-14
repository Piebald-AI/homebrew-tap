class Splitrail < Formula
  desc "Real-time token usage tracker and cost monitor for AI coding agents"
  homepage "https://splitrail.dev"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.2/splitrail-v3.13.2-aarch64-apple-darwin.tar.gz"
      sha256 "b877ef4c6aa25e31b21cdecc80f878f88401be35e277d725c2142552419e5272"
    end
    on_intel do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.2/splitrail-v3.13.2-x86_64-apple-darwin.tar.gz"
      sha256 "c86bd773252b1d3e9cd78c225437b7dca45b6a397adbe10f956c60771fd0f660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.2/splitrail-v3.13.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3350e4b596a0e79956ddd98c61b3c71cf9435fd19a9e864109237bae7bda9243"
    end
    on_intel do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.2/splitrail-v3.13.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d154988a8a361e4de4a8951c5b9ff6e56d64ff59fcc92358a225e2e7d2eb04e"
    end
  end

  def install
    bin.install "splitrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splitrail --version")
  end
end
