class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.580.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "c24ff274ac04a04c413af972dd68ad86da67c9f44cab323b290a423fc5fd7422"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "37468cae7af08505ee027efca2ff096b5d1fe8a40dc425b1c6eacbcec0d48b0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "110d52daf8f277760004f3e1df2b20f287b25ef9c9f0e5b413422b8575514849"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e539f06148851ab3e8a98127c2a23f8676154c6d91ca772db1d207b36c11e4f7"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
