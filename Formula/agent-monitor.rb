class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.721.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a8b7c986ed501b6183e8ad952de9c60d71f4703c66d7bba5d00da87ece5ca801"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "a093f463808c8c27cf58e9a8f034848bfa9b75d53bbe2e860c6ec5bf1a4157c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95393d6d14a3088d4b628b2451c0d88be4fbe937510d0d78337a43c1a837b9c4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dbfe7623049c5daebe2ee1b3c536c6dd13702862f0c9e99bfa6c2bb9930c40db"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
