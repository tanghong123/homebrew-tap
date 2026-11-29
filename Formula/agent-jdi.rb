class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.583.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "546ccf21fa17acdbfd08075cddfeb30e4b7c8c6d79e65c734f185ffe05fc07ce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "bbc4d08c38ca7ee5dbe80e45f50a0192669f5f4a5b9966b293e60501a303472c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b15472b5a74f02daa9c0fcda87d62c260d0f78cf4a1d60fa4e0f6729a731275"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.583.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "523206365890465e0fc113778697b279509f3f2ad7dfaf2ba6d9e632c3cde13d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
