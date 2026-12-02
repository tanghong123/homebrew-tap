class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.594.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d20106ac70d23514a61c0e69f1b38b8442b7b4f8f21fe3a3742a4d81e4f9a5ba"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1ca2e92f7d01b4ca76ab4e7a62f041652fcd527101bcd2ea5550e76a3bf999d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d75cb56eb94046c2afbd2266f518ed25128f965c341f38e23f3eb83719f51ac"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.594.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e125d6c1996639f193ce97b6995e0c4bb99aafe7d7834c7f212349db8c3d00b8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
