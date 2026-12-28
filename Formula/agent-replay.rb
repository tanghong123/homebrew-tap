class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.721.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a89813e29a11a1f35191ed20993948246b144a80888bb23a03676388240c4c73"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "541f2193353bd7581809c42576eeb1d6b2536c2342b5a0ef2a13dc018e6d3928"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ef22622877bfbe14c7b632d95812923dab544dca7994a78f110c3f39d0cba00"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba1fff85be16c3399c008d9d7a7aa002adabe197ebc7266416adb8e19e36d477"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
