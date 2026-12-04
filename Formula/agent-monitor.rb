class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.611.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "2bbad0c16c147f2ec236e0b363702fb36d09ab29eab97f39ee39c97c8ba9ba8a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b6c88d7c970fe695c8e36657068e1cce15577102924175a343d597dd9b95dc56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c7cb38fd34cc6594f81cb2518c41add662d9eed1c18be6ed39235451e24a7d47"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.611.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53f961fe40846a189f6b57ea339c946ad7e4ce9fb32dbc8f6b15f8d11a097f3d"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
