class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.605.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "39f8c7bcb84f932a7e321b1946f5789bef9df3a39d6b1eac551e2a125ab741e2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "680c88eda275870b07483c8f3489f1531af98751b9d973febd589f6a81a28764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79be08fa214b47785e3b77c211ac1bc73cda504d52e0dbaea04b03099a0baf61"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85e9dbeb7f718962a2f92bcb954f7754191a912453f10a49b4d6a22aaf7b378b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
