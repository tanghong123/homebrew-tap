class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.701.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "53b33f44f7da80c49fd1a3c5420bd84f7dd56d76a005368636cf457f47df4d2d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "4bcb3ea6f4d7e7d8f989d50d9649c05411c8a92acb93795f7ce18856337a45df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f82316403f7fef7ae63eab47d1a74762c3eb82cbda303ea5411d2a0b4e86778"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a32bcba521e41026590479ee68152653caa6ca82806cbfc1613e252210ef2bb2"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
