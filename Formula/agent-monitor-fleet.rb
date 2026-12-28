class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.721.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "02eed31e3dddea69ac361c0c295e7fc89086048c7c3f544ffbbbf3b329aae2c4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2ae363980c82f0542f32f7c5ec260a8548fa8017ffa314a6eb68c31e85f7425b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f2339cbc38bb3ec3a91441cf6d8254000a3b7f157ed341e8d9a292cac54ae43"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7fe86c93d0fdf870db40059987000fae1cca7fec3ca861af7100d5244ce9174c"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
