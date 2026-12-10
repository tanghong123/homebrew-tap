class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.642.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e9ffa8b2a998fcdc207dba1c5e3c08272d939b308620493ad2421720da7881e1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4698edeaccf00fda80297d46be2be9e4d5800118ff6cae196b592c30b4ec71cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd41274f34214f123a07c73f0e359df4adcac22a95e0d1c302e140c74f338c8d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c56b70cc5179031ac1c7eb33e04c10e72cac2b7cf202643611ca5f935cf9ed03"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
