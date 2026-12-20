class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.688.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "aa52d677d5f168b25d77b9e723af61e1f6a59b3671dd1139895f344e36a6d833"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d351f6fcb834ae794edb989f26b7a41407057e2a89485ee52a031deabb11cbdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "25f7b61793233087392107ab00f5872a663995a1a98ec32100d9333f4cd11934"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2efda3f7164513e0037cf8b2102efdceec8a42445f033eb880171d0ab9979836"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
