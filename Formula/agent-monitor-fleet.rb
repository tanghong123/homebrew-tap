class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.654.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d2d188704b09c81387bca84fdb6f83578b029f93384171240760c71ea25ea34e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c24ad05f8930fa15179b504ed16ed6af508baf669ab0b39024b6af88adf5406e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1da444f66d78349aa8614243f933dcd24d879446504fde8008243c56c2d64f65"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aa0455e24e8f9126806071d1d56f5136f527ab0a662a704629613908a0f7a487"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
