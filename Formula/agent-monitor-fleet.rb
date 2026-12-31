class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.736.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fbec28fa18c2d04492f2ec397fc6738f338706b9e42157fd116717f91be4d055"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "67359d111fe05f59cf3049111120e8093ce4527db06897d53ed14ae91ff01376"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad563bcb49d12f51aa4245646d5bf9ec53a8a541380e5e613e39eebd7a483ec2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "879a5c9250feda30d93043aab6eb836c69642f010b2bcd7cd777b535fa419a53"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
