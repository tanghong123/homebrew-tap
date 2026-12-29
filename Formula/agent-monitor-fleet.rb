class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.728.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "30fb3449d24a730c8509db11ff6732ea11560c70eccd1cad53932992245307fc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d26fdc4d746eec4841b332be2d9802a2b7075cf08b43de673d5a4d82939beebc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee78f9e1aff7c5e7d3f5e04aaebbc4b3b3d399bedeb7320eec795683723133ac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.728.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c70cb1b3220e7f542328c9fa50eca388cdaa953cb10facdefd22f289c516f383"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
