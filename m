Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BB5606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zv32iDCk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UHfVfDBU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9188E80F5E;
	Sun,  6 Dec 2026 17:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L5vJUQCn3nUs; Sun,  6 Dec 2026 17:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB6308105B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577025;
	b=BLR2p1E3Ehc6XPuLF7l9Je9NMsQ0gcZujckij8Bjm/EPN41mh2K5RJ6z8qR3y2SD6JQi
	 sQhtycq8ivQxSIxxwWZkUMKrcz4SYZMF76ZsFv5/8yJI+hUtjCiHNBVvgW9JnXFo/E1yW
	 k417yKtV82ESEo6DS+woyADZR5VUi34DAhcz2Dj8KATeX3iU0gd4/8Pni94H/icma/aGz
	 xJdqPoWAsRC5LYuSMJxxsA5vI6d2YPY9pn7ojkJLbKXSR9iW7rfiPEBpMNSUeuWqxy4dP
	 9rNiQy5MecqPo0GVjcKQet0CleqewyeTzivk5cz5qnDbyTa5cCsYNsQH37cG08YyAvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1OxzX3SvB/z7ZTfX5sMoIFqJ9hyXRYCaT+lbh9tClk8=;
	b=pojBzk+ipiQVSzHsseX0ZHYZ7K6gjU5VbVlZ+jvDVmqwoChTJqOEKjMwBzINA0H3+X3P
	 UwGE02sNJB+c6unbG7DLb2J5I3NQnB6F4pmOgdmG2nq0stUdBNG2h8LkdIaxU+BY7DQ94
	 vL4TLYuIdY921xNvQu2v9a6eF56GSW/9zCj7MXf0YNvo4nQd2gtrJIlbQ0sGk5iCJgrun
	 hxbzQUe/LX9Y9PBbzB6Iscxi95LVxG154i/74fa/hzKYVgPuNxq+XFENTt7+L7QjUyip1
	 3EGlII3lYT/6402k3NZVcImUd6dAqNPIpK1JSG0ARzT7QzO3BfU2k59HMHeS0ZxYXdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577025;
	bh=1OxzX3SvB/z7ZTfX5sMoIFqJ9hyXRYCaT+lbh9tClk8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Zv32iDCkDm2GWCy+nBxetgzNM9sw0hA7kJxtZwpK666Qgp7gUQQk7H3NLJeBqTolT
	 qZnT2BxoEn9eTnESOQEFCSARP+dJ86BkUcw1X9Mb+cO4CFQckFxUNgbPlvXoppPyar
	 e8GTuVm7BqHbm6M/REYcgB9Ht9prdnYBNlSoRMKkIDbP0hrmxhFTBM7F0D/FrzHk3U
	 QiWsXJuAOvsOMv+D86SZhHhCtrjw0zNZ+CLK4Ay0S/BiZlMwzJy56lmZ7cWiMJi3K7
	 sNKrbi9uvFWpfs7JCLqoSpmwfCgN7Bn6vzV81U0Ei5x3ve7jmYcPQ6JhpUvI1LqkDg
	 707y/T/AcV6HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB6308105B;
	Sun,  6 Dec 2026 17:10:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CF2F7AA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5F09C4005F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YXEQM7olAD94 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8230040024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=UHfVfDBU
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8230040024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkYxvOinmE5TaFkZxhL9V; Sun, 06 Dec 2026 18:10:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577011; bh=xnj4E2Rb42GZBIjSvTTidmlqYJTbKZM+qhc4L1eu2N4=;
 h=From:To:Subject:Date:MIME-Version;
 b=UHfVfDBUjsnEZUrHovVWtTFpnS1eggcIdH4uP6fn4DflSAHkwjx1Tt4fckjQOZOBH
 Mn7XNvnu2fP+/hwY1OZWwrqJtwZfzMNUzMz5wkprSMT7rRMESlMbNflS/WEtg0JN50
 f45SfPgqq1jv90I4EkENIJgssi2Ck+gK/pq+btjoZrYv3zQqfVtxLp/264j/sdu6KR
 bOf6y0MiI00fjfJtwrDnOTHr32X5uSMJgWKFpykfgSSa7B/wcqRqJ7pFNmolqoTkGL
 FzQd89OifKX/uHe0EfBpZYszdOtwBezC8HudSGYveFq1yGAhWSJ5eJIQLUV3IYplVj
 3a1RH12q998UQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:06 +0100
Message-ID: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHeWxFMTFMflvyUyKzI7xa8diRQNqndTBhVNGE8LEMuEWrU9s7shs3LDmRXt5TDHqmvOZEM2UkTR9Yeqv6tgZtbNbhjTi68L6GwLnShlKHM0rdxk+S7A
 1hCN0B/m0k2ppJLQrEDdvohVbN0OK2FbVUEG2XjPrJ4TWa0xwo6E3aOkVHt1WddkB3ain2Iyji+AdwFFZljawZFn0aQVkZ63WPnxwxyplsL/rkuZDUmxCJQW
 EZPJbn+jHDt0vGu8b5P/lGvn6RB9lZbvQiQeLAGhflcubyWJBo7/JLuI3EpHLCn9GJQV2zRhymtDokw/eaCgTwGoW8bsx+6LEoaRrEaMwNg=
Subject: [Buildroot] [PATCH v6 00/11] Add the .NET 11 and ASP.NET Core 11
 runtimes, pre-built and built from source
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the .NET runtime, to execute .NET applications, as a
dotnet-runtime virtual package with two providers, like for rust and go:

- dotnet-runtime-bin (patches 1-3): the pre-built runtime provided by
  Microsoft, with its runtime test. As Arnout suggested in his review
  of v3, it can be merged first.
- dotnet-runtime-src (patches 4-7): the native parts of the runtime
  (CoreCLR, the native libraries and the hosts) built from source with
  CMake, and the managed libraries from the official release, or also
  built from source on riscv64 and loongarch64.

It also adds, on top of it, the ASP.NET Core runtime (the
Microsoft.AspNetCore.App shared framework), needed to execute ASP.NET
Core applications, as an aspnetcore-runtime virtual package with two
providers too:

- aspnetcore-runtime-bin (patches 8-9): the pre-built runtime provided
  by Microsoft.
- aspnetcore-runtime-src (patches 10-11): the runtime built from source
  with the pre-built .NET SDK.

Only .NET 11 is supported. 8.0 is end of life, and 10.0 (LTS) is
supported until November 2028 like 11.0 (STS): the applications built
for 10.0 run on 11.0 with the Major roll forward policy, as the help
text tells. See the discussion with the .NET maintainers in
https://github.com/dotnet/runtime/pull/138021.

aarch64, ARMv7-A hard-float (at least VFPv3-D16) and x86_64 are
supported, with glibc and musl, for both variants. riscv64 (RV64GC) and
loongarch64 (LP64D ABI), that have no official binaries, are supported
by dotnet-runtime-src only, also with glibc and musl. ICU, OpenSSL and
Kerberos, that the runtime only loads when an application needs them,
are options of the dotnet-runtime package, enabled by default.

Building from source with GCC needed two fixes of the ARM assembly,
submitted upstream: the first one is merged in main, and both are
submitted for release/11.0 in
https://github.com/dotnet/runtime/pull/138374.

About the ASP.NET Core runtime:

- It uses the version defined in package/dotnet/dotnet.mk: the ASP.NET
  Core runtime and the .NET runtime must have the same version.
- The tarball of the pre-built runtime also contains the .NET runtime,
  so only the ASP.NET Core shared framework is installed from it, next
  to the runtime installed by dotnet-runtime.
- The runtime built from source is all managed code, so there is
  nothing to cross-compile. MSBuild needs 104 NuGet packages: they are
  all downloaded and checked against their hash by Buildroot, and are
  the only package source of the build, that works without the
  network. 10 of them are not on nuget.org, only on the public feeds of
  the .NET build infrastructure (pkgs.dev.azure.com/dnceng).
- 101 of the 132 libraries are built from source. The other 31
  (Microsoft.Extensions.* and System.*) belong to the dotnet/runtime
  repository, and are taken from the NuGet packages. The compiler and
  the SDK are pre-built too. The installed files are the same as the
  ones of the pre-built runtime.
- Only x86_64 build machines are supported for the variant built from
  source, because the ReadyToRun compiler (crossgen2) NuGet package is
  specific to the build machine.
- On riscv64 and loongarch64 (variant built from source only), the .NET
  runtime pack built by dotnet-runtime-src is used, and the shared
  framework is not precompiled, because crossgen2 doesn't support these
  architectures.

Changes v5 -> v6:

- The ASP.NET Core runtime is added (patches 8-11).
- The packages are now in a package/dotnet/ directory, like for go and
  qt6. dotnet.mk has what they share: the version of the runtime and of
  the SDK, the download site and the .NET runtime identifier (RID) of
  the target. The names of the packages and of their options are the
  same as in v5.
- The packages now have a CPE ID (microsoft:.net and
  microsoft:.net_sdk).
- dotnet-runtime-bin and dotnet-runtime-src share their download
  directory, so that the runtime tarball they both use is only
  downloaded once.
- createdump and the debugger libraries (libmscordaccore.so,
  libmscordbi.so) are only installed with BR2_ENABLE_RUNTIME_DEBUG, for
  both variants.
- The LTTng tracing provider of the runtime built from source is now
  only installed with a new "LTTng tracing support" option, disabled by
  default: with it, every application loads lttng-libust and starts its
  two listener threads at startup. lttng-libust is still needed to
  build the runtime. The tests of the runtime built from source enable
  the option.
- The runtime test of v5 only ran "dotnet --list-runtimes" and
  "dotnet --info", that are handled by the dotnet host and never start
  the runtime itself. It now also runs a small C# application, that
  uses the JIT, the GC, threads, P/Invoke, ICU and OpenSSL. The
  application is built with the pre-built .NET SDK, added as the
  host-dotnet-sdk-bin package (patch 2).
- This test found that every application crashed with the runtime
  built from source and musl: the runtime loads its LTTng tracing
  provider, and the listener threads of liblttng-ust need more stack
  than the 128 kB that musl gives to a thread by default. This is a
  bug of lttng-ust, that affects any application using it with musl,
  fixed by patch 5, a backport of the upstream fix, that is not in a
  release yet.
- With a CPU that has AVX2 and not AVX-512, the same application was
  killed by SIGILL with the x86_64 runtime built from source: with GCC,
  the AVX2 sort code of the GC is built for the "avx512f" target (a
  typo in a pragma, clang gets "avx2"). Fixed by patch 0003 of
  dotnet-runtime-src, submitted upstream in
  https://github.com/dotnet/runtime/pull/138578. The x86_64 tests now
  emulate a Haswell CPU instead of Nehalem, so that this code is run.
- dotnet-runtime-src now also supports riscv64 and loongarch64. There
  is no official runtime for them, so the managed libraries are also
  built from source there, with the build.sh script of dotnet/runtime
  and host-dotnet-sdk-bin, on top of the native binaries built with
  CMake. Like for aspnetcore-runtime-src, the NuGet packages needed by
  the build are all downloaded and checked by Buildroot, so that the
  build doesn't need the network. liburcu is enabled on loongarch64
  (patch 4), for lttng-libust, and patch 0004 of dotnet-runtime-src
  fixes the link of the loongarch64 JIT with GCC, submitted upstream
  in https://github.com/dotnet/runtime/pull/138792.
- The comment and the commit message of dotnet-runtime-src said that
  the managed libraries are architecture independent. They are not:
  they are precompiled for each architecture and C library. The right
  tarball was already used, only the text was wrong.

The runtime test of the .NET runtime runs a small C# application. The
one of the ASP.NET Core runtime builds a small web application with the
host .NET SDK, runs it on the target, and checks the replies to three
HTTP requests: plain text, routing with parameters and JSON, and the
versions and locations of the runtimes in use. Both run on the 6
combinations of architecture and C library for both variants, and on
the 4 riscv64 and loongarch64 ones for the variant built from source:
16 tests each, 32 in total.

The detailed changes are in each patch.

Giulio Benetti (11):
  package/dotnet/dotnet-runtime-bin: new package
  package/dotnet/dotnet-sdk-bin: new host package
  support/testing: add dotnet-runtime runtime test
  package/liburcu: enable on loongarch64
  package/lttng-libust: fix segmentation fault with musl
  package/dotnet/dotnet-runtime-src: new package
  support/testing: test_dotnet_runtime: add source variants
  package/dotnet/aspnetcore-runtime-bin: new package
  support/testing: add aspnetcore-runtime runtime test
  package/dotnet/aspnetcore-runtime-src: new package
  support/testing: test_aspnetcore_runtime: add source variants

 DEVELOPERS                                    |   5 +
 package/Config.in                             |   1 +
 package/Config.in.host                        |   1 +
 package/dotnet/Config.in                      |   2 +
 package/dotnet/Config.in.host                 |   1 +
 .../aspnetcore-runtime-bin.hash               |  10 +
 .../aspnetcore-runtime-bin.mk                 |  26 +
 .../aspnetcore-runtime-src.hash               | 116 ++++
 .../aspnetcore-runtime-src.mk                 | 242 ++++++++
 package/dotnet/aspnetcore-runtime/Config.in   |  50 ++
 .../aspnetcore-runtime/aspnetcore-runtime.mk  |   7 +
 .../dotnet-runtime-bin.hash                   |  10 +
 .../dotnet-runtime-bin/dotnet-runtime-bin.mk  |  29 +
 ...ix-WriteBarriers.S-build-with-GNU-as.patch |  52 ++
 ...m-Avoid-text-relocations-with-GNU-as.patch |  70 +++
 ...-Fix-the-GCC-target-of-the-AVX2-code.patch |  37 ++
 ...Don-t-inline-genJumpToThrowHlpBlk_la.patch |  44 ++
 .../dotnet-runtime-src.hash                   | 166 ++++++
 .../dotnet-runtime-src/dotnet-runtime-src.mk  | 516 ++++++++++++++++++
 package/dotnet/dotnet-runtime/Config.in       | 173 ++++++
 .../dotnet/dotnet-runtime/dotnet-runtime.mk   |  25 +
 package/dotnet/dotnet-sdk-bin/Config.in.host  |   4 +
 .../dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash |   6 +
 .../dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk   |  41 ++
 package/dotnet/dotnet.mk                      |  36 ++
 package/liburcu/Config.in                     |   4 +-
 ...a-minimum-listener-thread-stack-size.patch |  92 ++++
 .../br2-external/aspnetcore-runtime/Config.in |   1 +
 .../aspnetcore-runtime/external.desc          |   1 +
 .../aspnetcore-runtime/external.mk            |   1 +
 .../package/aspnetcore-hello/Config.in        |   6 +
 .../package/aspnetcore-hello/NuGet.config     |   6 +
 .../package/aspnetcore-hello/Program.cs       |  19 +
 .../aspnetcore-hello/aspnetcore-hello.csproj  |   8 +
 .../aspnetcore-hello/aspnetcore-hello.mk      |  25 +
 .../br2-external/dotnet-runtime/Config.in     |   1 +
 .../br2-external/dotnet-runtime/external.desc |   1 +
 .../br2-external/dotnet-runtime/external.mk   |   1 +
 .../package/dotnet-hello/Config.in            |   6 +
 .../package/dotnet-hello/NuGet.config         |   6 +
 .../package/dotnet-hello/Program.cs           |  58 ++
 .../package/dotnet-hello/dotnet-hello.csproj  |  11 +
 .../package/dotnet-hello/dotnet-hello.mk      |  25 +
 .../tests/package/test_aspnetcore_runtime.py  | 264 +++++++++
 .../tests/package/test_dotnet_runtime.py      | 417 ++++++++++++++
 45 files changed, 2621 insertions(+), 2 deletions(-)
 create mode 100644 package/dotnet/Config.in
 create mode 100644 package/dotnet/Config.in.host
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
 create mode 100644 package/dotnet/aspnetcore-runtime/Config.in
 create mode 100644 package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk
 create mode 100644 package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/dotnet-runtime-src.hash
 create mode 100644 package/dotnet/dotnet-runtime-src/dotnet-runtime-src.mk
 create mode 100644 package/dotnet/dotnet-runtime/Config.in
 create mode 100644 package/dotnet/dotnet-runtime/dotnet-runtime.mk
 create mode 100644 package/dotnet/dotnet-sdk-bin/Config.in.host
 create mode 100644 package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash
 create mode 100644 package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk
 create mode 100644 package/dotnet/dotnet.mk
 create mode 100644 package/lttng-libust/0002-Fix-ensure-a-minimum-listener-thread-stack-size.patch
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/Config.in
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/external.desc
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/external.mk
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.mk
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.desc
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.mk
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk
 create mode 100644 support/testing/tests/package/test_aspnetcore_runtime.py
 create mode 100644 support/testing/tests/package/test_dotnet_runtime.py

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
