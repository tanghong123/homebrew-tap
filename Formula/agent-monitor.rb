class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.636.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "9df52c9cf371ae3f23e23bb8d62a39d87b8343571d1efa8cf7e3fab83034291a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "747d09a3f5a368d79f1141029024632c41dfc03437c5ae1d9110282a2b0d0ac0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6c3edb060ccf05c12aba0d2d7f0160b58c52a5e8074f50a58f85a1ff0ea783d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f9a708a04762e98e70d4d5711fc22315d159c6c34871d65554e814c716b3a66"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
