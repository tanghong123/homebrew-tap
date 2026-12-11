class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.646.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "33eabb5cb3ee66a9e50c27c3a96fc5edac3fef3129e5a725abd674b825ef4133"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "dd00c9a7777785d14ea9a10f6aa7c6596dc9c7ee06b7f76b09af5e7abf2c0cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74df23ee60f028e270e3dd2dab5a89ed5368f253d1b80b8659e35439804088bd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9027cfebf49f58d2a0f834335ed5ff89a401598193f57120db9f2ff9f9002410"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
