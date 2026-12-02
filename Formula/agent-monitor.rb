class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.601.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "29031bc74603f9716fe10621e4f48244e71b745cf1d012b47438e4e3bbc79359"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "dc022945036994880b26ce73c6d66735af355cdd42506c56b687518f90285fda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8959142c0a2b3618a7a0211b2a8de6bae83ee8adc7616ea9c2e94581db8d1756"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1beb1414eb3228fedeccc99ad443a07e6c83697f4901e99ddd7c66411f73a28"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
