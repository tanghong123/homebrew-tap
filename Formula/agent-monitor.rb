class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.677.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c9c1d8329e0b2f506a6f642094949f029f5e81f1929f6ccc83bfe7a966f34027"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "e314a77ca678088d7ce415b020ff75cd9162a72adaf2c1e84c3dcb4417f56db3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3c4ebb269b6b32995cf46ba6eec4b12da27e98020afd15f74a4ed3402151b8b9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80f653ed46fbf251830519ca73ce1236a4d7a4033bc847cd16e661511432875e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
