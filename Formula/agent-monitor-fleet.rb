class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.686.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "bd102948382dc5d47255a7f53494f3bc10e4bc01c87c6d95f4a6be368eda8627"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "bf1fd2f3976ce55924db4eeabdaf414fa0bce460e924fb7dbc6d5a442e6221de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da080167c0a566da7cd72bf0328931e81e50d87c61e53d0a4c67424938543996"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37b6af832ee8a98f0b7b9799769e2e6212dfa653b1e89a7d600cc8fe739eb965"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
