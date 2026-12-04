class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.610.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8b3b43c0932226063ce41a54371aee67c22b52c2a9135bcc09ef7ef93963917a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d914e970037fbff2433df9f1e8a8a4b382b568b5b56d7a598f04322637c4b83d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c093ee9b2d472f8f8fa203fcbfbef2fb5c11deed56e0af38d68eff1941e63fa4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "75f816deb5d4f355097f8e229b742d83def1f02e08a40e6059db9f2b9eda8278"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
