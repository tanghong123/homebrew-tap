class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.672.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "ad97933c2637406d1a04ae243f57e333820e8d30518db6e5a15ffb195c05781c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "91e5d905401c788d100211e3127f53bf4d380d00268229d27fb8768b4c529523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5e8b7433af606a64a8ca4b120b9cc1c6c6ccedaa28eb76d4573df63222cb64b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "282b5a267837070626985c1c9a23c5a06820c4b4d4e2a107cbfa7ea26ee07084"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
