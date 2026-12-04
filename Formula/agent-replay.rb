class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.610.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e73bede76716b036f61a932459182d1b175f4ef043330d609c3a82ca09732be2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "12cb0d956e3571bbcdf4034d10b88e54569f84d943fabcaf23cd96bd93eb8abe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd17a9d2004a9aa5c1bf570bcb1d00543d26fa1df33b43bbe3f493484735b32d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5fe34e7df9226a1f10fd683eed8cdd8e5bf39a61264c691bbed0f72fa03ac28"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
