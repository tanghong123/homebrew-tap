class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.716.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "baebf8a4986404076cad1e10dd75960390e40120bf24886ac9f55c25e9e9110e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c1ce6953a6630af16f969d2552bb3b4011c69e39c1aac37e2da6c4e03c281d65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "58befe813a0ad56fc4467f5a2a7a2cd490ef2c7f992a727dfd89c468c310455c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcd937adedd62aba57eb32c764ee63ab5a58a428a3b4c3288cb94710627f8a94"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
