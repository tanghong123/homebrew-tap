class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.612.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f35a05732d93bd09d7337658a77b16a0cbba8060ed3f499590a51438dc9374c8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "02d3c3367aedc4a6ab9b5a60c29feb3503d1c57f71569e8c3ceb016f722a502d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c77396d51caa6d7aeb24890f39b7fedf802d6c2a3e1aee5af1fb165f8f85938c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8db001454c4744f6582fefcf149d86adf8cc0b34faf53c81f25427e9f86fa963"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
