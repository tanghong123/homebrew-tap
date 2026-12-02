class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.597.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b81427a891826664935e8fc51eea81ef7a0437789095fcbd4863c1c75ea17b3e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "4afc336840472153aa6f64a6a6c48fd79d93e2d481f686a504955852dc907194"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ccb70dac5da689694909d81bb826e36aff20698e069875b9fbea65f3b1c1f20"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22d4c2caf074b49075b4ba81bdd98674f310d88da2fac8cf2b7f5159a083f5c9"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
