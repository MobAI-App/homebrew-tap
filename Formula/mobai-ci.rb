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
  version "0.21.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.21.0/mobai-ci_0.21.0_darwin_arm64.tar.gz"
      sha256 "b0ec221df3aa5e69a1153819037a0a2f1940510bd692ac2e5216615676e3c1ae"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.21.0/mobai-ci_0.21.0_darwin_amd64.tar.gz"
      sha256 "7d39c9ae8b7929fcdcf9bbe961fac01ec7611f856fb34e07f2771892025bb135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.21.0/mobai-ci_0.21.0_linux_arm64.tar.gz"
      sha256 "bf40fc51bfb702533f90c9e4beee116ad038ba35c4f2719b224b275893802ddb"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.21.0/mobai-ci_0.21.0_linux_amd64.tar.gz"
      sha256 "cb506bde7313160a853b4bf6ce68462bb1a6bf29085196dba9a669e16a7bca6f"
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
