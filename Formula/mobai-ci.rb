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
  version "0.19.1"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.1/mobai-ci_0.19.1_darwin_arm64.tar.gz"
      sha256 "414c1fe64f15c946ab9db937cee677bb46b88196fe35c2de32ff875d4ea4f2ca"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.1/mobai-ci_0.19.1_darwin_amd64.tar.gz"
      sha256 "a32a602e592c40f5aeec9e18d654b2e2452aff2fcaa63a81547fe6abab219100"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.1/mobai-ci_0.19.1_linux_arm64.tar.gz"
      sha256 "f62bf9ed076e8fb8e5c14671801244159c14bd80afc2709db5f21e3e0c8e3307"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.1/mobai-ci_0.19.1_linux_amd64.tar.gz"
      sha256 "6a0d83e4268313b61b5113820e55ce4ddfd3b6d5a7f87ff5e01a1d68fdc7cbb1"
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
