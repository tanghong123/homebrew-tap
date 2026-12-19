class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.682.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "c4594b8062d7a6e90b95b32fe6485b53061e5d9e8240e569f03cebb47cbbdae3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "64e4ac45cc72aea079daeab0d2c484bc6d54ac6d44fb01098f185e1d661e3a14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4c2bb425521943c0accd7a08e13b9ae166056c3912d85d26cb829cdab8ea66aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.682.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "498646386d2b2066233dd30562e546a6f860a6fbe58282378a9907217c995d83"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
