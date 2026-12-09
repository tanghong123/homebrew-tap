class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.637.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "30d4827772e013210a7380580efdc74d2f38f564424d1012ed0f59984b3c5534"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ec2d76dafff4ec0a50b4c25e55fba6d187f43da472c3b9b851608d8c8808ac1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e8cde96220384ec27465e55da00ece48a611e7de283a2d008283bfc3252b778"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32795dad54c94b55cd953d776656d46eb9a994da06e684108e64bc5d7e501df3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
