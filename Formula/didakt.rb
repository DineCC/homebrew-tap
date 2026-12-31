class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "dinecc",
      revision: "38feda4a09e78cbe081aef22b87aaa516e0d908e"
  version "0.5.0-dinecc2"
  license "MIT"
  head "https://github.com/DineCC/didakt.git", branch: "dinecc"

  depends_on "rust" => :build
  depends_on "mupdf-tools"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "didakt", shell_output("#{bin}/didakt --version")
  end
end
