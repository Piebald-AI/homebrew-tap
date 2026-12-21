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
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.3/splitrail-v3.13.3-aarch64-apple-darwin.tar.gz"
      sha256 "893d4296bc3121ba94635f4b883ce48f946da355227d00795ff819eef4c5add8"
    end
    on_intel do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.3/splitrail-v3.13.3-x86_64-apple-darwin.tar.gz"
      sha256 "6dbbb5e64000345319b6929519639c1eb998b6e7796285e142af9ce89269f908"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.3/splitrail-v3.13.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57323aabc480b6f2795e9d19018d27b4903d7e80403e62d975d9de92bdaaa67f"
    end
    on_intel do
      url "https://github.com/Piebald-AI/splitrail/releases/download/v3.13.3/splitrail-v3.13.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b48dcd824070c989fa197ff266f2c47ee72baa6419c7510515a366f790034a3"
    end
  end

  def install
    bin.install "splitrail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splitrail --version")
  end
end
