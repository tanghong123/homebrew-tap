class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.669.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7f21a068a55ee7d180f71b247493218590a156373cda414ba88b1c5ec9c1bc34"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ec8898943c98609c3e520129dd67409562a06ffe3e9d024daea205b894a8988a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a053555b6d4d21c660122d6ac721bd8ca7005a7ddc1fca38094c8192cc2d19c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.669.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c69aa06056e706238f0dc8445ff8e0597883bbf05debb11deac46c6538dde53"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
