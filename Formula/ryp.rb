class Ryp < Formula
  desc "File encryption with passwords, key pairs and key thresholds"
  homepage "https://github.com/Aureuma/ryp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.11.0/ryp_0.11.0_darwin_arm64.tar.gz"
      sha256 "8879fefca5877430ca777483d6f27648d442d4572b545b04e9a26a6e3b29d00f"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.11.0/ryp_0.11.0_darwin_amd64.tar.gz"
      sha256 "34220ea080c5147e7157d5cb3025349135f0bd7a8c33fba972000e62a464a3d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.11.0/ryp_0.11.0_linux_arm64.tar.gz"
      sha256 "dafec71e27fef3fae09ebe2e8ca08d9cf6cca07ec9343d4a8771db3fdc19ce11"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.11.0/ryp_0.11.0_linux_amd64.tar.gz"
      sha256 "953132258764b3b03992919f808bdddcc7c5467099b07963c7298650dc185d9c"
    end
  end

  def install
    bin.install "ryp"
    doc.install "THIRD-PARTY-NOTICES.md"
  end

  test do
    assert_match "ryp #{version}", shell_output("#{bin}/ryp --version")

    (testpath/"password").write "test passphrase\n"
    (testpath/"wrong").write "another passphrase\n"
    (testpath/"note.txt").write "secret note\n"

    system bin/"ryp", "--password-file", "password", "--discard-inputs", "note.txt"
    refute_path_exists testpath/"note.txt"
    refute_match "secret note", (testpath/"note.txt.ryp").binread

    output = shell_output("#{bin}/ryp -d --password-file wrong --keep-inputs note.txt.ryp 2>&1", 1)
    assert_match "Invalid or insufficient credentials", output
    refute_path_exists testpath/"note.txt"

    system bin/"ryp", "-d", "--password-file", "password", "--keep-inputs", "note.txt.ryp"
    assert_equal "secret note\n", (testpath/"note.txt").read
  end
end
