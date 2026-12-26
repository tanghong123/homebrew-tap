class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.713.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "e8abca093f4fdc4c209297e2efc5be29d31419854973f695e82f8307a3b12194"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "590d73e81d09cefbce7e0dedf1457d3328a8c235bcd67479340af40422140777"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "886764390c8a91f8c9c07ebc1680cec825b24f941860a4a0110b2f9d77aad19e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.713.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94fdc744ea0a655880c61004dcb4ffd40cdb7155f07785c8da2d47e7e443b717"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
