class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.726.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "52ecd569d86dc0ac9b217cdd33b09c7e89e8b443b1cf05ee99fb6054a97393dd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "e8ad9ffc679b9ed27731cc689784f0b73ac8802d210e37a668cdab65392efd2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ac07947ef849859cabeb9580b77ea203f138268d19d3bf2c8743ad96c543f9a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94e24111694cfee504abd56cfc923011a609c96997ddf523e1d678efcaac71b1"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
