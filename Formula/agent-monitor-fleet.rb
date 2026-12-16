class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.667.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "064e39f6654da950fff63ff12514fb3216231de4f6fd46ec4172fb064e8088e7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "16fa46531a2604d18a2ec30a033e587cf5dc370757c6b17f83fe761414261828"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b15db81d4f26d8083d067ca4e6dd6f3f3813d9b5285768bb6cf439fc4484ca1c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "501e27f1a6f33c6b6b6c07ad900193635ce0c7d1a4e30229044821360c7aebb8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
