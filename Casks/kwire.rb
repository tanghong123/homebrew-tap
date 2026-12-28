cask "kwire" do
  version "2.7.4"
  sha256 "61389b9579e31221eb7099a09d4dabd87318f4f993bff6f93338764d404ae5bc"

  # Copied from kwire's (private) release to this public tap's Releases, as Crux's are.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-#{version}/Kwire_universal.app.tar.gz"
  name "Kwire"
  desc "Desktop app for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"

  depends_on macos: :big_sur

  app "Kwire.app"

  zap trash: [
    "~/Library/Application Support/Kwire",
    "~/Library/Application Support/kwire-tui",
  ]
end
