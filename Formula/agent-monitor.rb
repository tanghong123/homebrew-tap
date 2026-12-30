class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.729.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "0e96b5e5a319e37d79847eff1b34110415ef956893708a340fd0b6cf4a007027"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d6582dbd2bddd6ae67a3059f5313fd247404bce4773af520eb0bc6d5175121e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1eb948d6617586a1bcf13ecb081d754563d5d33cb1d0914effcb130d0dbd9727"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77c0cca6361e771db19b131d3571b7a023ca04216475917e85f4c4fc3673ff58"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
