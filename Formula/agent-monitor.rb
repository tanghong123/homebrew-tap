class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.608.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4853391a8dbee60158322067643ca4b4789d02bce370301bf79763693fc0d231"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c026cb3aafe4f1b5323c4f0ea29d63312691959e6b100650965d2c2be7299b39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05ccfa84e743c31512ef3d8ff013c75c6b2298e1285ec5a8eb12c0278fafb5d4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a055b0accfff753841b322b7e8c7c2064a9ebf51485e4059c5b5f1776ac510f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
