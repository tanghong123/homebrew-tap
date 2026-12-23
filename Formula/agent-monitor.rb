class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.703.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e029460aa62426b2f0f0d10d0a33b05dac9b4c0a92438f0a88c8a77f01f0e66a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "41768a81fe2910683e98776585740459b4fe86d262c719aec4ff1852610d2f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d586b7637221d36219c559de20aaf998899b8e575c8107843df8c0838a7be08c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f1ac1a589c1c6b6f97ccf599a31f21b79032452f1c6a15c73b236d5f17ee682"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
