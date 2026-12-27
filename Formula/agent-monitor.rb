class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.715.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "d4986329221fa15536f625d167d1ae582dc3dc34fa48a38b20fdcd6a1e925fa6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "290c9e2bcd1acd2305fb447c53ed62252bd45b9a8e4f41497e5661a721727b4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9223f0df10ca0b08cca95907a715cc917d9ac5cba98edebce5f692fe9ec51691"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "068db50edaf207236f5be9daaeba902dc2f17d5248db95f50cc740c2e4a8bfb5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
