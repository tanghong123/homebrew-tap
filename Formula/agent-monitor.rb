class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.710.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b1aa47bb2290cac86db20fa97d42fc07a75104b5aaa37aed66b8ca0e6d9d695e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "dcc330850c90e9d83cd18b42bf3dcafefec0e2dab29ec611146370875ea39660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5c8fb9c20fa1312f873a0f4152d70637ccd879f438696be37c0c8cdae967e25"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4fc1ab134e4fd0808a6682ffa994f1f36680b3558b4b8ab5ed8ef68c2ce457b7"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
