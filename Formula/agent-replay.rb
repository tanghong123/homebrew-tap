class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.612.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "c65831bd2b71c5eb7cfe89abeed25cfdc5f7d52716700bc046e535983712b83c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "bb309d4ba81009db8675548590ed5017e900c169dba03233401114f550092f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9a56ad8a1dac10ecad04f0b95bcbd57067b3c87b83257c2375cec2cfbe7735a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb427d7113e4b93bee6ce79395585ff6e1ea9b7ede524499de74b5d4f720d4c8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
