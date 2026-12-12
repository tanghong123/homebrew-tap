class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.650.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "a23c29e0a3659f3f58be6313a86ec0f0757ed5f3f566395c34feacc9b2e03d07"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2663d852716d23bb93d174752a72f0c71d07905d19c9a84f2ba516721344934b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7652ab18a6f122aff66184b0fcd828cfb773703ca0abae5877808525da7dbda9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46e645de52f740004a793ae2dcaaeb625c8db485d6839212c73062966815388a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
