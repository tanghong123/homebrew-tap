class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.647.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "df516f47888541961f88cd436220d320c034b9789cb42b5638bf623c1db44152"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "fa07158784ef30ba1ef6580de592a9920d891c0511cc67866f62b0847ba8ae0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e8469827d0b87a059cb94ceb1316e96ee892c48ddce3049caa6440381b6c9ea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dd5fe8db291bec9901c9cf95a681c1efa62f21b6da8461e0cf4a185e2449fcc"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
