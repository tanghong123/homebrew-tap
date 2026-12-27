class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.715.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a541dcf61e9d83896c4ec381cd6b28fbac8772ecdc24a33128ce8fc9838120df"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4a07e485c610f80d34bfd3f53daaa3716aef67726bc03834699e559f1859c1b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "556dfd16a70f58cbe5910132187eaaaf75a7b2d4dbb973e5ec9f70f90f9410a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe4725c5b1631d6651d93cbb664e9cbc618780325a79be763a0f78c0cfdab909"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
