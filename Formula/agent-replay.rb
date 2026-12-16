class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.668.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "fb57b3f5987e483860ecfec89019d9404a871d26752cc8adcdb03fb0b7df479c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "67ecf747bd9fe2fab9159d55466831f3cfaf886de761987fd36b23ead9bbd174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a8f249484ecff7a9cfb4f0999239f7379e531a739c45d5810ae651fe81daed6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84011a7508f7fe6ed7d323eab43086d368023fcedf1e9ccdf8817e0e4408f05f"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
