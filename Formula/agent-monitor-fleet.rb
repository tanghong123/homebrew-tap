class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.603.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "1b72e84826a12ee7208b833faf056863edbacefdd4f5c67d6584ebbdaf6bb41e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "30b64998e4c13eb73b64a1205a43a0de5a33d2831c866f14697575cb736e5253"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "308edaf13617d4601ec92788e72917753d59ece346f96462231cc822021eca59"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a41e976e8647237d40fa1a97c55ec2e7974286e90ffa451e2fe0c15139cd116e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
