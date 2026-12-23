class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.699.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "99a672548cd6b22fe3de4b76bf4e1ddd5772a67d59e65c5a64902b49381a8f08"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4205ba142ad152b10dd4afed8623b12e04747a1b7ac14d2b3607b393534bb50a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9451f237f2579eedbbafb1a885375d597f00b65ff147c24884e2674d388f0964"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7fe8b5c233aa66fbd3e147e9c3909c896c513dc52ded617a442df83d9a0ed36"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
