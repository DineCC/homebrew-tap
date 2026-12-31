class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "feat/pdf-dark-mode",
      revision: "57b1074527744c4744ff0b9e446144ff55e392b2"
  version "0.5.0-darkmode1"
  license "MIT"
  head "https://github.com/DineCC/didakt.git", branch: "feat/pdf-dark-mode"

  depends_on "rust" => :build
  depends_on "mupdf-tools"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "didakt", shell_output("#{bin}/didakt --version")
  end
end
