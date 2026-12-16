class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.669.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "23f25d784e537fae7be38a99f7991f768e3c1ac2f69eda055f055de49f0dbeef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c26bbe915d6d83c925f97751a38ffae68d1428ab62948c6f2705ea8147c622b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39ac00ba1f2dadaa9bd891ae2bfd7ed9a52c059bed4cd0f71efbee77cbbcf42b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3288f34ddf1d4fb90519ca9ea68408758444069f1a3d216ecb990497513ac2a"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
