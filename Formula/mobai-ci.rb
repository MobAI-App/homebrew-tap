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
  version "0.18.8"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.8/mobai-ci_0.18.8_darwin_arm64.tar.gz"
      sha256 "b809284aef2db0fe449d98d7022b2ec4553167be9cb54f3f5dda52e84663b6c2"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.8/mobai-ci_0.18.8_darwin_amd64.tar.gz"
      sha256 "238220b8ff0395ae8e15533922f6e71ad05132e5501350a2a4c6ddaf14d86083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.8/mobai-ci_0.18.8_linux_arm64.tar.gz"
      sha256 "f1f66cb5eed2d73e5e6aa02a4e16c78f1419ef7d1fd82f94ef0cfa268a2d8009"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.18.8/mobai-ci_0.18.8_linux_amd64.tar.gz"
      sha256 "d78a8a41e87f7dd16468b8dbcb8c9bc72e5410d1b23d391059d477913d2866ce"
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
