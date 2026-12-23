class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.703.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "79fe6a5a523741968a101085207b386c831afc8f40340bd6374d9d3909ec0732"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "8bf26baca40c9b4760bd7761b7ee2580c01e51c75cad4ddf87b28de405af5f15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ccbaef6cf4800ce5ff4bbb1c39d5b4d8e3e7c5d28ea152f22e86465651e0b0da"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "283a9fb450deb26abb1c414db89d829b786587c7d6bab791825fa0abe6984919"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
