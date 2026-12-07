class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.624.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "9136ec2d6ce70a861283e86762018b0b568a25849828dabcc4c2a41e233a7f7c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "8efa43d287572376769c8b1ac699d1fb8964fb59d14639d37615881c066af634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "099d9fa5c253c01ebe4e85de371bc60a68522af3a3eea9a810e5950a66d39396"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bed6901679ccb8da7204d5cdf0b27b13af8db562ae9ed5092debc12d70ba07bb"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
