class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.739.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b2d39f474ef8605ec44d05a68e65be50eed7421cfc927042330991169795916d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4efa2b3376d6df372faba6d7b3a507838545f67e07db89e5b7a21cab094d15a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ce4b8936410c8c23c7bb4beb22d4ab9fc88a2b41689bc0597530178422d0692"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.739.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b6f88cfcb37b1841706bcb8d84d8281855ae32269a7443b32f6d0d019fdef7a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
