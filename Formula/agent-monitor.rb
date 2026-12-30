class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.733.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "38d0a6abaee37e0fd23e8565c312278177bdaa0e10b184aed093265f25f479d3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "314eafd1691e1d3faa20a7946ac005be4325c13cd1a789781561af11b79f5019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "466660e78074bba9f4716bb8ad38c9594bcdd6b207b190eeaae59a4b28892aed"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba4767ce25cc218fe79ac512e8631af8f4434cbb4f8d4c27c5d4a57bc5a973d5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
