class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "dinecc",
      revision: "9e021aa59e6b4530f129619bc38b1a8ad34d3f2d"
  version "0.5.0-dinecc3"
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
