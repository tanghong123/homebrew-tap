class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.672.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0c29131eb4e66141f38377942510f2557c69780b92a9ccdf065a86ca5285de22"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3f62b0f02bfc05d8a45afad1281a2d3ba57e300f758aecaa969fd4a6f6a9b250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c202976ef32d240936fbde27eca51869bd342e38b3008794156a4bd0542ea5a5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b565a067345be55745d17b3fa27bbc434bac9685298ab5266960e9af11ba03bc"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
