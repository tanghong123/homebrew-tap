class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.694.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "1ebdd65e0111536d2c223310b2b5134066b00d99d270656520c1b0526f68d9d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "3589bbcb2433b77d441e825ea3c8cd0f0a8072ca3c8f2c1541e0c7395a0a0b4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ed4c01d1f113e3f1e4ec078230aac8ad2856bf62dc6bd53b14f82c785425588"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9762c3dfa6abd28a9e5c9b793d681333e670eb1d0c8bdda8ca56f383fbae0083"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
