class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.583.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d4d06044dea723a1313643ee7c16ae6c7dcc13b6d0a19c4ae52f10882d47ed01"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "e540a5202a05a82969a482a45fa5946417062341ee2537927fcab07d0b8d97b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e1f8b17ceca40c147c968d3a6d7b49f04dea36ba14df70e41743aa501a86666"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a54eed24a91ef1896b22694bf75ba0ad012471480f6236cfce009fd26a033d12"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
