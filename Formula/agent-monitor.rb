class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.713.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "13707ca876a4668acc59eb1287714c0ad816a64ae0ee440012b717c89ec7cb2c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ff8ce4f0222e146fdc55e94dafc617b5899ad29f4e9f6e37bbd8fcef44de6f62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b08703965b47d06271a3b428f220f9aaddd77bd4d60a615b98301b23525e7c69"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "864ea0540c64215fa68d4bb64d0589f57f47dedc9b77ab3828a47d917f3b6ea5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
