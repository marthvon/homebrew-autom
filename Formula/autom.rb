class Autom < Formula
  desc "Data-aware database schema reconciliation for PostgreSQL"
  homepage "https://github.com/marthvon/autom"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/marthvon/autom/releases/download/v1.0.0/autom-macos-arm64"
      sha256 "1c5fc0926382ca77504fa95ea7445cd497c0f2fbbe7aca580c88510bda83d20b"
    end
    on_intel do
      url "https://github.com/marthvon/autom/releases/download/v1.0.0/autom-macos-x86_64"
      sha256 "52d26d51564638d2d4a36994eafab17205996e72e44c0014b4cedafc85bbd7c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/marthvon/autom/releases/download/v1.0.0/autom-linux-arm64"
      sha256 "4999ea410c1a960bcf698b1a5d585af7117cdb83fac82d1505b1d07bcb028b6f"
    end
    on_intel do
      url "https://github.com/marthvon/autom/releases/download/v1.0.0/autom-linux-x86_64"
      sha256 "6c2e13d7eee2a4571285a6feef5207056f658639c49ff3ba8ae90f589dada065"
    end
  end

  def install
    bin.install Dir["autom*"].first => "autom"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/autom --version")
  end
end
