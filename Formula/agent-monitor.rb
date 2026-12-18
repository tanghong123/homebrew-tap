class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.678.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4adcc20db9ab2d75d86aba9f673e88e597f74c51b48a9f7eba27bdec217c6fcf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "02f199a30d876052c4d7948b71ed45b5cfc8280ab5f806801d355d260fc4119e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fa13beb64b6568eae5781d8b048129481e8d2d2f284bc2999728d945aa54013"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.678.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6aa1c7d2bfaa920fb77280458f6c5d0ca7b2f27907fc8e3ba0c80969d4d245d6"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
