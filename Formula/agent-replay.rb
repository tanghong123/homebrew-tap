class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.710.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5c903f0c1a69a9a705b4eff4f2c5136c76c8390aae1df58a0bb318af72c3a9bf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1233467ea9296abe11f6a8df10d8d83f13e867e97fffd18b8357f47ae89b91d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4b92d7ec7b8f3a3dea6fc5c9dda73db680ede5fa74c33257307219a78a291e3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b52974b6e5faf84b936ead944472b2faa3632b12524394a76f429b0177ac0edd"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
