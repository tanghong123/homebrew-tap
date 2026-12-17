class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.671.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "0e488df8d77db11be861138264acda83e0a2376371f7a10273d9b48a2fbee619"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "5c60531fc96db66285e79eb1b420c55b6f18a59f677fe77c84e4fc7d0cbd39e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1999e5b2658735038ba9aa108eea09aae170797907a1b539d4bb4f77218e0d2b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea2955526c15d4388b3ce5f6e4b9d9cdb8fc24d10fb8a5c0930934a2398f0429"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
