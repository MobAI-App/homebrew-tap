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
  version "0.20.1"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.1/mobai-ci_0.20.1_darwin_arm64.tar.gz"
      sha256 "50a987bbaac323038f249221ef7d1452e56234bde1bd223987ccf91f8b70fc24"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.1/mobai-ci_0.20.1_darwin_amd64.tar.gz"
      sha256 "2ac429b9f3d27faf449a6bb60726a1d61ca42a0ff73173f85883babd3b66f759"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.1/mobai-ci_0.20.1_linux_arm64.tar.gz"
      sha256 "987fb996a5ef4b24e42c576765b5791c2ce3c576cd9cc8b373aed2fd1ced282f"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.1/mobai-ci_0.20.1_linux_amd64.tar.gz"
      sha256 "f8e173fc19a75a115bd2dd93ea9408d5f02eed783cf2b84f2c0346ef9d9bbfc8"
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
