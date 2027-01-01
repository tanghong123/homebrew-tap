class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.741.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f7430fa73ecb7dd32545fdff7b6f4a899bfc5f508b6e7a75cdfa891ae3349223"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ed6cb4dfed359b3007df1e74db32da7b5412ba146fdea49cbe6e88104ccc3ca7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6c892338c5981d7dd8d0ab3e656bddbc4ca7ef56bd59e675dba368200852d50"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea2ff52f9ba7089605367ada2c969770ab2f2dd4416354598703a3a26d7ecbc0"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
