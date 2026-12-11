class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.645.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b78c380bca348a5abf10b90d2bae99e4ec7a1722f3bda24d63d21733c249b40a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bd3fc5c05ebe848869fd836150e0ed900f1761693e0d6879d5ebed590b0ad285"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d346f04033e530be780023dfc5464223b98db7f59dc702e387bb39d82c40eeae"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0297346ef769a2852dd4623fd4f59efe51345c01f77a9878eac970fde2dd9dc"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
