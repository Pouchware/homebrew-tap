class Pockettsql < Formula
  desc "Lightweight T-SQL server backed by SQLite"
  homepage "https://pockettsql.com/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.0/pockettsql-macos-aarch64.tar.gz"
    sha256 "737458c48f27c9455ed2e435eebdf98a6f3ae8c49908a9df7f30b43686d223c3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.0/pockettsql-linux-aarch64.tar.gz"
      sha256 "39b62411e70eb00c3d4ea1e8500e3aaae9f070597938bffdcb9f3b49c8a5004a"
    else
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.0/pockettsql-linux-x86_64.tar.gz"
      sha256 "c83b538e9169390dd0f3837e4086a454cb7fdc0c51c852781b9d009718980d84"
    end
  end

  def install
    bin.install "pockettsql-server", "pockettsql-migrate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pockettsql-server --version")
  end
end
