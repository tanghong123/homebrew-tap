class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.697.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "ead0f648636065af7bd4c9efd39fb6f54ca5c1a36d7dcb09eb09bf617289f812"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ab8c17f1ecda79ece40cc8a512c27a5a2575befc8551149b9a72f49ce63b8470"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1717b6f5a761a8f6e722c4c30ac837a23a275993febb1f63f8c44a6d5721f827"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30bd8851056b5914ff0e536bb22e2920563954cb3496216982a9239fe99a667d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
