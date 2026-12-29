class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.725.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "093fdb040a3ddf7f0871fdbca875aa60f49beb6d16faadad26f6453a1ce90498"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "018653ad31cd5f7c6b83343b37a5f957128c0ac2ff64b077c40130d6b3708011"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49be1572716f3aa573943e9d6a916d449db823c50e034e24c4d5dad1a8aec5b6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cfd0b51dce1077f8cb5c6c3e0f06c145c1f6f5128a90be29d762083310de61f8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
