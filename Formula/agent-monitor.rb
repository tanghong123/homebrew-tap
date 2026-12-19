class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.684.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "4a51aa63b800254c3fce68baccb93e0d05c8a271144a37ad4172083dca1a32c5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ebf50d26a1d577252c63317467c547ec96c9042a945cbb6c3f54859689e5caae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "620d84004f6edf2a137e4c738f57f4b3babaaf6aa3c5d9c25dedddbe39c635b1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52156d0dc8de9a419c4c07691c77833ae554b41cb71ef9bea6c1e1caa9dd3d8d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
