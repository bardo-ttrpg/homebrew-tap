class Bardo < Formula
  desc "Local CLI that turns your coding agent into a tabletop RPG Game Master"
  homepage "https://bardo.gg"
  url "https://registry.npmjs.org/@bardo-ttrpg/cli/-/cli-1.0.2.tgz"
  sha256 "3b96cbad8c11f18facfeff80c943f29c9889268487fc1c74b4f8fef81accd419"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bardo --version")
    system bin/"bardo", "init", "the-lost-bell"
    assert_path_exists testpath/"the-lost-bell/bardo.json"
  end
end
