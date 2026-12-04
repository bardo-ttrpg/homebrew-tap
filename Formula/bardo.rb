class Bardo < Formula
  desc "Local CLI that turns your coding agent into a tabletop RPG Game Master"
  homepage "https://bardo.gg"
  url "https://registry.npmjs.org/@bardo-ttrpg/cli/-/cli-1.1.0.tgz"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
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
