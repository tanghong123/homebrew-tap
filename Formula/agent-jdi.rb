class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.581.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1018d101ade15f0853f31039ff4dc9b82b388ab0d9a9986d7a6da2fb32db22a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ee15d6e4bfbd418acd8fdf543f045b057bece326e2e7946dc8a6706a4829d797"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "52a08a7174b9da1a984e7f42864fa71b9e3471de42e4a18449880c6e41ae96cd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5cbafed5fbe62182b66a37cd0629ad2425a15c0f6f7c4a4762c63d89dadf203"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
