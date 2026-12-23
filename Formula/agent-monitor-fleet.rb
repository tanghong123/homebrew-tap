class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.700.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fffead140ee05dad20cfcaa5c6b20d203bac533dca84d70824a0ea07c0386a5d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "48b144a700a795fe15a7c50e4c0d2d3765b361a44861d9af59b1998d6a95770a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4839bb908f367259a1f2e614cbdd71fa7fa8f92e4cde9cc0993e3768eb20ed64"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea00c9af42a22f5ddc4cdca3de82cb049ee83af90c4df96aab7d08e0010b6f2d"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
