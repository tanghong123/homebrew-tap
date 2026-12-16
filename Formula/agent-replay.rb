class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.669.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "96f9c8e014dbd3fe1fdea16100bde277746017e26ee833400b59ab99689bfc49"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "b46824ed80dde563dbc7e59efa146b83a05ae4d365e2a991cd81be345bf97255"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44d179fb2aaeff9b6856200b370a08b09a5e3e2410e37f4a613c45ac0717bee3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3b1e3c82169da005fa8e1acc980116112ec47c6abeb1686f4d178f6a2e55150"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
