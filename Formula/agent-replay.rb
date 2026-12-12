class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.652.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "407828b3701fb94ff8690c52ad6e00611afbab12841819c215e1c30c85524db1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "37504d064c52977c6546c6f6a223832be34cd64d0e3e02503ff1c46d357da4c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54f8325de019b5c69e606aa83f098b9d9d5eb55504d70c37e28eac1a55cdcf46"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07bae38c9ecc99559999a52740a5cd75d769ffeb14502a2b2b0fcc43a4122cf2"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
