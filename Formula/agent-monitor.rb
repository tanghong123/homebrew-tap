class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.709.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8ccb2c003d5859c99ee36c21dff1ab4b76d4720feecc1ab59bc3a082a63111d6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9786db73ff6e7dbba85b53cb7f9800959c3e87ac3277976cd216b8c6189faa70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4bec968a9f44c4dd5d9e26ffc99471262a3da2f1f1aa991c5b718e6173ab419"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a07b37eb28af9278d9ec7fd7f700b1e9d7c72c23a98704cfaf5a795b97bc276"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
