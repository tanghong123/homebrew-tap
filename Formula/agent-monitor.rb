class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.590.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "670ff5bb97bb3318e3c3fe95389182e0b236ab6285d4f65eb91a94530d1d2918"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "cd4edbb6849d73da87978510e21f57362897eb50b22bd62576c8cbcfad334ef5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af30e0592ce1ddcb110605835330672be752663c7ebbeddcc63bfa9b3a7f395a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "051e38dc86c5adbd309da90efefa2ac9fcb33f83f2c9dc49cb4a47a1369fdeb5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
