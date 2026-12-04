class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.608.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d4ebb1cecf23cf0a7a5465f581e8463ae4c522b7b398bc50b5961bd9c7b29ae0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5c30a228b51cc4611d1fe4a64891f5afe8319eba126d81b32cbdb9001ffbeb22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "864ff047a8d87321146ea4ad4fc03d032f8dd9561e921cb6a5ce02ecd0ee94f6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.608.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3386852ba6288b67bae781ef9eae4f62e856e96d41fa3feb6915e0a11ade63cc"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
