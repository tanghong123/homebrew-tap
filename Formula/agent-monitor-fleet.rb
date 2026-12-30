class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.729.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "a8f673fa15e566c3fe57ca774579850ea794302c5550b502e0562b93e06cc7ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3096a88dd27d4fd9c639fdb31b83212fcadd37b7b66ea52eb36ad675e0d5d0a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "93cf7a0d0a08f66adfe561bf4894a474604c66b3279ac7a53db483197eef06eb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "caa7865e2b9daadcfd1f56599c71b9c91869e3dc6c0f2b07b89fe72bc9b581f6"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
