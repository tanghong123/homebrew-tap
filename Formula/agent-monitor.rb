class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.701.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "241f1f72879d9454b5a47aba98a242fe148d7bf28f1aa29623a9b8072760d53a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9654e0b261d0f535c6507a228956fce2c2229aaf1083fb87423d2238abc202c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ade22b23fdc85cb5bdb928b639df078c6432b013d79aa0cf8513e0bd9c007251"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46a1f97d3c690d40ad3d7f12b24b277950341704f4fa5eeec33532e357ade9ea"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
