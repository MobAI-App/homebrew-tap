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
  version "0.22.2"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.2/mobai-ci_0.22.2_darwin_arm64.tar.gz"
      sha256 "6b34cd076afa8ca6f6f12a8bb58d9f864e5068f6744ce5b2c89f8f4096aa0e5a"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.2/mobai-ci_0.22.2_darwin_amd64.tar.gz"
      sha256 "cf81f0e2a404d3a67164fcb6b0433c0e3623ebbe042ef62f92c4934eaf162f20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.2/mobai-ci_0.22.2_linux_arm64.tar.gz"
      sha256 "7ca60825d12fea6c907af3aa0b32340da3b105d31bec1938a6bb68bf623ef886"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.2/mobai-ci_0.22.2_linux_amd64.tar.gz"
      sha256 "b26549b7d904e36fff4b90ff5a1a105e947e3b51e9b1d65cdb5473242e2f8f52"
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
