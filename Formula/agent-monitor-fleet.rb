class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.617.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "eb3464a20b64534b168fd231e4c6887223ebc8e83059ce5fe281e88af29ca6d5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c68ebc35a59ea32a55b9777dd003496f9b7f806ed7d3dfd74de3b2a531cf0763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c31c4a4ca5ba6ceacb63836c1fc0da3e97332cd72e22f8646e817830ddd4ea8f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a880e2eaa3e4fef31826a39a9f314832db241bb2d068887d36ea628df426e338"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
