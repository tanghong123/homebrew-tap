class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.651.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "61c4e2958e0954296c6814f57a8e9998565bc030a56d79a84da0bc8eb44a950c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "eea259a3504ba2f23e8fbc5c5a81f3371cc37089dd22066659bade17d680d10a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdd1685de42438f14b69e6394c6af950b883300d4dd74b13e15171a00139f5aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e8770d3c27c45a922e0c80a07a2335ee373561aab8b6b1452e1a246d2ca6002"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
