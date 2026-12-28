class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.720.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "5c3a73a0d77d27f65ba38b003d91a1b4c4ff11571e2256ed561bb566051bb4de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "98136db2c55f529c022b4fedbdd644f3bc914257ee77e9145eec0a35b5afd67d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "222d5cb9af90603f2ca1cfe1087c9ccb100798ace1eb605669425a0315ce8680"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8cc6dca49257ca84cf0bd4fcdd16d4953c13c1cdcbd474d8e4c9edda08008ea"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
