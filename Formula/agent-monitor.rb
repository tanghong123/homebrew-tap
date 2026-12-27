class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.719.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "deca1e4d472deca29e8e1c4f96fe332df05ab7902367eeb3ae8fd7091359f901"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "fefaf5ea6ad12abf2923715ad1b858a61ce9b2f2b767d5ea913f264942f9258a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d57877135fe1c8dd6125a749b30f66513e6883599290d3ecf6aee88f8960e776"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e5d183ea3360ab4f879bc7f48f5c0b38ce7b1e0d27a0ab9c15f363c00fada2b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
