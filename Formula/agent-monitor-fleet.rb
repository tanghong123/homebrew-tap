class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.636.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "135f108a7e022064f139f1a98ec9fa346cc84e8465382fc8149265271bc6740b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "085c0adb3265e5990b861442e4ad952323fc310de946f12253bbf52c79c55752"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f0f583d8f743555231241436d04feff696681b71cfd6ad0211571eef3e6bfd8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50e930e5174cb3d5933280085f3a1f57d25c0b6ad03e495acaa79e415024216f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
