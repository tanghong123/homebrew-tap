class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.668.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "1e47e8613ea91fac419ed3a7b45d0b6812b6a1c04669126a531fb1c51f63e3fc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "23a474a0755c3ce2f35fc132c01f0c631067d41bf99a387cbb171101ea17cb59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "18d2e024948520c646e8558e2927594ad9ab6f4fc1677b3cf4d9982219c54b88"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f808ed74670202eddb9bca1f0981037ec3bf3b39f0cc6c85987aaf369f6761b2"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
