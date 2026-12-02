class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.595.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e639d509069acedeba325f4bc456322b359eee52672c88e8892507c0fd482749"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "679888643ea186bc86699188223bae219a75b61bacb00e6a9199985584698d70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e98fa66b1a0b70575529b9e86a6efc3f732f7ae9ba27cefe946cd7eb51508297"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53f73eba2dde92c25cd7ad238700769ecf2e0cce1972c0c19a17b820a4f17c67"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
