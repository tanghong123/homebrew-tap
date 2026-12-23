class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.698.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a4839f5e58dd36ac777a1e705a06294229925439abf7b55f814926b46d07e713"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ebb7c1b191d5ce5f90db670cf5834936fa51e4aed96f3d52471aa39d28adc2cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e026e1012e9a43f56d4c5de2e45acb8a36058a69c9cf2451b40ab5da0540872"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "303da14b74bcd9713155f456cbdd0abbd80759709778ac84407f781286e7fd46"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
