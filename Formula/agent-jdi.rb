class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.589.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "aad34b44882863f5e71e5601327c79a3d1729a54c4ecc17b4037829396905fcf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "de48383ad9ee07b974dd65cd97c04fbff720e47b7ec50e9eb32f65c166e3dfcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "160ade056ae1fc911416103a62fe5ba2ee5c5b674cf49d2be46f217ab198a0d3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c733757f2a31fc3e129bced77f4a32990752a886088c1ba96a27bd2faed3f77"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
