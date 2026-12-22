class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.694.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "09630774e37d40d485ae64fea16110607537f4545891e25c3124675205d578b1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6fda8b787a25a033b49f395def9fe92050a91d05dc4c1241b63379a5e231bc16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a09ef62f7325b402118d89624ea2fe6853c45327dcc6e6fe14d57824b0e759af"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.694.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81dbd8c804590d3a859aa13bf6149686708450834ebdd6482cf3536bc0034835"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
