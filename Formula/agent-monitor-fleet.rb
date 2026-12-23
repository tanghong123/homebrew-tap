class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.699.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "ce8afa81af79d145e09dccfe3d9b848efef1662502b54af1e517b618c4212a85"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c4e92b71678b013b66a52e41857433a995ce8ec39aaa8e1d9fa49829e7e4215b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e974a5b99c0f80c25d4736b9f1661ce5c836f396f0ec079e3b54fdd065de82fc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d49b027dcbb9701ef9f246c3a57626297a6594707221c155f5ff4c5e03bc406"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
