class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.717.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "b0191c2dd60434a46d36b67b64c00000993ff6413e2d6c7bfa8fd5374e8f270a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ff5e08844548b97c60b8a7f011058661cb17aac672c28b802a0c44f826a48ebb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "509d25c08a0108e85ef86980aaf2749d56ee875e9a39f1441eb1f36890b0b262"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32db2e95fcd8ba6db426d0322dcf860dcfc4943cbb4b9c2d83c2b45647351fe3"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
