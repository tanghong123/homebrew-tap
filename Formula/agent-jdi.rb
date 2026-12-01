class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.592.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8b5e64d09f4ee5062ba1816d80d146a43f13e97d649270f50d35b1e29e31f6ea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "dc392e05d4551d86573f45f21383c677875ecb8a26302e7cb3c892cc0ab218f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36b88a5f0a48ddcccd1450f22a788d1589ac9976473778bdee4b38ae94152e8b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e5318169bb829109aa0f54af857d74379edb3d7ae7a3f9b3ef4f8d82cb8badb"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
