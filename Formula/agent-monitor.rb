class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.615.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "60e700f1da6d29a807ae3f04ff3aedc8a4a3c576c6d086b8f03970e3184a7161"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "94d2cec262e0666d586b3846a780650c3db6ccc71cb335c833936a15bb3a29a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0536ecab91263763ed8f2bc9a229d0e301fc33165cf5c2b029099c9502d8c627"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.615.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33886e5830181d67015d275eb22840762d24e7b2855d6b2ccf7de334cc995bef"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
