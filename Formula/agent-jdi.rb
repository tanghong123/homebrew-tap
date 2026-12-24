class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.705.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1e26f539fbb76e3df54142ec7e4993aa8afd7d2dab02056c0f2aa6fcad7574b8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "da8649340ecc68e5e61bb1276fb2df09b46cd3272ef89aaedeae278ff13d6721"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4771097ea4f0b63fc5b808f268437a75178403672a63e910ce7fb9f8e8d3ca0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be9158df51a3b763d1e37ddd3ecfa93e2bbad5d196c462246dfbdbcf3239db22"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
