class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.680.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "13f0a51e80e3a8d71a3f5eec7505fe0638e42de9aa5bce5f843b6f301be8b752"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2cf262c2ad1f601f86d7b72d03198f40995a4b8bedde4c96d9cd21fbf97529d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36ad0bb7f8bec6544dc924a2f28096b00e6feb6ad1f1824ff58d2694dad10788"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42de47aef20b5a00caa56362a2a00001fa3a4ed0b3a2a81e7a248169f0750b09"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
