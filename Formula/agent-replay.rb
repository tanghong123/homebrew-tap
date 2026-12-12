class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.648.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ff238982dc60347f457b248edd66db8b56a1785e59460f860347e4277047a694"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d533a7e6e53ec853d5c9eb44034cdf7bb0318f19c698cfe273a8d61b2f2e093b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61c9dc3790f4eb492dbfbc43dcf779cc48bf863f2fd47fc93745fdd36d0fc4ee"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64272af969659dc664c540161cac7ba034f84a4f398700c7ecf8872c09e0703b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
