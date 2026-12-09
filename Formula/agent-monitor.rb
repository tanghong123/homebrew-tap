class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.635.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "fd9d035419db5ff54a7269dc3d548286030e15cbdeee38dd1b38bfa8434d3ac3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "454a920cf603781bad981aeff2bed4c3a8b8909b1365554123c52bed79f7d263"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8757c9e0e0ca9c0bebccdcef5f2dd6ec72948435e3efcaec966bd6efcfa944f1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6fbca67caaf91b18c30950f201409a1eca8f6a81561c05ff2eccd519f7f61c3b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
