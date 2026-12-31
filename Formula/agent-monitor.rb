class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.734.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "27be70ea69cd22f94440613c72f24f3b34b677b0239a66ae10991b5ee1d6944c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "45e0231d0f795381b3cd4956239706a9547343eb91706b542a240f58f12a994a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fbfe6e182d9358a803543513fdcdd2822c981be83e981baa53ea67c3fca61c5c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cef0a375b19e01c1e9e7f89ddd7ff2aca12da67b99a26652502f856eebe88c01"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
