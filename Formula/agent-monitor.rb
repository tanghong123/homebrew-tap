class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.581.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "654949632eb32cc62faefacdcf2cb5910ae47a59bdc0d0a95d5cc5b4c5149621"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c70a88bcd648a253fe4a4f1480b75391a7faaeda6a01797e9c2234df264a9c92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1de9457d74f21ab473c0ef0f92815b7d946c1aaded53a25c685a2b2cfc69fefd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f50efd96b1fb61d6348a79f55b515e4deedcb5973f9df4d30270669accfb80de"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
