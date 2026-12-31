class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "feat/pdf-dark-mode",
      revision: "51628e37d6a9319353cbb5d3be74f97494d15f23"
  version "0.5.0-darkmode2"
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
