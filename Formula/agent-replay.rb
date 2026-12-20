class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.691.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "fb05dd4d99586e95e42e51e811c3c4761018b703bcc0ee7e6eb09f03bc37a086"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "03cd75f87fc9265be06859154b7b539b876a76367b825f673a6eebc095680d5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d13b8ee2b39e39ed389a3f2aa866b718de73e006bc5ea69d015ed477cc50112d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.691.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1084748aecf127ba3972ae7005bf88efa860d27cf185616b144317e06dea831e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
