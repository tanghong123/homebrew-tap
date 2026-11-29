class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.582.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "44d06e00e62bc0fde30e05146124926f2e4e1819a513edc75f1c21ed7cd98ac3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "71ae10bad42c46442dfe1b0ea0485368c3f7b0895eb30668351b66f6053251b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c11a7d97ddec9d8eb4c476b3cad9aa0e76c0264272b44a523c412f1581e377ac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "299ef7fbc297a787bfef00ea7bc2fccac049f51039130fdfa7e75281d42d0f8f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
