class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.662.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7c82587a6b8d87406603890adc43c1d47ac1eeb7b91dbf2ac31da2872e4633db"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b24dab915fe02c0324887fce93f2fa6ae3dc34a318fb9def137b7b0b127a8a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6e5f17c18f2a90c29c8c0db2eee206dad2ad1dfbff841a0b9720a4a9ea0d0c0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d591e2992eefac1f2549573664d5769699456b8b9c121e194f526f541ed5433c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
