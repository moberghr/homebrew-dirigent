class DirigentCli < Formula
  desc "Runs coding agents in git worktrees and shows which one needs you"
  homepage "https://github.com/moberghr/dirigent"
  # Points at the published npm tarball. After `npm publish`, update both the
  # version in the URL and the sha256 (see packaging/homebrew/README.md).
  url "https://registry.npmjs.org/@moberg_hr/dirigent/-/dirigent-3.0.6.tgz"
  sha256 "d729e88cc7542ee83f6a69b5a08778c54fc8f8f9b2e289b2d69065d26d868a56"
  license "MIT"

  depends_on "node"

  def install
    # npm >= 11.19 skips dependency install scripts unless allow-listed, which
    # leaves better-sqlite3 unbuilt and node-pty's spawn-helper non-executable.
    system "npm", "install", *std_npm_args, "--allow-scripts=better-sqlite3,node-pty"
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dirigent --version")
  end
end
