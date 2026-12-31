class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "dinecc",
      revision: "98bf408d6268ce5bf4d459014078b5988b5e7e2f"
  version "0.5.0-dinecc5"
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
