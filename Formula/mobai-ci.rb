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
  version "0.18.6"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.6/mobai-ci_0.18.6_darwin_arm64.tar.gz"
      sha256 "d4a4f9f64ce2f3351022a4c3f34ed5df8b84bb4243b83063499989ac2dc1f72f"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.6/mobai-ci_0.18.6_darwin_amd64.tar.gz"
      sha256 "b40f0259b119946a9ba5b3fa274080a5f4836ffe4ecfeeeb368b653c451f83ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.6/mobai-ci_0.18.6_linux_arm64.tar.gz"
      sha256 "b82f2fce2c2799b78333e7c6ec92d25cd9b343a798894364a391e06151c9bc9c"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.6/mobai-ci_0.18.6_linux_amd64.tar.gz"
      sha256 "8abbdad6420b6580dc7318f6aff4218fca4635a9060da55287e9cac4f6846081"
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
