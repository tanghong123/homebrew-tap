class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.594.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "810cb9c24cc264d35903aed88b6e874e55cac8d0fa136861e8403ad12e49373e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "58612ab682a37e6f39800348c5413b46d1fc0356a921b8e7a8ec43aa86fdbe98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1edc3a343175a6b4747206b9c6f6fc112ec3aca2cce60502e09cad94c9247cc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e000c6680796df76fadef7dd246765e97939a747c34ef3995346a11e716029fb"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
