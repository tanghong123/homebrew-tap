class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.637.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3e98678efc8537f78a0dafbe49b253be577f02798bd1cb5c0feebe3d87600b64"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "6fdf5d2f0f3219c8f5d9f36f170fdfa284c7e116096bdc36ddf46bfff06ce47c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f38757ebea1b7800b15d93a98e05073ebf10b529c8df3e0e17c2ff14a3f18e41"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e51d38209801c1b39bb956a05da2183fad8718e2f7b8662b050fd6042346dd80"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
