class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.641.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "a0dd8bc40f244a48f0d4bf0a8338f34081088e6a7ff5801026fb734ac7a47258"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "994ffeaf73282d5646aabe1608edcc4656a76f1382fcd38332ba42d1d44fc1c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca256e49644c8c45b5ce977ca4433f163f9b29392e09eb9a9848702bf4f86555"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c326747b78dae5575e721b16196b32cac6b9e666c861ff6fcfc235fe7039649c"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
