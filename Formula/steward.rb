class Steward < Formula
  desc "Check a dev box against a plan's step headers"
  homepage "https://github.com/tanghong123/homebrew-tap"
  version "0.6.1"

  # Binary-only distribution: the source repository is private; prebuilt binaries ship as release assets on this
  # tap itself.
  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.1/steward-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "765b4efab0b78fe7d6af8e6d6e3e7cb9ea464895d79ff0f23a81423826b3c01d"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.1/steward-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "00a7fbcbeec6cc20c9b5aadd92d7a6632853eda1c538f8fedde81383d7bb4320"
    end
  end

  def install
    bin.install "steward"
  end

  test do
    assert_match "steward #{version}", shell_output("#{bin}/steward --version")
  end
end
