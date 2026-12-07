class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.626.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "289e17716d27b31deb857a41b755f63cfec9b0b1f8d412532f1ef898d52dc462"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "95ebc57a859ec973979e8a5a36f8811dd7067420813aa6683071941169408d8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "684e9af61e83a0c06e014b7961831b8ca1101962f4dab6b45566febf8c05f028"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1af7391a268dc28230a32b0ffe46ba327156054dc3f8eed9c814932ac5cdf229"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
