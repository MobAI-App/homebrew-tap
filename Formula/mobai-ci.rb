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
  version "0.19.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.0/mobai-ci_0.19.0_darwin_arm64.tar.gz"
      sha256 "3f57447e802b0a4982f47638c19fb41a1c4028126ddc93ee435a57f98e147d6a"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.0/mobai-ci_0.19.0_darwin_amd64.tar.gz"
      sha256 "3508f6143f5e4e7762c004bb810a9b0de86c29c9c63462a938f2cdc30d352b1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.0/mobai-ci_0.19.0_linux_arm64.tar.gz"
      sha256 "b21975e0b1aaee373f7f6d56d57962ffe5cc3fb31d4d6373c7ac977370e660a6"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.0/mobai-ci_0.19.0_linux_amd64.tar.gz"
      sha256 "0f887a92c33e827fd7e7b397cb8b1e4c10a00162342e1454bfba3f18a97f26c3"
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
