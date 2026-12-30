class Ryp < Formula
  desc "File encryption with passwords, key pairs and key thresholds"
  homepage "https://github.com/Aureuma/ryp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.9.0/ryp_0.9.0_darwin_arm64.tar.gz"
      sha256 "0ec8a0dd678ead4139dc2ebba9be578c761e93040f8dbf713022111702a249b9"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.9.0/ryp_0.9.0_darwin_amd64.tar.gz"
      sha256 "9155d0aa40ee3573470483d2a8ad8f1c77f9e96637394057e36f4d11a5364fc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.9.0/ryp_0.9.0_linux_arm64.tar.gz"
      sha256 "5376d2ff47717dcb90af2ca247877b34ae351e76ddb71dec76d53482cd14476f"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.9.0/ryp_0.9.0_linux_amd64.tar.gz"
      sha256 "ddb69e3144126d25fcc352592b7592732d892bf1118487e5916c50a76e282dfc"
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
