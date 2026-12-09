class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.637.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "8113642081946cbe8f982a263d0d638ff201c81a0ed43c4c9b9adead74059fdf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5b4fc69b070c1e6a05ee4669eb1dc9f80478815bda24c1b6cddc45712b4f5cb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "334caeb7ca9516c04ea94146ec6de3a079ab227edb1806455cd6fab1c4dd0d47"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.637.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e9bedcf6d591ec446805c2614d9939e447891634565cc40081c5142766cb15e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
