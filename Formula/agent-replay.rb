class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.659.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "19455ade380c79a7006907bde70ca89ffad749a0361a115e93672584afba183a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "232a70a0746408f2c7f76cde66593de7ed3dd0c7294ad59d04aac0c07399d40c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5035df0ede2b2d82ed2b337a53fb5314631febf49e43f8f04ba897862efba77"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.659.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "711edc55134fd16508503f9e952356feaf785f31ce57b6f5ced028aaefd88bd1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
