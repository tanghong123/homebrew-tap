class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.662.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "de148d638d5f7f101a6565092ad916ecd6f390c8ce766181da500a28736de27f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "23e558028d7d9bd6711c6239885a9aa5e80b10caf8273fbd9ca722c95cfe9040"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2685ac3c06f26ea014306cbe37b4233d980a893b7abfd7d737cc559288faa8a1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8806f8d7aa634471179827d48663d243a7cb6032d82da5171d018999285e2a06"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
