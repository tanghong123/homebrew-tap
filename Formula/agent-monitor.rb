class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.686.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f6a4e464ce96fb76ea2ba93d6ff4f75e0740253b0fb91bd73d568345426c9e3f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4a6f7c1a9a4fd6559f4db5d1b6af27db5d75d6a404a26fee3f40d35d475bff29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab954d573c77710cf8f08b23e124386ab601ffb43dc16cc95fcad8a50d9d2cbd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a97f81e76e5dbcbc41c30d965b57d3e37d160aee0df5d18c326e74e2326b781c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
