class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.653.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "694c3d8ad58c1192f028ff10fbe026256ac32070dd502a6722c3666f87fff945"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a28ad2b5e1841bdfc2e1684c4ad34c1d80b866df14fa0be557fd19b1d327d267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "82b3c9bf36aff548f52d09b6667386a8953f94c0dc48df5993541a23d77422df"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "375e65e7305369e52a7c5576b93b48d739198397ff622c130bc21b3aa645fe58"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
