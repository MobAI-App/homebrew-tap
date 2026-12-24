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
  version "0.22.1"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.1/mobai-ci_0.22.1_darwin_arm64.tar.gz"
      sha256 "e79079fcac41b1bb04b3fa7b99a27283efb21894197ae90ddd255071fddbe988"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.1/mobai-ci_0.22.1_darwin_amd64.tar.gz"
      sha256 "c53382fdbaca9c2950a51c773d76ff08e5c5efa538f5b90217e5e319666ee77c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.1/mobai-ci_0.22.1_linux_arm64.tar.gz"
      sha256 "fa24e16467b91f8b04c6210be6460787f6dbfb9f80372a6c7192820ef139f8ee"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.1/mobai-ci_0.22.1_linux_amd64.tar.gz"
      sha256 "46aedfbcbf02b27859df8e5dccad58511a7c7fc9b841c29cb8e1bfc54e99ecc2"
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
