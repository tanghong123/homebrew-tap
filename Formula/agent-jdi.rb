class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.686.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "5249aefa36275321644c635a331319077bf4ca40ef0b48006608717b83838c94"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5e3f051848a16489556e11db1c3f043ef23a5407434053f495cbbc23f6485de5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "910c8650e2698393e8af0b0e3aa2ca6493a55b910952b619e064fd1654cbda3d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.686.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b8bb6ca4aa4e206cebc8d3384856f4c460819989a038c0168e8b81a1bb2a0a5"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
