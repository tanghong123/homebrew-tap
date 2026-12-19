class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.687.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b984e590cc9d3e0ae06aa04e3b3f2a8a19cf03c180767aff05fb139fb7ff253c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3118dbe8339014a23781cdc16858add18a53f2387f4f2c7ac3dfea5b168a417e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7c38926d1837762c1ff929a677320d1e3ad6bbe7e551c0ac16968667551648a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b90b461ed2b43a2fc3dade082641cf2e6e12794b0db3ee2ba2d8311d9de867f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
