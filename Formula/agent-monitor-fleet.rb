class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.586.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "98d31f5200e18c97b9f8af980ff3ad5f4ad430521e2024dd15332b46462a5d9c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "03779be182e1a52473365680c472ee87d45b7bb2fd92cfc165ad7f7265ba6684"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "83d637f04aecba331d52d711f6929669e556f8bcf77870d9ec51a3dcc50039cb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbe15f318cfff9ed66d2c76d2799c2ab29cf3befdcee8ac2003474ddd32cccf9"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
