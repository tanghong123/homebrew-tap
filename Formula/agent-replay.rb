class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.730.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "b580dbd4ee6ed02fdd21a10928a7b9965a8145b6f7fd795fdeea9a3609b794f8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5da4b9fea6788de5621e3d76a18bc31997c7fb22a1e6c7826399e83478912006"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9dd18c601196dc94f0b5f8a110c7576da8b4c927965ed91ffcd72f1a7484c7c2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f6ffc4357704fb4bb75534faa237f77c14ea9e330e0ce7f22a95cdbd48dee351"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
