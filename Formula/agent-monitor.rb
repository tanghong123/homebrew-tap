class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.583.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "87e49765c02fc6e8d03de0cf5c280c488fe4d2274d8aa1f09bd11cac0c58d5d0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c5ae74d616452c90cfdddcf20e5807747fe24f4021a7d8b3612231a8d1228be6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c2907b4f9f2ee77ae95fae0219c62663d1b40c9a65ba67e939de7781d192840"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc1d2209ec031b9635b2c6146bdcf4be62db7c0264d47bebbf6be83cc4d053b7"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
