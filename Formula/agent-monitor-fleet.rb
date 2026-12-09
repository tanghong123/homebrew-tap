class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.632.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "39c4822506fc5228cba0b01ec9f5e92cd833bcdcd9b08c5b4fc636864f87c29b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "40c9c053e9506572c88e4474a594a6400fc11ab68d228cc25921e06b5eddc882"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "470119d044bfc2ac51c81de437c235bb17f8bc1f6c6ff50e2dfbe8a7a978455f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.632.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35167c9e985bf5a2528043953e76a726d0d3e6dc638777af2339cec1458121bb"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
