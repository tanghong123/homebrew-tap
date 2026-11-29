class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.580.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0ce97c709750b968dacef7d59bb663c7d4010677f15c65d1031349ecf30d38dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "85ee601b4de7e08e2f12cd179b92431c1064e5c9b34f5b2b7912c70bc42dae75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16dbb8f6f14d6747ef5d71a10bc0b6da435f5beff08bc75fdf813424b762aeba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc9f61506285feb9a603bdb59674b58bbe106adb99e3ad82c41bfcf110fd15ac"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
