class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.652.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d7c58d2956f401c2fe4b75e539310dd106b93870e062a9d68f741d3f86a4ab4a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "08372e888a78be734f12d12811ee12e197b37dfec86a1165e57487f11c8d2898"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9cd9d1bf024543a4f1fe5f3e5cdc0d5f9c9432c9a850331ef940398710011f4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e1d9948521a0c54b4b6da42e9757135c3bc73a899c631ee0207e56bc746b97e"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
