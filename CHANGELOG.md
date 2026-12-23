# Changelog

## [2.0.0](https://github.com/joke/zim-kubectl/compare/v1.2.1...v2.0.0) (2026-12-23)


### ⚠ BREAKING CHANGES

* the module now loads only if the tool is on PATH when the shell starts. Setups that rely on asdf with direnv, without asdf shims on PATH, no longer get completions or init scripts.

### Features

* remove the asdf fallback ([620de31](https://github.com/joke/zim-kubectl/commit/620de31ed643189d31da31d71c0575cd9874a82d))


### Bug Fixes

* correct the kubectl aliases and their documentation ([9869e85](https://github.com/joke/zim-kubectl/commit/9869e85d7444a42de4954430616e8e31be8c42c7))
* regenerate cached files reliably ([40647be](https://github.com/joke/zim-kubectl/commit/40647be7ccfa5c0484b1f0d1457739b2ee2517f2))
* skip dotfiles in the zsh hooks ([6b28ceb](https://github.com/joke/zim-kubectl/commit/6b28ceba455813060ff3c9930edc273ca80caa38))

## [1.2.1](https://github.com/joke/zim-kubectl/compare/v1.2.0...v1.2.1) (2023-03-12)


### Bug Fixes

* new version detection message ([9fe69ad](https://github.com/joke/zim-kubectl/commit/9fe69ad96e8e86e322dc7f9af7dd29d48209090b))

## [1.2.0](https://github.com/joke/zim-kubectl/compare/v1.1.0...v1.2.0) (2022-09-25)


### Features

* Added alias lookup ([c2f6d67](https://github.com/joke/zim-kubectl/commit/c2f6d671fbc37a845ab3fb099a86ba8b78a67924))

## [1.1.0](https://github.com/joke/zim-kubectl/compare/v1.0.3...v1.1.0) (2022-09-17)


### Features

* check dumpfile after completion update ([60d8daf](https://github.com/joke/zim-kubectl/commit/60d8daffc2304d97a09405b9ccf9a4234cfed42b))

### [1.0.3](https://github.com/joke/zim-kubectl/compare/v1.0.2...v1.0.3) (2022-09-16)


### Bug Fixes

* asdf handling ([51aa6fb](https://github.com/joke/zim-kubectl/commit/51aa6fbd6a0beeca39b5810a12ed475952bd9fd1))

### [1.0.2](https://github.com/joke/zim-kubectl/compare/v1.0.1...v1.0.2) (2022-09-15)


### Bug Fixes

* improve completions ([87e1846](https://github.com/joke/zim-kubectl/commit/87e18460f8830a64efa63bab614d90890b8159be))

### [1.0.1](https://github.com/joke/zim-kubectl/compare/v1.0.0...v1.0.1) (2022-04-19)


### Bug Fixes

* fix resource creation ([44c448f](https://github.com/joke/zim-kubectl/commit/44c448f07f7c4532ab7b920e204c577b1ef4964a))
* settings ([01bbcbf](https://github.com/joke/zim-kubectl/commit/01bbcbf3cd3bd8841a99d432736c06ee023f403f))

## 1.0.0 (2022-04-02)


### Features

* additional api-resources ([f873350](https://github.com/joke/zim-kubectl/commit/f873350a104e391eb0a174529d335f0c11d1aee6))
* create api resources ([ae0482b](https://github.com/joke/zim-kubectl/commit/ae0482b7c64cdc7304e238c7c699af1601291840))


### Miscellaneous Chores

* release 1.0.0 ([c163f6e](https://github.com/joke/zim-kubectl/commit/c163f6ece5f15ab77369e32a4cbb183e26c33809))
