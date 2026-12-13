Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9349606A33F
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kH6JysA4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I03aOzpi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8F8360607;
	Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p9P31SPRWKfF; Sun, 13 Dec 2026 22:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9582B60693
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199400;
	b=nufIW0oey5LxytNVmqGikBWDbFSA9q9XQEzUYYVhirHg8Cd4Zv1kmhVpVRxWIXNMym9+
	 wywbFbkc46NGF6+ia4K+Zyj3eVfqcu1oAQmUFcBT670VRj+yThMenzPz5Uq6tMnyAhV0j
	 DePErizdvv+kR+4cgt31w93JG6HR3axrxM5cio7mJSbARsMAJbFFT0XUJ5D5nOe1hbtzU
	 htk7BAW1NLoHtf33yheWXfPyF3QKgndO+lYp0M+WjMQnFi6ShxgCwpbe9/qLVltSFEzvh
	 U/cjk3h7d/0r8MBYnmqjp8lJ9HZm6XvCCyXPQyXLqY+NCNaHpGAD3XNPR41IfQlWBNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tGOopBAJIon5ShMgUazcBK2TCFjYQt6OKYJT53UmISg=;
	b=XkwPbv77f/i9EbU0jour2FAWTjl44Mn61JtojE2zKE1Zl6Ocx46TQtJzeMGeg5HeZywK
	 Irvh/KUZn+PJoIUPXMqtqn2EMx0tE8Vt+x1gBBusWHjP4/BNv/8ZTomTV/+nFw2be2iRx
	 n81O4BvlVNiSO4Br8NA8YDpRMBlS8mDymvx5u0fLAKADkMnMChWDnF8b2MuQKETMbLLv+
	 FVpR36+griw78PSrp6lRo7ZMMx/OZgkKuRxcNU2nT981i/MMjL1JBX3DMB7EP8mRHWdpq
	 6QHvicKjgXT2QW9Ni8NCWZcKheqmMIMyQfGj270//SJfkTG8SEYbFSWkaRXlduhgXUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I03aOzpi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199400;
	bh=tGOopBAJIon5ShMgUazcBK2TCFjYQt6OKYJT53UmISg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kH6JysA4uNYq9P+oQ5CC9wlINNXbWc3q5BjwDiqJb2wkWtlHT/H6mjlhkwJAd0uQ2
	 n5HpXcZF6At1uTA4DDWhpSwasgGKcfJFo21tUr2vytdgPQvWSzhth8djGkg0/fLU3P
	 tJDlJ4j4lOdY7YNYir6JGjhkKcfAMe6tnoldzT3dmFGRh1dAFXr3DeFshW7q8axVnk
	 IXh9r9dcQ5JdP2ngAUrW0yGZG5/KCFYOigdfCBH+fpCFxJOME2mNGWpR7zl6OySeXM
	 SW5v36oUyzeoFoM2n0wuNqiG2AKBy/EFD7omID662YPZTiUFnVd4UHLXKuifpyYpDO
	 pXf78ExHvC5jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9582B60693;
	Sun, 13 Dec 2026 22:03:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CEFF3364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B526760607
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ltpo1Hg1re-X for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABDFE605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=I03aOzpi
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ABDFE605DA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id creuxqTegyeI3creuxOxby; Sun, 13 Dec 2026 23:03:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199388; bh=pb4RPr5oX1tdDPreKE033DFSmuzJNyUl8kiIz/14H4Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=I03aOzpiXYKH/4qNSuSAAMh4UPzH8Y3LZFDcZV7Z5/rzSmOjWtKM1nngvtKr8dGaO
 ytgQ8vM4a+xX6EN2d3A9cCUzDbd4rYzWGqTJVRPq8MtkypVZcK3U7WL51HMEfDRCVD
 ucz/XXhMtS7r2mDk7d3AZWcY+wXaeZWClhOciOW0Gw9vsCWmwmOpU6CC1R78z6vQ/1
 IzLD2fSdqRgwDhuA1ifpWAADqXhtv3U7mXjdr6LK3MpPIgSkEdOsQOayN5QT49MfmW
 n2fu6TcPZcAk22h64hU2k51fTSsTNcrpkpiSL85OOpDyim8MkI+8GRgH8ovLTWAzhs
 2N12nvysuJ9Hg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:03 +0100
Message-ID: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBYbf9OCcEB8CYnRFoz4u4EDnlTw0mEXyjusq+XlaceIqdIjmk2QMWYoHqWsfwh/NgfIRBn5rr+lMMvrkknOLFqizILNPFsj244U94I+BqqmzA4itBNY
 xAU82mm788woX7Zo5MZ4KEn4UsM+h4tOSZyiWjcxP7E3oW43InLj7wDAqss9CFq4+zxCo/dOgfpoXy5tMRRdXo6bXj/0uqkznxWjcOzbfTH4nVBkyC/oQTjK
 Rwdj3EATPlk10pajXzW4W0RQ98YQJJu1rBHb4TuVjOERfE7Dv25yLw1Wxdwdk9VhPHpi420APb+u0mW8h7AxMjLSRD0Ulb4PPVQPV9L2zTk=
Subject: [Buildroot] [PATCH v7 00/17] Add the .NET 11 and ASP.NET Core 11
 runtimes and Avalonia, pre-built and built from source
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

New in v7, it also adds Avalonia, a cross-platform UI framework for
.NET, for the applications that draw on the Linux framebuffer or on
KMS/DRM, as an avalonia virtual package with two providers as well:

- avalonia-bin (patches 12-14): the pre-built NuGet packages from
  nuget.org, installed in the staging directory as offline package
  source for the applications built with host-dotnet-sdk-bin. Patch 12
  lets the tests based on the dotnet-runtime test add emulator options,
  for the display.
- avalonia-src (patches 15-17): the managed code of Avalonia built from
  source with an offline NuGet feed, so that it can be patched.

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

Building from source with GCC needed two fixes of the ARM assembly:
the first one is merged in main, and both are merged in release/11.0
(https://github.com/dotnet/runtime/pull/138374), so they will be in a
next 11.0 release.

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

About Avalonia:

- Skia and HarfBuzz, and their .NET bindings (SkiaSharp,
  HarfBuzzSharp), are always taken from the pre-built NuGet packages,
  for both variants. The ones for musl are built on Alpine Linux, so
  they need the C library under its Alpine name: avalonia adds a
  symlink.
- The pre-built Avalonia doesn't work on ARM with musl: it calls mmap()
  with an offset of the size of a pointer, while off_t is always 64
  bits wide on musl. avalonia-src carries the fix
  (https://github.com/AvaloniaUI/Avalonia/pull/23135, not merged yet),
  so on ARM with musl only avalonia-src is available.
- avalonia-src follows the build script of Avalonia (nukebuild): the
  resulting NuGet packages have the same content as the pre-built ones.
  The 139 NuGet packages needed by the build are all downloaded and
  checked by Buildroot, with the SHA-512 hashes published by nuget.org,
  so that the build doesn't need the network.

Changes v6 -> v7:

- Rebased on master.
- Bumped to .NET 11.0.1 (SDK 11.0.101), released on December 8th. The
  NuGet packages of the builds from source are updated to the versions
  of 11.0.1. All the patches of dotnet-runtime-src are still needed:
  the two ARM fixes are merged in release/11.0 after 11.0.1, and the
  other ones are only in main or not merged yet.
- Avalonia is added (patches 12-17).
- Patch 0005 of dotnet-runtime-src is a backport of the upstream fix of
  the riscv64 JIT (https://github.com/dotnet/runtime/pull/134584,
  merged for .NET 12, not backported to 11.0): the JIT corrupted the
  constants stored to the locals of the methods with a big stack frame.
  It was found by the Avalonia tests on riscv64.
- Patch 0006 of dotnet-runtime-src fixes the check of the dependencies
  of libSystem.Globalization.Native.so, that uses the ldd of the build
  machine: it failed for x86_64 with glibc in the reference Docker image
  (glibc 2.36), on __isoc23_sscanf. It now ignores the symbols that have
  a version, like the ones of the C library. Submitted upstream in
  https://github.com/dotnet/runtime/pull/139231.
- The compressed EFI image of the loongarch64 kernel of the tests is
  disabled, as it needs hexdump, which the reference Docker image
  doesn't have. All the 56 runtime tests of the series pass in the
  reference Docker image.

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
16 tests each.

The runtime test of Avalonia builds a small Avalonia application with
the host .NET SDK, runs it on the target with a display (virtio-gpu, or
the PL111 of the Versatile Express on ARM), and checks that it renders:
the application reports the rendering backend and the rendered size,
and the background color is read back from the display. It runs with
the pre-built Avalonia on all the combinations of architecture, C
library and .NET runtime variant but ARM with musl (14 tests), with
Avalonia built from source on ARM, aarch64, riscv64 and loongarch64 (8
tests), and with the KMS/DRM output (OpenGL ES with the software
renderer of Mesa3D) on ARM with musl and on aarch64 with glibc (2
tests): 24 tests, 56 in total for the series.

The detailed changes are in each patch.

Giulio Benetti (17):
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
  support/testing: test_dotnet_runtime: allow additional emulator
    options
  package/dotnet/avalonia-bin: new package
  support/testing: add avalonia runtime test
  package/dotnet/avalonia-src: new package
  support/testing: test_avalonia: add avalonia-src variants
  support/testing: test_avalonia: add KMS/DRM variants

 DEVELOPERS                                    |   9 +
 package/Config.in                             |   1 +
 package/Config.in.host                        |   1 +
 package/dotnet/Config.in                      |   3 +
 package/dotnet/Config.in.host                 |   1 +
 .../aspnetcore-runtime-bin.hash               |  10 +
 .../aspnetcore-runtime-bin.mk                 |  26 +
 .../aspnetcore-runtime-src.hash               | 116 ++++
 .../aspnetcore-runtime-src.mk                 | 242 ++++++++
 package/dotnet/aspnetcore-runtime/Config.in   |  50 ++
 .../aspnetcore-runtime/aspnetcore-runtime.mk  |   7 +
 package/dotnet/avalonia-bin/avalonia-bin.hash |  26 +
 package/dotnet/avalonia-bin/avalonia-bin.mk   |  52 ++
 ...ftruncate-offset-size-on-32-bit-musl.patch | 264 +++++++++
 package/dotnet/avalonia-src/avalonia-src.hash | 149 +++++
 package/dotnet/avalonia-src/avalonia-src.mk   | 302 ++++++++++
 package/dotnet/avalonia-src/numerge.json      |  38 ++
 package/dotnet/avalonia/Config.in             |  71 +++
 package/dotnet/avalonia/avalonia.mk           |  70 +++
 .../dotnet-runtime-bin.hash                   |  10 +
 .../dotnet-runtime-bin/dotnet-runtime-bin.mk  |  29 +
 ...ix-WriteBarriers.S-build-with-GNU-as.patch |  52 ++
 ...m-Avoid-text-relocations-with-GNU-as.patch |  70 +++
 ...-Fix-the-GCC-target-of-the-AVX2-code.patch |  37 ++
 ...Don-t-inline-genJumpToThrowHlpBlk_la.patch |  44 ++
 ...ack-store-and-cast-check-bugs-134584.patch |  84 +++
 ...ndefined-symbols-that-have-a-version.patch |  60 ++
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
 .../package/br2-external/avalonia/Config.in   |   1 +
 .../br2-external/avalonia/external.desc       |   1 +
 .../package/br2-external/avalonia/external.mk |   1 +
 .../avalonia/package/avalonia-hello/Config.in |   5 +
 .../package/avalonia-hello/NuGet.config       |   6 +
 .../package/avalonia-hello/Program.cs         | 151 +++++
 .../avalonia-hello/avalonia-hello.csproj      |  16 +
 .../package/avalonia-hello/avalonia-hello.mk  |  28 +
 .../br2-external/dotnet-runtime/Config.in     |   1 +
 .../br2-external/dotnet-runtime/external.desc |   1 +
 .../br2-external/dotnet-runtime/external.mk   |   1 +
 .../package/dotnet-hello/Config.in            |   6 +
 .../package/dotnet-hello/NuGet.config         |   6 +
 .../package/dotnet-hello/Program.cs           |  58 ++
 .../package/dotnet-hello/dotnet-hello.csproj  |  11 +
 .../package/dotnet-hello/dotnet-hello.mk      |  25 +
 .../tests/package/test_aspnetcore_runtime.py  | 264 +++++++++
 .../testing/tests/package/test_avalonia.py    | 470 ++++++++++++++++
 .../package/test_avalonia/linux.fragment      |   6 +
 .../tests/package/test_dotnet_runtime.py      | 428 +++++++++++++++
 .../linux-loongarch64.fragment                |   3 +
 66 files changed, 4441 insertions(+), 2 deletions(-)
 create mode 100644 package/dotnet/Config.in
 create mode 100644 package/dotnet/Config.in.host
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
 create mode 100644 package/dotnet/aspnetcore-runtime/Config.in
 create mode 100644 package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk
 create mode 100644 package/dotnet/avalonia-bin/avalonia-bin.hash
 create mode 100644 package/dotnet/avalonia-bin/avalonia-bin.mk
 create mode 100644 package/dotnet/avalonia-src/0001-Fix-mmap-ftruncate-offset-size-on-32-bit-musl.patch
 create mode 100644 package/dotnet/avalonia-src/avalonia-src.hash
 create mode 100644 package/dotnet/avalonia-src/avalonia-src.mk
 create mode 100644 package/dotnet/avalonia-src/numerge.json
 create mode 100644 package/dotnet/avalonia/Config.in
 create mode 100644 package/dotnet/avalonia/avalonia.mk
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk
 create mode 100644 package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0005-Fix-RISC-V-JIT-stack-store-and-cast-check-bugs-134584.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0006-verify-so.sh-Ignore-the-undefined-symbols-that-have-a-version.patch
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
 create mode 100644 support/testing/tests/package/br2-external/avalonia/Config.in
 create mode 100644 support/testing/tests/package/br2-external/avalonia/external.desc
 create mode 100644 support/testing/tests/package/br2-external/avalonia/external.mk
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.mk
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.desc
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.mk
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk
 create mode 100644 support/testing/tests/package/test_aspnetcore_runtime.py
 create mode 100644 support/testing/tests/package/test_avalonia.py
 create mode 100644 support/testing/tests/package/test_avalonia/linux.fragment
 create mode 100644 support/testing/tests/package/test_dotnet_runtime.py
 create mode 100644 support/testing/tests/package/test_dotnet_runtime/linux-loongarch64.fragment

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
