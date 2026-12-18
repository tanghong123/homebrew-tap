class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.675.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "6f861638eda251ddd6f7e8765462a7b01292a81cfc91af3c436914a2560bdc03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "23bd38ae480ee1d5bbeaf2f985b9471d8121960dd3bc66fd0835393bb8347286"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ab155a9a514f7de0466405034bd85ac57c15e1d746be79168feaccf87300a03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e0c38071f7ce671eac9a9635d911d5c5d7a2b5c2ff6aff088c719a43c22dfe2"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
