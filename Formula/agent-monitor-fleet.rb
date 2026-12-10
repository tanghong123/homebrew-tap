class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.639.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b4315b6a6527dac22cd9e92f320d223195957b92405b1d97a36bf2a1f0ec2451"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ed62b7c73649ae38ae1483636ed23045b30bc5eb438dba1b2e153c1986b4dce5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "736099df278555cd1baa2acbdffc4ec8a96c7decc0c2965c5c98a694466ce13a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "356dd58a0ca492f69fd3e656c4e2af8c19b8c84fd4c814b52e74762c7ea41098"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
