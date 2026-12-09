class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.634.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "9d6fb948647149c479068a94972010bd51297528333475a8f385fe791f2d2490"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "10e1c90b2af9b183354093a077fe4cb6329210a00c81c41edf0c3538a3e0ef04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39ebab7ae3a0bd8d9b5052984d46c352933de9bb13bbaa174b4a3166662ddf3a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e01054b18d9fbf2b9e8e6068562a7ff0933c9eb62767a9cba992f1953ee6fe3b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
