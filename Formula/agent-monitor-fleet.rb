class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.659.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "33a7d6fb525240990258fb06f5f9ae0b57aecbbd3e6ead89c52f3c8c4bca2990"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c86b3c09952176636f4c57809a270322f24406b322f96ff3a6add1adb084288b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7209881eea72fa4cf662c5173c6b1fb9fb532104f435cb493ff59a8c2fb33bf1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a2dca126bb31ee1f3e79e75dd553ce37600cb354b45eafb1aaca0e19456dbb0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
