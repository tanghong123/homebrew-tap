class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.693.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "cdcfa7c43c0bb367909c511256f14a99ea4cce5b2ab14eca4471d1766d456bdd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "4373996008d9d9e6a22e4925fa7f7f00dfbd45256fe9c6c77bdb8854e1d4f78d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8600c44cfd5647e08aa6f6266ed58c81a8c95b399f1815f13fe1f448df9e3d84"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f62136ede925b5e7df6f1067eed671715beb027bb4cb0ed7d7d0ffa9de011a61"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
