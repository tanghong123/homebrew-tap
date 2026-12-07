class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.625.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "11bbe52932169a9cf1cb7b03cc8651c8ddb815f81f19d0f4536f647a6ff8966e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "590b981b9d30e47f9b4b7482c5cd91db1816f63db4976532084faa5dce00c1e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2d70a5423fb4614b2c51dbaec7b4bbb0fa845ceaa1cea600a869ed691a7767b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0420a1fd597db7a1ade9b25809d504af2233953991c3809ce1e06c203e083d64"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
