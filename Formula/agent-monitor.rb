class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.725.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "71052e29db027c0a33c32c7771962d3d2ab27769df7f0ed510fcfac3fad5b24d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c57de3891ee0ef5f3f30bd0452b97f84cc6a75c48af9f746ef53d9ac1a8846d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6796d944e5a9713f04b5a979355fe515c41b572122a2c85f5b9f76051d8161dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0c74b8635c311bdd92f6e28e7da927c641a6316088c496023ecd09c85f43c98"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
