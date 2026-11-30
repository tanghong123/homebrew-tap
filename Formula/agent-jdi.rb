class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.585.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "29802869207289ca8c05c8712fa6f450ed0d0288acd5613059a8d9f5eedabf7f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "74eaa0d6720da6eb77fa1cc66e444d46d738cefb500d6a357e8f520afdd29f41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f93c17c7e7ddb83db3f5d92135f64f46ff3c206ce9c74021bdfd4dc0d29a25b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c48ac56e1b635c1230886c8f37d50632fc15f359990bd55c7b7bfba79d9758f8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
