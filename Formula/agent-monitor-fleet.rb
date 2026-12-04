class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.611.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "5d74cce021ce8a0f622f8ee78c65efeb5ad0ec2db009cabfb6f04b19355c09a9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "75b548fc729f16e095f0fa48d3ce48d7575f0c390858b1153d4093b5b9512eb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27cb3e4ae0ff3a267b7d986f9381f77a2dd8505e544841e013cbaf6e368cb48f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a2c6cafeb6ab13095f8344d4efade7c38098ffbf4f744fdae9cdfd1dcdb72dc"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
