class Ryp < Formula
  desc "File encryption with passwords, key pairs and key thresholds"
  homepage "https://github.com/Aureuma/ryp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.1/ryp_0.10.1_darwin_arm64.tar.gz"
      sha256 "6b8a6427fbd92ea9230584a7ea012fc76521f258d4f3911ee0a473bfc53dd46c"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.1/ryp_0.10.1_darwin_amd64.tar.gz"
      sha256 "c2b9006393d8f10e298e0b6b5c1501f90a12e1bb4d5083f1fc881bc5222e8a7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.1/ryp_0.10.1_linux_arm64.tar.gz"
      sha256 "e8498e15548e17f47add70981439221ddd24328ca4258139463e00afc3787f46"
    end
    on_intel do
      url "https://github.com/Aureuma/ryp/releases/download/v0.10.1/ryp_0.10.1_linux_amd64.tar.gz"
      sha256 "d9362f37f79a1404566b128dcaa6912545a0201e293a10f8886d5efb737f1fb9"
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
