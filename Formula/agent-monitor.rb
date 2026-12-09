class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.631.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e41fb0429f5d281a24508258a0c5bd99c0c5a2e902141a4c34a0c8e080631668"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b217f9aa827acc5638828191b63a8cf3fb1248fd2331f3737f9bd7e4d8986ab2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c7d1d1c8ae3b02ea3d38e5d94f9ece05f3c740786a71f79534e5358bc28c2e3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "944b75f6b5a761a4906afe82c49add3905f7d9f776a950700acde4c35c838b76"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
