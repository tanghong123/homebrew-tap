class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.671.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3326b116a86e23848dc1286205b1ccad36421b1c6ba46ab7cba9523f00ffbd72"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "f919681548e316a84ae4e78b25a2b9077e9eaf90caeb42090a81d3885e5c2662"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17cef449e5601c52b5138192af373baf7382cccacf0217b3b06ba5d2107015e9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7876eb5809ad0ebe774ee6e6425a78f53f26c43bb2b47ef3a8747d1ba48be554"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
