class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.619.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "9100487bd59107f25cd3d9bb99e266915b33fba45a8d29fc6451d61f43d03190"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e069974b1e0843e3242ee7908d666660535094d62d79c0aa82a30c0a7fd0d4cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bc39b1bca88110516420545d96aab944633065960d98350311c3a5952175d7bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3732de9215ba3f908a9507d22e323fc444c1e8b1b73e0286cf453facb18aac0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
