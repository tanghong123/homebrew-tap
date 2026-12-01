class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.593.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "22e26b693a6d11030e557dae0baf736d833e0fb59bae8aaf75b038100f251172"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "4fd362811a8f61d82452be0a9fb75268cb931f87033e0c1f7c08e622ffb14c7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f0b07ddc92704e3f1f0658107662dba8993bc407e74f545892c9a093010d1354"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.593.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89d8fc7450093b02e94e0bb844564986e49c603b6b1f6dc015eaf03f3667fc5b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
