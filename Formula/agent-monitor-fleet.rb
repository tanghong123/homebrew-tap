class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.594.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b1455cd345641a9a21a280392fea8c8e2c8aa53d13450e24fa1053b8dc068d97"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3609bfd8ce1f3dc66738f05161e2aafbdc2c4e873464a46dcff273fcad2c87d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d15ec1265587147e2d5af99895b3d1ed5fdf2081ece13262be5d5d3184222f8e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e12e30d1467497c01191175a46b245742d7ae0266ceb48bcd80ec46c0f4a14cb"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
