class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.662.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4145dbf7238f09b9ee657f523c9e7cbb34841981342dc73a624238f10469e13b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6c5c79fb2f72949de6f26d61d272ba743bac497e44c7667dc1844a13232962ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91162a45f1d1b37b79960263dbca4f6e8325b0b017168c68dd4adee6ca880ec1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "86debd30331694c11a91fd75993249b50a88d8e70adbdf129b01aeebc9d11202"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
