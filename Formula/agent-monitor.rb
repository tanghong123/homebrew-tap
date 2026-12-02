class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.599.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7761b196340de4816249322e7981467cba337db8b04d3ad26fbd73b769d239a2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "80a514ba60f882380ee9c299363f383e1350be9b405a518540913b8b782302b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "509e2327537c6f4686d0736a49ce3a4a75010eb17ceb99baf56b5b7d20ef7d43"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7ba4f0baa78e4035168062205214b0c38b077adc548a6c0cd4577d9d47e1f94"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
