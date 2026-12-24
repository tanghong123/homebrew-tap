class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.705.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "62c190c0cedc3a8d530f08a82026d48a4333e96f8a3ce28123803337f9fb9fdd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "766e358dcfde3c49c8daa72be312f6108b2d1c282d947dde9ec77fb10dfd7c14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca5aadaf8dec31900ba9e85d6f6a8682d684ee375c27383753e153731738a9bd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d55b198c86ad0fc1dcf96b81cf88eebf11a41428a50394d2634658c12b7eea76"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
