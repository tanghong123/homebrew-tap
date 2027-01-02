class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.744.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3bf9861a7690a6d6e3b6a4c1fbf4587f56117540c496093dd480cb11151ec207"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ce2c691eb5d347fa23d37c7ce578531eb2e4ca44e00324e8ae5fc33f6cd61cfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91ceb91027c7d3ce73c12b1618e677d2f2ccb58b39651b8865e9add54b670eff"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0f9bb78701b23fa68597aaec7f349d355690e38a3ad6cff67e36f96c7abd4b3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
