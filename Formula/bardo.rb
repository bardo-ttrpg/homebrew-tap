class Bardo < Formula
  desc "Turn your AI coding agent into a fair tabletop RPG Game Master"
  homepage "https://bardo.gg"
  url "https://registry.npmjs.org/@bardo-ttrpg/cli/-/cli-1.2.0.tgz"
  sha256 "78a5f6dc38e653876c1075f0a6f4d6600047c4fa0cab191d58aff6c060beff01"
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
