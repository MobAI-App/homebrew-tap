# Formula for mobai-ci: run MobAI mobile UI tests (.mob, .mobflow and Maestro
# flows) on local simulators, emulators and devices, in CI or on a laptop.
#
# Releases ship prebuilt tarballs (the binary plus LICENSE-BINARY.md) and a
# `checksums.txt`, uploaded by `make mobai-ci-publish` in the mobai repo. After
# each release, bump the four release URLs (sed -i "" s/0.10.2/<new>/g) and
# paste the sha256s from:
#   curl -sL https://github.com/MobAI-App/mobai-ci/releases/download/v<version>/checksums.txt
class MobaiCi < Formula
  desc "Run MobAI mobile UI tests on simulators, emulators and devices"
  homepage "https://github.com/MobAI-App/mobai-ci"
  version "0.18.7"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.7/mobai-ci_0.18.7_darwin_arm64.tar.gz"
      sha256 "fe637dc2f9ff8aebecce21c412934855c5f6b7e129643272ecbe7a814056d7bf"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.7/mobai-ci_0.18.7_darwin_amd64.tar.gz"
      sha256 "729f27e2300cde3bf37831069d213e83da88b23d67ca6a352a958c37c919d6b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.7/mobai-ci_0.18.7_linux_arm64.tar.gz"
      sha256 "e8c6af13cc14acae8119aa55305ede3948853b0a5ecfb924fa2050aa3f0bcc47"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.7/mobai-ci_0.18.7_linux_amd64.tar.gz"
      sha256 "2522ad155166c4d40df3af8c6dbf42af268aaab2adacb4a2d5b86739b00a8422"
    end
  end

  def install
    bin.install "mobai-ci"
    prefix.install "LICENSE-BINARY.md"
  end

  def caveats
    <<~EOS
      Run a folder of tests on the only connected device or booted simulator:
        mobai-ci test ./flows

      iOS simulators need Xcode; Android needs adb and an emulator or device.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobai-ci --version")
  end
end
