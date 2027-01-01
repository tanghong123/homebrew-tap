class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.740.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "7de84361f9e8dab1609109d1786691fa76f8f7b2ab828353436ad44deddf84aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "36255fbb33e47e93bf5d117b3eaf57691c70c107045741637df7e555dc82ce6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19118d1c49fcef4c135ae401b143348ebde0e70c80f45b166d3e21a151ba110e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83b7ba8caa9c8c3afd595be211a815318a655d563652f6955409a051257cbbf1"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
