class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.591.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "97bf6faa274360f437f74291fe7af223e4ce7e7db33555ccdc62b65e5f9dcbca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "984d67457547912bcfddb5dc7c8ebff423a32c6d5db350e690e3b78eaf9dcc3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "429b8f48e2d22b8eeaa12bb301e688ebba4bb934204bf2865fd5a6e52750c014"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95893d55c324dfc0c371aa4ddf74ed6b1be9c36851da9c2e6a81f286df548713"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
