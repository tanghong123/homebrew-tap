class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.600.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "0c11d04d023ac11121ac6d3cd80a5d3ca77fd6e282e9f836f2764d41811041c9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "00474350d1ea0781342391a3c7427469c183e920d3696ed458b73e77e543ec28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d6524d3abf74c5605202d9422170b069e7020bc50bcd2fa69c54e7cd5b78d7af"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6fcc437238915183448e2b81ca1d73e3088c95f5bd05dddc4e889223efaee93"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
