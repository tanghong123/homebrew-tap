class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.696.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "be82240551943d1acac8efa593ee10a9ae3f233dddbbd327336c6fb9e76d22d3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "7cfd031cfcab94aadfbb0ccc6d813218f61307645f5e6cf24547029970bde51d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0f50b416f2193e2e9ca038cc9b86dc8fd2dbba0234ef65461fb8afcad0af6a6b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a86efb71c0dae27446dff202e468d58fffa3bc5599a84ff204183bed8751f796"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
