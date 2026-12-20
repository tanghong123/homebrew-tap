class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.692.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "13249768d2aa076a564c10619d506cc06f46fad4eddf517cbfcbbd8ab58bdcd0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5ba153c1212ed73d29fb6eb806e1ff2073fd5560ffcac88756d453e1d314e797"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be33ac5802108668c288e381f6bf6d293d7be609473dc61304ff7882f408bc63"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c0615ea3eae44e097724dcbdf4adec44c3f33b16fb849aa464bdc11c6ee9f7f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
