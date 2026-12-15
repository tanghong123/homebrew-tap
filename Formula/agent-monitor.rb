class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.663.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a36827b72f0b9d1690a87b549788c14956d6b798cf813c497961ca8e7eeb976c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9a7b78155612be3531e02b7f5c25a060a9b92f9aa8f4e5dbea117a976e3fb6f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b3523258bdfd5a22f7ed2ab7869b491149467eae28ade839f16dd204a634844"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8aa285367dceca5b366614860029c7b02b02c0284970bb0b0af74bb2d7ea53bc"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
