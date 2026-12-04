class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.607.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8e5efe1061f004df6cde75f3527372d098c200a8c9b56c1e4511342ebce5dc5a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "203b7615e15eeab5ae1f09816e00917632ab42db576d1a0cb3fd909f3a26c6df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84c38f9af4efc4d139429569a07409737bc545af693841b26c7593d0edd91717"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1204af013fea302cafdd971d811f9705ef54f991a79566b7d259d0bb75d004db"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
