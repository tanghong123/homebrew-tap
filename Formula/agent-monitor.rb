class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.676.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "0d72f1158895d6a5183e2ab654fb183c011455dcac1f3ecb9720213baa48e78b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "71099a30841d342647c85fea36893d967c2dcc01ca4ee6588c613fdfb38941cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a94b5aed9bb56a5298b9f6fed6504bfd9a23b9045cb2c23a09f501d0b969a9b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "97aa76b0454f202642a56f55829fcd0e22d3eb68b528a93ddb4c398db6c38e1b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
