class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.591.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2dbda24f8a1f2b4d092932f5156a3f14d887589d3c02cab80cf7d5cdc9cb0ded"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1c07e5c05be68595b76fdb4641984dfc99d8d825f220656cc3a52f01feba5d44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4cb65f37b6d175c3d1fbcf685065069fa7285ec55105991a463f2f5b817fe71c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "547b8704c5e862001cddb2bf79aeb87de50fb77ca217d933901a0102ed52043f"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
