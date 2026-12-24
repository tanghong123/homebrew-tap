class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.706.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3c4f3fc6117c88d8043e09dc961b8e2ede56c2fca80de264c9b274300a9e11a4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "7318fa0715d69a02685a93a2179a1bb8c95c7861843120e5b88cf1a41854a7df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0c01d616f60c6b3d6d5fc449d3787e3d8f616d90c979029bd8e2ad5f7ad9dc09"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3a05ae3f27e47ed768a55310182cec00b9853e5a28f8594c988e7c69d4114bc"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
