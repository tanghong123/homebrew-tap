class Mdrev < Formula
  desc "Review Markdown like code: git-history redlines with blame and notes"
  homepage "https://github.com/tanghong123/homebrew-tap"
  # Prebuilt bundle: the CLI and engine compiled into one file plus the viewer's
  # built assets, and the node it runs on: Node 24, the version its tests run
  # on, at libexec/node/bin/node. So it depends on no node of Homebrew's.
  #
  # One package per CPU, each carrying Node's own build for it; Homebrew
  # installs the one for the machine. `brew tap` reads every formula as every
  # OS and architecture, and a formula with no url on one of them makes the
  # whole tap untappable, so the default below is the Apple-silicon package, the
  # macOS blocks name each CPU's, and the macOS requirement refuses the rest.
  # The version is said outright: read from "…-macos-arm64.tar.gz" it is "64".
  url "https://github.com/tanghong123/homebrew-tap/releases/download/mdrev-1.1.102/mdrev-1.1.102-macos-arm64.tar.gz"
  version "1.1.102"
  sha256 "b97f47b1af9d69fc509ca4ec156733de5632db6ddedbe18df6ffdc4301670e17"
  license all_of: ["MIT", "OFL-1.1"]

  # macOS only, Ventura or later: Node 24's own builds run on macOS 13.5 or later
  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/mdrev-1.1.102/mdrev-1.1.102-macos-arm64.tar.gz"
      sha256 "b97f47b1af9d69fc509ca4ec156733de5632db6ddedbe18df6ffdc4301670e17"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/mdrev-1.1.102/mdrev-1.1.102-macos-x64.tar.gz"
      sha256 "0bf4d7a302180bb3e6e1a779d54081b50984506a7abf8da1d76c79e1090b0f66"
    end
  end

  def install
    # keep the tree intact — each program resolves its vendored shiki and the
    # guest bundle relative to itself — and expose only the launchers on PATH
    libexec.install Dir["*"]
    # `mdrev` ROUTES; it is not a viewer. The tarball's dispatcher sends a
    # document to the viewer (mdrev-v2.js) and the installation's own commands
    # (the skill, the Finder app, mdrev://, device pairing) to mdrev.js. So the
    # command is a wrapper around it, carrying the dispatcher's own marker line,
    # which `mdrev --install-finder-app` looks for in the launcher on PATH before
    # baking it into a droplet. It names no node: the dispatcher runs the one
    # the release carries (libexec/node/bin/node), also from a droplet, whose
    # `do shell script` has /usr/bin:/bin on PATH and nothing else.
    (bin/"mdrev").write <<~SH
      #!/bin/bash
      # mdrev-dispatch — this command routes to the viewer or the installation's commands
      exec "#{libexec}/mdrev" "$@"
    SH
    chmod 0755, bin/"mdrev"

    # and the three it hands work to: mdrev-legacy, the installation's commands
    # (the name stays for scripts that call it; the viewer it named is retired);
    # mdrev-cli, the command line a host application calls for mdrev's store;
    # and mdrev-v2, the viewer under its own name, which is also the sample host
    { "mdrev-legacy" => "mdrev.js", "mdrev-cli" => "mdrev-cli.js", "mdrev-v2" => "mdrev-v2.js" }.each do |name, entry|
      next unless (libexec/entry).exist?

      (bin/name).write <<~SH
        #!/bin/bash
        exec "#{libexec}/#{name}" "$@"
      SH
      chmod 0755, bin/name
    end
  end

  def caveats
    <<~EOS
      mdrev carries its own node (Node 24, the version its tests run on, built
      for this Mac's CPU; it needs macOS 13.5 or later) and runs on no other,
      so it no longer needs Homebrew's. If Homebrew installed node only for
      mdrev, its next cleanup removes it; if you use node yourself, keep it
      with:
        brew tab --installed-on-request node

      mdrev shells out to the system git for history, so git must be on PATH.
      A file outside any repository still opens, as a plain viewer.

        mdrev doc.md --last 3   # the file's last three changes, as a redline
        mdrev doc.md            # just read it
        mdrev                   # mdrev itself: its guide's Getting started the first time
        mdrev --guide           # mdrev's own guide, any time
        mdrev --status          # is the shared viewer running?  --stop ends it

      The viewer renders in your browser. The first mdrev starts one shared
      background viewer on port 4600; later files open in it, so every
      document shares a warm process. It answers only this machine and only
      your account: the address mdrev opens carries a one-time code (from the
      key kept at ~/.mdrev/token) that becomes a cookie, so a bookmark without
      it works from then on. A tab that says it is "not keyed" just needs one
      `mdrev <file>` again.

      The original viewer, which rendered server-side, is retired: `--legacy`
      is accepted and ignored, and `mdrev --stop` also ends one an older
      install left running.

      Select text to annotate it, or to copy it with its source attached
      (press c) for pasting into another document.

      Right-click a file or a folder in the left column to reveal it in Finder
      or copy its path.

      Review notes can be closed from the viewer or the command line:
        mdrev --notes                  open notes across the repo
        mdrev --resolve ID --note "…"  close one

      Reviewers on different machines can share threads about a document.
      Pair this machine once, through your agent ("set up shared review")
      or in your own terminal:
        mdrev --review-pair

      mdrev ships the skill that teaches an agent to use it. knack runs the
      install itself, so adopting is the only step:
        knack lib adopt mdrev --via mdrev:$(mdrev skill recipe) --agent claude --yes

      Embedding mdrev in an application of your own? The developer guide and
      the sample host's source ship with it:
        open #{opt_libexec}/docs/embedding-guide.html
      (or take mdrev-embed-#{version}.tar.gz from the GitHub release, the kit
      without the viewer app).

      To open Markdown from Finder:
        mdrev --install-finder-app
      It then says whether mdrev is the default app for .md files. macOS may
      ask you to confirm mdrev as the default app; if it asks and you want
      mdrev as the default, approve it. To check, double-click a .md file in
      Finder: if it opens in mdrev, you're done. Otherwise: Get Info on a .md
      file -> "Open with:" -> mdrev -> "Change All...".
      Running it again rebuilds the same app.
      After an upgrade, the next `mdrev` you run in a terminal brings an app
      you have up to date with no dialog; it never adds one you removed.
    EOS
  end

  test do
    assert_match(/^v24\./, shell_output("#{libexec}/node/bin/node --version"))
    # no node on PATH: the command runs on the node it carries
    with_env(PATH: "/usr/bin:/bin") do
      assert_match "mdrev", shell_output("#{bin}/mdrev --help")
      assert_match version.to_s, shell_output("#{bin}/mdrev --version")
    end
  end
end
