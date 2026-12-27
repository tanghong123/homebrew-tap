class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.718.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "47a8f9b745d53ada89ef83580f77a6ef8131d51b3e4036a9f02b09580310b27c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "947e5a31617964902afce375b08f262818ac7f6e9fb02f02705a46de2ad0b3ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a9a7769db2a3d827ad692449005f920d5aec319708064e585dc6a7ac1031527"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf182585c1854dd9f4a24e5fe78f453576d2b03d5e39cafbba7cab630e834ad4"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
