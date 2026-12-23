class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.699.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "07500c91d5723722d86de53fa2e678f178fabb773268c3f68000f7c7d787f4cf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "1d390207d5adac87c251039eaefd510aae0c19aeca7be94afaf3ba7536170668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bb475af0a80eabdffd8e7a5539363ef4d4cca943df46726cbf161050955d53f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "314e6eef8e042602b872c9ea14fa7f368833b418b9af1dd7f86af211fdef7210"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
