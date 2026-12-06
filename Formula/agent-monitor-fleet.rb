class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.620.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b11b2e54f507e9ffbeaed3d01ef9ebccca3a0660f10cedd59bf1bac6ee62796e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9accbfd670fde1b4fef0be6c7061650651aa9848c61d1cbd5ff952e9ae71e96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4cd63f9321a992ab49e3fe1bfb324bb6269b4ab1dc3e44a8bfb86597924c238"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5f36b7680c3585faac8cd7239f50388643f86de6663c87be715912f035e1b19"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
