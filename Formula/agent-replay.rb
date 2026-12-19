class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.684.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "be632f0ddaa3c6e72e17ba3f84f33aef7dfab7e6b241ebad919d6f926dc547a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c3a21ab675936ec4c452e42e26cbe281806b7067ab2b15648a34b60cdf1b4149"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ff59a39d7f8f1d5849e14746fadb1e7157d0e49b14dbc4935ecb9cec3e4e052"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6138e5a2f4d7e5d364837dd224d6a6a555263f6f7621657bc2142338e18df7ae"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
