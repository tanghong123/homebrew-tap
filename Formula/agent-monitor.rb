class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.620.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "9dadfae3ec8f873abb3d54d782edb0104fd2130e5260cfc3838e7b5018d09f6c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "252b0ca44ee3516298472c1732b447b581ab57b6c787bf7c136e6fa666b98a3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3d93254902c5ae586b045045abcadb9f93c5e2f72299c0eab5d2faa8698850d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1991f9229535d040be6049d5cee8a6c8a8121560a056cbd13e8124579b3adbef"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
