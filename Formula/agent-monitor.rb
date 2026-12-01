class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.592.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "56a3a7861a10065bcc20961d9dc138cce530c450ee98e226d607d201890311fc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9b03ba73768ea1e22ff8d6a3c51564cdbcd886a1d84d512ea9496224b06be1bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "139a4c94d967d88b62f916107ecefd6d523a07d4e539a1bed5f4ed8e9be8cf09"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b72c6ef26b4cbdc93e689a2ee6c00e65f470e5f8e7d14ae57317819e78b1f25"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
