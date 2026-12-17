class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.672.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "32652d483fc62ca2e81a9fffb1af13005d64ce624298d478bf8994b83f319726"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "59fb490a31ad4b3c821352c9e52b372c5da6ddf69b7e30f6324965294e8ed200"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66d0f594ef4b77e4f46ec0895c3e16dabdc4fd740d8c9db17abea90af3b90bc9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.672.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d1e118bf983f3f682ffbb2c2e351f7ebc29ba403a1359c9051542e624f81baa2"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
