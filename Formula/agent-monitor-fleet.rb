class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.615.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "5dee043f2bc1c0020f72e2efb8d75631519a0004b7666397553e3a879ef4aedb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "b7927a4ad2c7ee09b472e5de38e419b00ec2f515ed1057b3f3f6ff10c6e62da8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c2aa4170eafd70dd02f211ee8048be1e0a5de39641e77b555137248c5b4fff3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f73d8366817a73b3810dec0e85ed1d3a139cd2b259373d6778e49850eb573de0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
