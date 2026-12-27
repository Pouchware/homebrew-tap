class Pockettsql < Formula
  desc "Lightweight T-SQL server backed by SQLite"
  homepage "https://pockettsql.com/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.1/pockettsql-macos-aarch64.tar.gz"
    sha256 "511826bd90034fe89ca08cd8e1416a08d3d591269d8fb4222048a8076db62ffa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.1/pockettsql-linux-aarch64.tar.gz"
      sha256 "c65b041835b7487bbe13972707c5583142ffacf4024c0f9f579176ff9e69b284"
    else
      url "https://github.com/Pouchware/pockettsql/releases/download/v0.1.1/pockettsql-linux-x86_64.tar.gz"
      sha256 "f74c6c20e7a3bcb575818f9c5bf472ddabefc2546d727e57b1f739ccb24a48e7"
    end
  end

  def install
    bin.install "pockettsql-server", "pockettsql-migrate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pockettsql-server --version")
  end
end
