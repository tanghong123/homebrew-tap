class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.622.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "acb7ab82e5232e55b218dac152ed70fed646f8fca85f8853f510acbf1b43af58"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "98fd138d740bf2ccef9ebffa478fc47674542df41deb661fd1d1ae7fd6266fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2b9c298e6feb52b57afb95e966b838703e04d21e387f2e26bbae973a330f9a3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f89fe673f1f4394d3d272c4cdcd9bbb293d87001e0ccc5bfc9df0e1dfda7be20"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
