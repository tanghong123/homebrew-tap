class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.731.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5d813eec9e156b375dcf933d6d239264b69c157af219f4716ef54c19dbf5b42c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d92314426d0526e78f0ba600484781c10132a086f6ef23d740505189aeacb377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ede75968d5dd82c1e0d9bb1a9c6eb9152f737e5a70b25fa9be9de82de5dd408e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2b3591d4ebf08bcd48068cd8515b8cf4782fe39e4073fb4d5d91d1758cd2e04"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
