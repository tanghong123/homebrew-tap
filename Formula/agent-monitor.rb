class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.680.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a8a51f7746e88dde8ed5e782b86572fa07c13ef8d94ae7039e955c1bc9a37803"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "0aab532e6ad1161068e7197eea80c2efed655c0ecce183dcb675170759f1ee67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5e0deaee77697ec994c2ae2e6f2cbb93db1e87043e2f5040a31d882eaabc101"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3a63a2d9f325841497e1b86123d177f517269de709c047df83c3499c18c588f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
