class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.682.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b8a27296628679350214e4e89d7163581b399e548b40aa5243a2350e21fd7a54"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "37ca4c8d57576a0751835e4ef7bdac43cb53df18a25e008b597fa5502875cf3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d71f5609d61850a748d89a06a7dfc8bd16bd6225f80160b2fd097f8c01d3ccb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcc4ca8d249891db006e8ce95a8e56d4e69da970f62cdb97a5484e16e957fa64"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
