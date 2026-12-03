class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.604.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d11def26bf9e91e9ab18db07b878d4cf213f70c93d6fc1df56e154e517304355"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "7b6989fa763db345ab27b3a5cb018b5ddd97665c2701d398a9f34bba760ceecd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f1301b03674cede1428be82c350321d97309fb72870a9187a5f38401e7bedd68"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46f8b7bdc157101c44eb025ed3f7c7cbf7456c6bc357eae2e664abea8882bac6"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
