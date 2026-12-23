class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.702.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c455c7230fb5e92732a8ce2b10e40e660c1b141a8cf98cc8046d4f86896de3b5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "7968fde8134615944108289126388f94eb153c9808e8da63e10a586ad565e7e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e3ac1860182032e77d51ca064626bad3d3538642fa1e6e1306be4c8520bb11a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5206a159fc43cb54a81998ace467e37e914a4d7f70ad2d49447febfe665c32ac"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
