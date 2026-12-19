class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.683.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "358aa5bfd27f8ed6bc79e19d585b47b18143f4cd8f4c8b4bcd2e1dbc17d742d1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "82770c35e6185b14c58f425dfb2df4df755654d496ebd3226c8474308171bddb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "81ffac7f1caba19e4691a6ec8d9dcce06c4dbca74efe57e3c2bf54b64e4ea908"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ae007c95d0ba714c9bc7d89c49499138c08d8130e5016c641aa9410f77a3d73"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
