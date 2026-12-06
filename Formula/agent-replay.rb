class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.617.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "77c545ac1ed6c5d8b88648b620ea517c603c246df631a15f309cca4816bbca1c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5e9697545fea4f5f395221194c959ab8fb2822be0ab4cfbef3c32b897c157cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "683895cdf4ea82a3218c4dd8d8bc589dbcedd512b11897a3ec0c138ffa32b3cd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.617.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bb85cd219b5d7fc3aa7c3c0cf9953052868245f3f477a12e59af27a9b34d574"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
