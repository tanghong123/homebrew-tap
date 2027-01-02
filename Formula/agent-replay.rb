class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.744.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a53fe19584d7862a2c27faa8b6f5b6cc96f3f834b6d8532d41fb1d4ddb2a70de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d71ebdd91b33fe024a24ab7aec13abf52f2d4a046e7a079305968de27ab3b268"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "641f96b122593cb499346f49ab72e248e0b50090cdf1d9368665ebf7ae44a2c4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e6149f9831fd194ef2656abc0b3e2621719c29a197681b36e84dcd1986cc948"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
