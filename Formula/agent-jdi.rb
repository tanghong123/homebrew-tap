class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.614.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a6e81d51d6bdf1fada5befbb2beb2cb40822bee0ce74b6a011fc6ff1b58903f7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4fe5d82587819214c6d1222f686e169b005912e4cd365a1e4a039adaf72665c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df0ca482d1c2c8816a4484006f03d7f2bc1555700764016095c35f300f93b016"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.614.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e66ea5b4893ef4b85b1571c4bb0ba7aa2b48b7e30a1413f51cba7a6e47139c8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
