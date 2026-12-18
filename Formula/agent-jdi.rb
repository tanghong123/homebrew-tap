class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.676.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "9b39935341b21fb1f42fb6c441681519c2e51de7126fc9edcfd6c0980a721d0a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c3b905c251c47881e446b331d2e94918e319310751222d1af3b44af369594331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ff7ede9aa3bbbf67d45029a1f1279c221e4351e1f9bc91d6cbe541620f9832f2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.676.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02a8be77eb74047c5d4a5c2711b4d664c501ceca40288d8ad0872de27f50a13d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
