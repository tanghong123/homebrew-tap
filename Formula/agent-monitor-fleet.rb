class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.606.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "40f9c8330569df996a838bf51e63a10258fb7ca011c381051134dfd9e76e5e37"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ccb7426119b4e4064e284737d275ab02fad9db32e5c89302919d226acc3a4130"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d1150d2c5cd0f15718f16ae0722838a565ce9a96f2d36e22e7d731f0e3c53d1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb6979077325bef4820e99567302392c7717475009e478b56d17a053be3f7332"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
