class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.742.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "9244767b802257a302ab954a325a96d13bf78674810032bb3cc4bb7ccd38c462"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "a2c3d52d5f0d54d696838c186b4857bfa0c2b87d4f52ee7a3830ad8e341b5682"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "683638379a3d49c6358f2f95eb9122c7d427a40be87747492218bdca1c964e2d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7fd64a970770d6ac0a75b7a0d21ff788fe2811231e94078c2245d3eda9137b88"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
