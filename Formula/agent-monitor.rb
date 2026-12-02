class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.596.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "df87b7f713169ed6abf99593691e7aad0db7690231871f6424fa44b646ff94dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "926585dc2b5eddf7c456a36948ba2a23846f07cdcb7a515fa34cfb20da711d52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "619218d3049991a677bd3940111fcd317c6d4fb183317ed3ee9cdcf7613b7b78"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e960f99fd125629ed98e7aec3fe3a65ff42387faa1874a2caac8af7c319708c8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
