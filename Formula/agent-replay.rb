class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.722.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "b9199bc75783db3fa24ac361ba5272ab5b4fa578c1c4cf42607082b3a8d54b74"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "7493d96dfb58ce112785886bcae3b1e06c8d1333c46752924de376b208943b0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e1dc0fba1f3d1b26aa72ab3cc2a81a56e809e3ffe6cacd3e305199245dc28672"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.722.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae3041df31f6c806bec2f5181c9c844c74673f3feda9defbd0dad6f55d3ea3d6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
