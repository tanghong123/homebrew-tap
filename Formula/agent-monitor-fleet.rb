class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.631.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "aa4aa187f54c6afaf04faaad3f7bde5a417a59066f4ff39d9993d73de5b2a8bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d5b2c7159fdc2ab6175689fe9aa6e0282731d4cbfba2f5bc6151abb074fd128b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a31f9691fafe6c45d637c9bb8e6f3bde2db3c52d08a413b45f111ecb8707f700"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01ee557819a2f66a12bb14a944191a7df6800e158cb6952310ba2a1c7e024f73"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
