class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.628.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "11427ac5e362b042d1f564352fb7aa58daa74f24115bce63256f3702cdd31669"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fa5b78b6c993946ed3475de0691c310e4057b8b55e67d092724037b264bf3983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd09104c44ab6773c66f73d55aa0138baa657d2f4908e4dd8411e9a0d34f9331"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3af9f2e91cf6c200f191674b1bf672e20fc3fa5f1052ecfe281d4a0410e8d65d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
