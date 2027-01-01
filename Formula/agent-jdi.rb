class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.742.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1fa3f8432c9b8cf28927b913a50714334c1a63494a6168c91ae451fc88893954"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "3233e07db894819fcca073a402f4c003f2a85eb69c504e9c07676f98704e9835"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1848129c9d295f726d6c25731c1c4c10cf0cdbeabbe598e012d41f85573e154"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1a36b02f7a790770c8584724cc4b8878a729c0790e70eb77a879b3fb2c9885b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
