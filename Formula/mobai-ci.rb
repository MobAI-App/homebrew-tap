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
  version "0.20.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.0/mobai-ci_0.20.0_darwin_arm64.tar.gz"
      sha256 "5b4e074bf4b46c279a5d58a09070fd28e5460d4ac260e228dcc0f666cf722e23"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.0/mobai-ci_0.20.0_darwin_amd64.tar.gz"
      sha256 "aa3006574ace541546c0b56a2ae73967cfa017cfcf2c0be3a55e486f744d8d20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.0/mobai-ci_0.20.0_linux_arm64.tar.gz"
      sha256 "9cde29bb63fe38560111466de2e7a41fcfacdd1a65c4982d537c6a2a0afbb937"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.20.0/mobai-ci_0.20.0_linux_amd64.tar.gz"
      sha256 "a67c142066e1e8bab0664459b71df1e7dabf7987d6ce98efbe60cd2cd4d939e0"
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
