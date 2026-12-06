class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.614.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "a9727701490eecc0e271585e4103b08a4fc4452369467266302175d6a8dab77f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "0a68c92e680ea4fec2b0b5e037c91c8741b8003ff523a08f9972dea64bfe35c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c724fe6ea3dbe4e3c4c27f53b92617d5a1ea3d2a9b0923a2d8084baa118acad7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f49792c1351d2759dd3a4be2108fe4414060c512357ce7e7c3e9629f1c4797e4"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
