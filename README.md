# 小豆 Xiaodou APK — public download & verified mirror

Unofficial public mirror of the official Android build of **小豆 (Xiaodou)**,
published on GitHub Releases so anyone can download it without a Chinese
app-store account or a China-region storefront.

> **Direct download (v16.4.0):**
> https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/download/v16.4.0/xiaodou_16.4.0_com.larus.doubaom.apk
>
> Release page: https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/tag/v16.4.0

![Latest release](https://img.shields.io/github/v/release/sreapnspsgaonspns/xiaodou-apk)

This repository does **not** modify the APK. The file in Releases is
byte-for-byte the official distribution build described under
[Provenance](#provenance--source-chain). Verify its SHA-256 before you
install it — see [Verify before installing](#verify-before-installing-do-not-skip-this).

小豆目前仍是邀请制公测：**安装后需要邀请码才能激活使用，本仓库不提供邀请码。**

---

## Contents

- [Quick facts](#quick-facts)
- [Why this repository exists](#why-this-repository-exists)
- [Download](#download)
- [Verify before installing](#verify-before-installing-do-not-skip-this)
- [Install](#install)
- [Provenance / source chain](#provenance--source-chain)
- [Maintainer pipeline: publishing a new version](#maintainer-pipeline-publishing-a-new-version)
- [Automation](#automation)
- [Repository layout](#repository-layout)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Changelog](#changelog)
- [Disclaimer](#disclaimer)
- [中文摘要](#中文摘要)

## Quick facts

| Field | Value |
|---|---|
| App | 小豆 (Xiaodou) |
| Package | `com.larus.doubaom` |
| Version | 16.4.0 (versionCode `16040040`) |
| File | `xiaodou_16.4.0_com.larus.doubaom.apk` |
| Size | 465,583,182 bytes (444.0 MiB) |
| SHA-256 | `ef0d2aae524fed050bd6426ceb3e4e0cbe70ac49c9302106492c84472a2771e1` |
| minSdk / targetSdk | 21 (Android 5.0) / 35 |
| Developer (store / landing page) | 北京春田知韵科技有限公司 (Beijing Chuntian Zhiyun Technology) |
| Signing | APK Signature Scheme v1 + v2 + v3 present; 1 signer certificate (see below) |
| Signer cert SHA-256 fingerprint | `ff04b47ec9dd20b79f758af67a184926db00ac55cfd2a01e03fba9a1dca9de2a` |
| Signer cert subject | `CN=zaizai, OU=Ocean, O=Ocean, L=BeiJing, ST=BeiJing, C=china` (self-signed, valid 2023-06-12 – 2048-06-12 UTC) |
| Status | Invite-only public beta — an invitation code is still required after installing |
| Release published | 2026-12-25 (UTC), [release page](https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/tag/v16.4.0) |

The SHA-256 above is also in [`checksums.txt`](checksums.txt) in the
standard `sha256sum` format, and GitHub's Releases API reports the same
digest for the asset. All three must agree.

## Why this repository exists

The official site, [imxiaodou.com](https://imxiaodou.com), has **no direct
APK download**. Its Android download buttons send you to Chinese app
stores or to the official Zlink landing page (see
[Provenance](#provenance--source-chain)). If you are outside China, or do
not have an account with a Chinese store (Xiaomi, Huawei, etc.), those
routes are often unavailable, region-blocked, or simply hard to follow.

GitHub Releases solves exactly that problem:

- a stable, public, no-login download URL;
- resumable HTTPS downloads at a predictable address per version;
- a published SHA-256 digest from the GitHub API to check against;
- a permanent release page per version, so old links keep working.

That is all this repository is: a **mirror of the official build plus a
verification trail**. There is no patched, rebuilt, or repacked APK here.

## Download

### Option A — browser (easiest)

Open the direct link:

```
https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/download/v16.4.0/xiaodou_16.4.0_com.larus.doubaom.apk
```

or go to the [release page](https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/tag/v16.4.0)
and click the asset. The download is about 444 MiB, so a slow connection
will take a while — let it finish completely before installing.

### Option B — command line (Linux / macOS)

```bash
curl -L -o xiaodou_16.4.0_com.larus.doubaom.apk \
  https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/download/v16.4.0/xiaodou_16.4.0_com.larus.doubaom.apk
```

### Option C — command line (Windows PowerShell)

```powershell
Invoke-WebRequest `
  -Uri "https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/download/v16.4.0/xiaodou_16.4.0_com.larus.doubaom.apk" `
  -OutFile "xiaodou_16.4.0_com.larus.doubaom.apk"
```

Then **verify** the file (next section) before doing anything with it.

## Verify before installing (do not skip this)

A download can be truncated or corrupted in transit. The checksum check
takes seconds and proves you have exactly the published file.

### Fastest way — use the bundled scripts

Linux / macOS, from a clone of this repo (or after copying
`scripts/verify-apk.sh` next to the APK):

```bash
./scripts/verify-apk.sh ./xiaodou_16.4.0_com.larus.doubaom.apk
```

Windows PowerShell:

```powershell
.\scripts\verify-apk.ps1 .\xiaodou_16.4.0_com.larus.doubaom.apk
```

Expected result: every check prints `OK` and the script ends with
`PASS`. If anything prints `FAIL`, **delete the file and download it
again — do not install it.**

The scripts check, in order:

1. exact file size (465,583,182 bytes);
2. SHA-256 against the value above / in `checksums.txt`;
3. that it is a real APK (ZIP containing `AndroidManifest.xml` and `classes.dex`);
4. if `aapt2`/`aapt` is installed: package `com.larus.doubaom`, versionName `16.4.0`;
5. if `apksigner` is installed: signer certificate SHA-256 fingerprint matches the table above.

### Manual checksum (no clone needed)

Linux:

```bash
sha256sum xiaodou_16.4.0_com.larus.doubaom.apk
# ef0d2aae524fed050bd6426ceb3e4e0cbe70ac49c9302106492c84472a2771e1
```

macOS:

```bash
shasum -a 256 xiaodou_16.4.0_com.larus.doubaom.apk
```

Windows PowerShell:

```powershell
Get-FileHash .\xiaodou_16.4.0_com.larus.doubaom.apk -Algorithm SHA256
```

Or, in the folder containing the APK plus `checksums.txt` (Linux):

```bash
sha256sum -c checksums.txt
# xiaodou_16.4.0_com.larus.doubaom.apk: OK
```

### Verifying on the phone only

Android has no built-in SHA-256 checker for a downloaded file, so the
reliable way is to check on a computer first and then transfer the APK
to the phone. If you can only use the phone, at minimum confirm the file
size is 465,583,182 bytes (444.0 MiB) in your Files app before tapping
it — but treat that as a sanity check only, not proof of integrity.

## Install

1. Download and verify the APK as above.
2. On Android, allow installs from the app you used to open the file
   (usually the browser or Files): *Settings → Apps → Special app
   access → Install unknown apps → allow*.
3. Tap `xiaodou_16.4.0_com.larus.doubaom.apk` and follow the installer.
4. Open 小豆. It is in **invite-only public beta**, so you will be asked
   for an invitation code. This repository cannot provide one — codes
   come only through the official channels. Do not pay third parties
   for codes.
5. If you already have 小豆 installed from a Chinese store, this build
   has the same package and signer, so it installs as a normal update
   over it. If Android reports a signature conflict, you have a
   different-signed build installed — do not force it; check which app
   you actually have before uninstalling anything.

## Provenance / source chain

Where the v16.4.0 file in Releases came from, as traced at publish time
(2026-12-25/26):

1. [imxiaodou.com](https://imxiaodou.com) — the official site — offers no
   direct APK. Its Android buttons point to app stores / the official
   landing page.
2. The landing page is `doubaom.zlinkurl.cn/Y6f4x`. It names the
   developer as 北京春田知韵科技有限公司 (Beijing Chuntian Zhiyun
   Technology, the Doubao/ByteDance company behind 小豆), shows
   京ICP备2023020373号-53A, and links its permissions/privacy pages under
   `doubao.com/xiaodou/`.
3. Its 立即下载 ("Download now") button resolves to a direct file on
   ByteDance's APK CDN:
   `https://lf9-apk.ugapk.cn/package/apk/m1/23863_16040040/m1_79861756a_v23863_16040040_72a8_1798184607.apk?v=1798184610`
   (`ugapk.cn` is registered with a `@bytedance.com` contact since
   2021-07-27).
4. That file is version 16.4.0 (`16040040` in the URL), 465,583,182
   bytes, package `com.larus.doubaom` — matching the Xiaomi App Store
   listing for 小豆 v16.4.0 (444.01M, updated 2026-12-25, same developer).
   Manifest inspection: `versionName 16.4.0`, `versionCode 16040040`,
   `minSdk 21`, `targetSdk 35`, app name 小豆, signed with v1+v2+v3,
   signer certificate as listed in [Quick facts](#quick-facts).
5. The same bytes were then published, unmodified, as the Release asset
   above. GitHub's API digest for the asset
   (`sha256:ef0d2aae…771e1`, state `uploaded`) matches the local file's
   SHA-256, and an unauthenticated range request against the public
   download URL returns HTTP 206 with `PK` zip magic — i.e. the public
   link serves exactly this file to anyone, no login required.

So the pipeline answer to "can it be a mature pipeline with a verified
APK?" is: yes — **discover from the official landing page → fetch from
the official CDN → identify (package/version/size) → cross-check a
store listing → hash + signer fingerprint → publish to Releases →
re-verify the public URL and the API digest → only then share the
link.** The steps below make that repeatable for the next version.

## Maintainer pipeline: publishing a new version

For maintainers. Users who only want to download and install can stop
at [Install](#install).

### Rules (learned the hard way)

- Never announce a download URL before it has been verified
  **unauthenticated** (plain `curl` with no GitHub login): API digest,
  asset state/size, and a range request must all pass first.
- Never silently replace an asset inside an existing release. A new app
  version gets a **new release tag** (e.g. `v16.5.0`). A corrected asset
  in an old release must be called out in the README changelog.
- Never guess the CDN URL pattern. Always read the current direct URL
  from the official landing page's download button — the host/path
  changes between versions.
- The expected SHA-256, size, and signer fingerprint are a set: update
  `README.md`, `checksums.txt`, and the constants at the top of
  `scripts/verify-apk.sh` / `scripts/verify-apk.ps1` in the **same
  commit**, before publishing the release. CI compares the three
  against each other and against the uploaded asset.

### Step 1 — discover the new version

1. Check the official landing page (`doubaom.zlinkurl.cn/Y6f4x`, reached
   from [imxiaodou.com](https://imxiaodou.com)) for a new version, and
   cross-check one Chinese store listing for the same package
   (`com.larus.doubaom`): same developer, version name/code, and file
   size. Record the store + date you checked.
2. Resolve the landing page's 立即下载 button to its direct APK URL.
   Record the exact URL and the date/time (UTC) you fetched it.

### Step 2 — fetch and identify

```bash
mkdir -p work && cd work
curl -L -o xiaodou_<NEWVERSION>_com.larus.doubaom.apk '<DIRECT_CDN_URL_FROM_STEP_1>'

# identity + size + hash (record all three)
stat -c '%n %s' xiaodou_<NEWVERSION>_com.larus.doubaom.apk   # Linux; macOS: stat -f '%N %z'
sha256sum xiaodou_<NEWVERSION>_com.larus.doubaom.apk          # macOS: shasum -a 256

# package / version (needs Android SDK build-tools or aapt2)
aapt2 dump badging xiaodou_<NEWVERSION>_com.larus.doubaom.apk | head -3

# signer (needs Android SDK build-tools)
apksigner verify --print-certs xiaodou_<NEWVERSION>_com.larus.doubaom.apk
```

Confirm before proceeding:

- package is still `com.larus.doubaom` and the version matches the
  store listing from Step 1;
- size matches the store listing (allowing MiB/MB rounding);
- if the signer fingerprint changed, stop and investigate — a signer
  change on an "update" from the same landing page is a red flag, and
  the new fingerprint must be documented in the README/release notes
  with the evidence for it.

An APK-level malware scan (e.g. VirusTotal upload of the file, or its
hash) is a useful extra signal at this point; record the result in the
release notes if you run one, with the date. A scan result is evidence,
not a guarantee.

### Step 3 — update this repo and publish the release

1. In one commit on the default branch, update:
   - this README: download URLs, Quick facts table, provenance chain,
     changelog entry;
   - `checksums.txt`: the new `<sha256>  <asset filename>` line;
   - `scripts/verify-apk.sh` and `scripts/verify-apk.ps1`: expected
     filename, size, SHA-256, and (if it changed) signer fingerprint.
2. Create a new GitHub Release with tag `v<NEWVERSION>` and upload the
   APK **exactly as fetched** — no renaming of its contents, no
   re-zipping. Asset name pattern:
   `xiaodou_<NEWVERSION>_com.larus.doubaom.apk`.
   Release notes must include: package, version name/code, size,
   SHA-256, source (landing page + direct CDN URL + fetch date),
   store cross-check, signer fingerprint, and the invite-only note.
3. Push the commit from Step 3.1 (the release tag should point at a
   commit that already contains the new values).

### Step 4 — verify the public pipeline end-to-end

Only after Step 3, and **without any GitHub authentication**:

```bash
TAG=v<NEWVERSION>
ASSET=xiaodou_<NEWVERSION>_com.larus.doubaom.apk

# a) GitHub API digest + size + state for the asset
curl -s https://api.github.com/repos/sreapnspsgaonspns/xiaodou-apk/releases/tags/$TAG \
  | python3 -c "import sys,json; a=json.load(sys.stdin)['assets'][0]; print(a['name'], a['size'], a['state'], a['digest'])"
# expected: <ASSET> <size> uploaded sha256:<recorded_sha256>

# b) public download actually serves the file (range request, PK magic)
curl -sL -r 0-1023 -o /tmp/head.bin -w 'http=%{http_code}\n' \
  https://github.com/sreapnspsgaonspns/xiaodou-apk/releases/download/$TAG/$ASSET
python3 -c "d=open('/tmp/head.bin','rb').read(); print(len(d), d[:2])"   # 1024 b'PK'
```

Then trigger the verification workflow (next section) and wait for it
to go green. **Only now** share the download URL.

### Step 5 — announce

Share the direct download URL and the release page. Mention the
version, size, and SHA-256, and repeat that an invitation code is still
required to use the app. If a later check ever shows a problem with a
published asset, mark that release as deprecated in the README and in
its release notes the same day — do not quietly swap files.

## Automation

[`.github/workflows/verify-release.yml`](.github/workflows/verify-release.yml)
runs automatically when a release is published, and can also be run
manually (*Actions → Verify release APK → Run workflow*, with the tag).
It:

1. reads the release asset's name, size, state, and SHA-256 digest from
   the GitHub API and compares the digest with `checksums.txt`;
2. makes an unauthenticated range request against the public download
   URL (expects HTTP 206 and `PK` zip magic);
3. downloads the full asset and runs `scripts/verify-apk.sh` against
   it (size + SHA-256 + APK structure, plus package/version and signer
   checks when those tools are present on the runner);
4. writes a summary table to the workflow run page.

A red run means: do not share that release link until the mismatch is
understood and fixed. Note the script constants track the latest
published version; to re-verify an older release, check out the commit
that published it, or pass that release's recorded SHA-256/size via the
`EXPECTED_SHA256` / `EXPECTED_SIZE` environment variables.

## Repository layout

```
.
├── README.md                          # this file: download, verify, install, pipeline
├── checksums.txt                      # SHA-256 of the current release asset (sha256sum format)
├── scripts/
│   ├── verify-apk.sh                  # Linux/macOS verification (size, SHA-256, structure, optional aapt2/apksigner)
│   └── verify-apk.ps1                 # Windows PowerShell equivalent
└── .github/workflows/
    └── verify-release.yml             # CI: API digest vs checksums.txt, public range check, full-download verify
```

The APK itself is **not** committed to git. It lives only as a Release
asset, which is the right place for a ~444 MiB binary: stable versioned
URLs, no repository bloat, and a GitHub-computed digest in the API.
(Currently the file is far below GitHub's 2 GiB per-release-asset
limit; if a future 小豆 build ever approached that, the pipeline in
this README would need a different hosting decision — flag it in the
release notes rather than improvising.)

## Troubleshooting

| Symptom | Likely cause | What to do |
|---|---|---|
| Download stalls or the file is much smaller than 465,583,182 bytes | Truncated download | Delete it and download again; check the size before verifying |
| `FAIL` on size or SHA-256 | Corrupted/wrong file | **Do not install.** Re-download from the direct link above and re-verify |
| Script passes on a computer but you cannot check on the phone | Normal — Android has no built-in file hasher | Verify on the computer, then transfer the APK to the phone |
| Android blocks the install ("not allowed to install this app") | Unknown-apps permission off for your browser/Files app | Allow it for that app only (see [Install](#install) step 2), install, then you can turn it back off |
| "App not installed as package conflicts with an existing package" | A differently-signed build of `com.larus.doubaom` is already installed | Do not uninstall blindly — check which build you have first (the signer fingerprint in Quick facts is the reference) |
| App opens but asks for an invitation code | Expected: invite-only public beta | Get a code through official 小豆 channels only. This repo does not issue codes |
| Play Protect / browser warning about sideloading | Generic warning for APKs installed outside a store | It appears for any direct APK. Your protection is the checksum + signer check above; if either fails, stop |
| Release page loads but the asset 404s | Release still uploading, or wrong tag in the URL | Wait a few minutes after a new release; otherwise use the exact link in this README |
| `aapt2` / `apksigner` checks are skipped by the script | Android SDK build-tools not installed | Optional checks only. The SHA-256 check is the gate; install build-tools if you want the package/signer lines too |

## FAQ

**Is this the official app?**
The APK bytes are the official distribution build (see
[Provenance](#provenance--source-chain)). This repository is an
unofficial mirror run by a user, not by ByteDance/Doubao — there is no
affiliation. For support, updates, and invitation codes, use the
official app and site.

**Why not just download from imxiaodou.com or a Chinese store?**
Because the official site has no direct APK link — it delegates to
Chinese stores and a landing page whose buttons resolve to a CDN file.
Outside China those stores are frequently unavailable. This repo
exists to give everyone the same file through one stable URL, with a
checksum to prove it's the same file.

**Has the APK been modified in any way?**
No. It is uploaded exactly as fetched from the official CDN. The
SHA-256 in `checksums.txt`, in this README, and in GitHub's API digest
all describe the same bytes — that agreement is the proof. No patching,
no signing with a developer key repack, no ads injected.

**Does downloading/installing from here give me an invitation code or an account?**
No. 小豆 is invite-only public beta. You still need an invitation code
from official channels to activate it, and this repository will never
ask you for one (or for any account credentials).

**Is it safe?**
No mirror can guarantee safety, and you should not take anyone's word
for it — that's what the verification steps are for. We verified, at
publish time: official-CDN origin traced from the official landing
page, package/version/size cross-checked against a store listing, APK
signer present (v1+v2+v3) with the fingerprint above, and byte-identical
hash/published-copy agreement. Do the checksum check yourself, keep
your system updated, and if anything mismatches, don't install.

**How do I update to a newer version when one comes out?**
Watch this repo's Releases. Each new version gets a new release tag and
a new direct URL; update this README's links, `checksums.txt`, and the
scripts at the same time (see the pipeline above). Install the new APK
over the old one — same package and signer means it updates in place.

**Can you add an older version / a different app?**
Open an issue describing the version and its official source. Older
versions are only mirrored if the official build for that exact version
can be fetched and verified the same way — never from random APK sites.

## Changelog

- **2026-12-25 — v16.4.0** (the current release): first public mirror.
  Fetched the official ByteDance/Zlink distribution build for
  `com.larus.doubaom` 16.4.0 (16040040), cross-checked against the
  Xiaomi App Store listing (444.01M, updated 2026-12-25), published to
  GitHub Releases, and verified the public URL unauthenticated
  (API digest `sha256:ef0d2aae…771e1`, 465,583,182 bytes, HTTP 206
  range check). Repository then expanded from a stub README into this
  full document with verification scripts, `checksums.txt`, and the
  `verify-release` CI pipeline.

## Disclaimer

Unofficial user-run mirror for convenient access to the official
public build. 小豆, Doubao, and related marks belong to their
respective owner (ByteDance / 北京春田知韵科技有限公司); this repo is
not affiliated with or endorsed by them. The APK is redistributed
unmodified; all rights in the app remain with its owner. Use at your
own risk, verify the checksum before installing, and if you are the
rights holder and want this mirror taken down, open an issue — it will
be removed promptly. This repository does not provide invitation
codes, accounts, or support for the app itself.

## 中文摘要

小豆官方网站 imxiaodou.com 没有 APK 直链，安卓下载按钮只能跳转到
中国应用商店或官方 Zlink 落地页（doubaom.zlinkurl.cn/Y6f4x），其
「立即下载」最终指向字节跳动的 APK CDN。本仓库把官方分发构建
（v16.4.0，com.larus.doubaom，465,583,182 字节，SHA-256
`ef0d2aae524fed050bd6426ceb3e4e0cbe70ac49c9302106492c84472a2771e1`）
原样镜像到 GitHub Releases，任何人无需登录、无需中国商店账号即可
公开下载，并可按上文方法校验哈希后再安装。文件未经任何修改；
小豆仍为邀请制公测，安装后仍需邀请码，本仓库不提供邀请码。
