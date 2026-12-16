class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.670.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "c754ebbe9812478e298a98ae7865280cb67987fd42b5daadf22918c28a63f37d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1fd9f208ba9e865584269f1d5a34afb852599cc46f10462649602b872b005ddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8dc87757034376eec1544d1972122a762a67b99f7805dad793568e69bfa7d71"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f9b819bcb7d242849253db74dab5f3e2a5d198f28425964c2a185839720ac35"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
