class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.704.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3cf8c4ecf9e8bf3cfb0239e446b4f50a9f559baa2ac4dff504068181fc4a09b9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "310d89ee87eb622c6cf4701c6a5f9dc3d7b667f6b575d5afd2c6200870027d16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "376c91a987e397cae538da1209f4fb571df79c065749af6af7a6fb7d9d404242"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "90d0748b71d205cb36b6db952d57afd332b33fcfa29af371fa79012766596351"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
