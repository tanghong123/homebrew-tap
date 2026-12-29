class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.723.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "d309acf09eb7c2a3c28dfe34bb1cb80ee0f65203ff8290555bbf020d51c0b8ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "76c260311fefe755c6c44fb13facd6d259c7efedc7392832f08ba26f3ee1460d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "167c4891b8b345ceaa9500fd3ecc5b9924523ff1b9cc8c1945c9ff67bc1a924c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f6bb684d9f4c82f51d3390080cb966d725c4734f14063218c6850ae211f1e6e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
