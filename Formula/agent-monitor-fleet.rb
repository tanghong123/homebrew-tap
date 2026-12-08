class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.630.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "75dec9208f9440ab87e3d0c7b05e1fc723452becd09a04f01585a90744c0fd93"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "1a2610d6d0f51c954bed7e4a80a412317fb20972d17da778d5e9915f23ab9222"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "efd0bd09d5e96742c5d7de58350596753bc60a29ce6b84c65a68204c80da3bea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b9c5c1a8f1d328a9d024d7c66f5fd2413976041690e9ec4d2c5c02f9526a74a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
