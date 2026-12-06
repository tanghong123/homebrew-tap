class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.618.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "130d4c9b35328680bbf7263c0986b0ded2df12c828946eab6c5388281351634c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "bd1214839df663156116a0d26c15fa48302a49d71002d76a4d0547ad05892428"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3db7a61c7a47a26ab646b6fb0aff2386173bfbffc4398e4f4cb6ae9432764df"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "586a34f73975fa91a09dd4401ae8037c7bdde3e1cad505e42643c4a3d9e856d8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
