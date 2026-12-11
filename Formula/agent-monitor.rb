class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.643.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "71dcb5c4fb9454fa40fb0839b264c1c45ae48049728d8bc869ac632d22cf6d52"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c5d0aaef471e8c97b2400a5aa58ccd366f06d4dfd88e183dcb3f07bb8c37f034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec02db3536862f1997e26f54c1527ae036e55ec39130817110bd02d4250865c0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3bdb2b5bcd0f85371a83c86c63298933c33fc8ee681a6270d53c96e759f8501d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
