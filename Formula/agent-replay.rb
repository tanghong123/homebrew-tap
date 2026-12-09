class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.635.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e9b8c598095bbd6c09614b2704eadf1ae60d765919f18dd7a3d5f22243d711c4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "413de048e0675c48daea4d9b348877617bb5db21f9e3cc65dbf62887757489c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ed525dcfdb6995451349047cf253981d57dab942de922e0c49c294cc7e2dc3c1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "574d2684948c4bd314f76ce0b03db3e998fba9789dcf58ba273219c54b31b9b0"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
