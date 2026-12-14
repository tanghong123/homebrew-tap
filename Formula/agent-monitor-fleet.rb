class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.658.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "768e5d6474559f68e860fabe08e3c755fe8e590acb306d6517448f2b47456f75"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "458a611572088e23a63a8991ace2b971ac2e14d24d19153499a7555ed50d1c4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12f0d6483ae57dff2d90731575d309a6027cb28d068ae14d3faa59651797aeba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.658.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32e0aee07f5a94b5ba74ed963c77c6aa55f0bdbfe7e53b98e35e41740ca5068c"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
