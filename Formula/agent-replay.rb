class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.676.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "1f7a7bd941a6b6d1e0eb04a49311da0c3a21962266e4d0935892f9155b9d37cf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "fabec25d931e21df2f25f30496651abd84f78ac3698e600576628d5b616696ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5b24db280068b5027b3b7b7abed46b9c5c2e6cc39aeb9ffe8f19bbe5e014e9f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8833e90b49e59c315a21eedeeac45dc02f08bcae96bb0751222ef2e1aa89388d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
