class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.661.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "4e064a865317dbf2027e994b8f6c758ca70a86c40fd448d5312048407e0a6194"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "922f68d989869b7d4bd43511e72368d4d0f872743dbdae2a42050388e4801c05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2546eada659d646289899a44865aa65bff5244add0641598ccc42cd1189e347"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.661.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ac6db47887891d70667400f74d7d757e38da40d3bf2da549422b847cfa432d5"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
