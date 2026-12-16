class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.666.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3bf36ba22ce31fc1e18835ad418d0a3785e148ffbb4b09f89ad43d3703874d03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "7b7e29a666b13e8e4e8f4c6423060f57688d8b3857b20b4376d5f7b6ce14fccd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26e9c6101a212363fecb15c8cf02e08bf4b6d0592e1bf58e38c9802b5737ce4d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b99646c0114545b2b12e00222e21e59a5c1340e443a29ac27cb389a8c4c175b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
