class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.713.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "8e562751ff1d3662c171084500c876d4b96e63819c3297f5fbd38138e4d3119c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9b0918454b7a233f27711285e0b668c0a38e25af4ab313c79d131101131761aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "448cfe44963c1295eee583c5c90604a22ae35495282368f8b0fca142622cfc82"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba6e7a34e4fe699be23f095f8cabf7d582f0b8f63be97973dad7dba002ce4c82"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
