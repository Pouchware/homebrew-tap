class Pockettsql < Formula
  desc "Lightweight T-SQL server backed by SQLite"
  homepage "https://pockettsql.com/"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.2/pockettsql-macos-aarch64.tar.gz"
    sha256 "d980498061de71994c709543c8da1d4680f619ce5200ad2d9e2cf65c529cae7f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.2/pockettsql-linux-aarch64.tar.gz"
      sha256 "1c05d628ad178674038d7fd5f4b2149e28ea01f46d0e3d32beca2346f45db66b"
    else
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.2/pockettsql-linux-x86_64.tar.gz"
      sha256 "de94c4b5fe44aaf544e7f2c587af64d14c4cce0d75d348155a6804a97ef9f521"
    end
  end

  def install
    bin.install "pockettsql-server", "pockettsql-migrate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pockettsql-server --version")
  end
end
