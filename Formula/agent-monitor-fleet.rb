class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.695.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "01324c6b257090d9d7a14651a8a0a662c6b99e591da02278305fba31ebdc0ef0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "bc07fbcf4c237bd9da654538eb11cd07adda8f21636a33389611f5ec1bb91fde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5afcee8a26018cfbedfc91a95049102b8fa77c5217e45cd2748900ec3dcdb805"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d6b292dad5b0ed93fc1e8e9e323dff9707d9a8a1a8004fa9ce0eb49c19668f3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
