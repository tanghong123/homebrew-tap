class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.661.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "653da2c23f4afba807e8d6e2f88656f8c7182dcfed3c8811013b3062197ad979"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "8123a2224417b5715ddce496ca6c3f55cba52d8c77127e38791f3ddb82279ac1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12d563397eb498017621272fa9e3c8cd10059d4e59864afb9d2a3b30432ca8db"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "265ebfa9d63f07140478f827efed175c3446dd649b3064db56d23816f8dfc08a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
