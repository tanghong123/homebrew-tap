class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.658.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f84192a219d9b8ac63aed22a8647b655ed2da959850ba95802cb3f3cb1566a1d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "da060c112a41659416389ef980d871cea486b566fdace67115bd4e8c4d90f176"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c31284defde8f52c684f7859827140b23197ee1704582bb2205d596c865a4b0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6b2026537878b59078d62eaddf5908ebea14aad3335cf301c18dab0aac4ea6f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
