class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.722.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "563cde3db81ea04db046d6d8952cd37d2f26df076d22001ecc82bca82e586b94"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "3975769c7c814e69e44e3ee4ff5174b68a847b0e8f2ae35dc318e894264694b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af2645d7ad3fbeee0d6645a233464a19760396bea01f88bd3952bf4430cdcd93"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1052ddc76cd56a4e00ea855fc935f99c627f4d6f909ac23ca2b083634d8a75d2"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
