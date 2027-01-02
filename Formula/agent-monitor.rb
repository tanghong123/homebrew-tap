class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.744.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "cc004006f8fb553c7f648ffd02d43bd0f42ad203f6c14d27b08e56aeed7ff4d1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "736fa453402b2f67e264f7d6811faa5c659665db1d103f5a8f32bafd3055a257"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2258e679b3ea5b59404c521d5baf5d88073b7b3082a91f6bb6fe781263368151"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d68b54c0ae3077fbabe667223eb61b706d6bb0406297420f24131145a52face0"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
