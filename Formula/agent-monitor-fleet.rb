class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.599.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "10bf88b1544361bd035ab4879cd5b9a10eec2d71cdf63bc2003569973d9c5dd5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e3937ed32601f0d3eb80c6a64ef4cfe32880993a34d5c3a7c67db29f2f5d8514"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6d3aaaaae58aa84af8e9553438d1431913312431a7b71e20774f943bf8a4ff22"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aaf993c8f57e771fdb139b3305111103401dc61f40fd7e34bd2401627e198e0e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
