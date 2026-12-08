class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.629.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "7a3b7bdb18a15e115d30901486637c4fb23f907ce541b0f658f79205827d9259"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "485a64551220d2506a1dee1e92dd2599bb05132288b93d57afa9dcef02b98adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a159a5afe9c541a29008aebee1f85c4387507de47545d415ac33cec87cfccdf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "612edc1f0248d9934d194f20144439db0fc4cf7b268a2fc7dd5608dc6ca3223b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
