class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.718.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "02c4138ce0f1514723e4508508aae50bbee9b0a7af63b027bb491b1c43ce067f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "40c81d62ff1a92806741988059298be1c8571c847bf6d03dd109d3d85899fc21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee8fcf4efb022c423be25badc154e72431bcaa85f98aa409e4ceaa10da103a47"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e0ffefa5544405d02f413a81ce4a03644c73fd664802d748866e2b1d9a56a8a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
