class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.605.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "4c622477a11920b308216a692f465148ec7c26f3884638bf99dd74f5c6969e39"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "abf3e9beeec9b7b85725a17caba662317636cbb36dabdb84621fe996b1b61145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3d7fbf53d9a06de9e92bc75fe91e44210d4096b346a0211c10642e8da6a7de34"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d547ef8a86a8eee61389882934a89f4ceb7197ef6b447491baaadde1662bdef"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
