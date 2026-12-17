class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.671.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0bf424b8aa5654846f21d057cfd905059f4d90001af332fdc55f2f736a338d17"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "19fc46283e11b64fd0ced2470d0c7c5f17190878065c472fb9e29655b6c563a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac33103cc7345adff6e7963da2ead4905896e14c1cac7cedded9a05680dfdf3b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.671.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1413ffd4360b41ed686857ef34244dba9a345cfb27de1567b9db805facfd28f7"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
