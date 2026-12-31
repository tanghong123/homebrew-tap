class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.738.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "74adad367b67e594bda00ad3d7b13b23dd29e4c5663b092d2605439a0225803d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "58270fe7e1f043136ade519f6db43a222bd1b122453cdec76e81a6b6895c53fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44976214e691b600baf866e5f72a9874850bc35a0d7b6d1fc3aaa567a96a89f5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a17a62e4d0d2387b5c504ce282df810ba425c5740beef2a660fe63d18985433b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
