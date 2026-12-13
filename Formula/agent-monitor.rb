class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.656.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "56030354554353a84a32ca6a9cc9fef383a308ee77e6066b94bda354e4202810"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fbd9fcfa61ab61cc23a495467087325defb2b8ef8a1f6a525a69016756a9c0b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56d61bfeab91af1419db4d74de1099e33617f1ddd1dfca1c6c5192fa9660ede4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09dd79254add42e8e4f26fd98feda8d8dd36ef0f78d5381a57d785a8e6718503"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
