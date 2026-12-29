class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.728.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "6c80849c92a4f28f99c6bbd815813aa61a602fbb4dcbf4481f6f1c62477d276e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "cb65807713b5b2faba6d2e19efd5cd41bec6c889cf5b76a5da2cb22aa9ac266e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3ee96b0a819569ceb925280edbaac424abbd01b33fd7c0ce4fc2f5b7e2d669c0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb8ace8971029cec4b911953ad0551e081a6f564c0de6ff392d7131933cb273f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
