class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.629.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "dcdee72729d8aa6a87c4eb2f0bbd6506dd0dd9c6590b5645f3513c32e4b3755c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "3cd0d79662c1223d6c99e485894050cd37e1f8b51cb89635db4d9658a1b0b5a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84527e53252c5338dd0caa5143f2626f807ab47efd467fe6109e9c3cb041e911"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a5153c3053b8f4440d1251b8ab0af2e080faf03b0a993bb45910e716a24717a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
