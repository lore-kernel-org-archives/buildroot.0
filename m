Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA21E606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QHOJPkZo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dSHtBxoj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B89F280EC7;
	Sun, 13 Dec 2026 22:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BYz9lRWh3V8m; Sun, 13 Dec 2026 22:03:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D09CD80F3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199429;
	b=eRbPu6CCCEv+I7+70QA18uhZ5IqwmGvjz90F7RIYZ+4HvGp6FZq2Z7hvfKvl5PEjjs3Q
	 hgxnTgc3sRliA1p0b4rhcDfW980NuKVAx/Q78+N86M2HnGMZFga6qRvbXa+k4hVz0b0ea
	 zBMtFYKlRMzR9/cMjsVmtf3sD1AGg1VzR8bMYUXEE5NLSoUP8aWF8v+OSKI5AkGGJLES0
	 Vkes6YvoeqLDgp52vstsfbpdN5MQ1iXcibxpECqTLC0WhqYhI+hY4zIC7V7y7yzpjudZy
	 SYUMGmwrOi9v+NuigGZ8Bh/m08OZ1rpGhfnOxCGKhPdfwOBa/qfb6Kiezz/7YkZeQzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eGuRdlSspnPMyIMMtKtXNe44Tygvo1RtLDDbkiUAE9k=;
	b=UBlWuIatULJu6WYUUDApFBB+yPc5WVQ4fxECy2/dv/iLiqczhMRGsKaK+AvMFLxaVh6l
	 IgCe9veP9mIqSaNdCwczmbVC3RU276cpGcgRwxKfz+5Knq5zFzTRlfhGsRwwJN2xT6pwR
	 3k1uHj1R7JIRBPhFjl4Wwu51uc2tqcEVPjvgWwaer67+511mPwgD8aGao5ZFiZpsiahOT
	 cwM9MEBsKFzg0AZnlJEHJxQXjv2QbG8yxB1qHmNKtJL+Q/R4Bb40XjJLeUO1iVa1ZYONt
	 I2KJ791/73xQtc9LnOVECuMTng6QdvgCEEpvs3nXR72i5EIMvfgthkeV8euxFlmU7kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199428;
	bh=eGuRdlSspnPMyIMMtKtXNe44Tygvo1RtLDDbkiUAE9k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QHOJPkZo8FukacagRdcQc+m2Ce5KHPFoJTCcgAQ9lModRw4DOP7MOFgN7nH9x1DAC
	 LSU6LYdGWIbYfDWjn0cmViZL98GqA6GoujSR0/U9W8qNUcUjJQq8jg+peU5uPziiKi
	 NORBgBsCotR48yg3b1SAfGoLfm8oXHlf6l7b76MbfYti55waAK0Lg7246NqCiozubE
	 f/aCKvusSdH+s6PbLu0Cinj2h0D1pViLHzk7gyJG0iWPWDM+f2kI23ej1YRBYkiY+b
	 NwQ1JGEJmSFuD7tPUnhffd1G3QAW3t7aH2H+hlJuDo3Bm7diZidaTxBWO9PUmFWk9H
	 cU6W5RmY9tw0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D09CD80F3D;
	Sun, 13 Dec 2026 22:03:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B8C7E364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9DBB540087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XVLtaZR_LTWk for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B968A400B3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dSHtBxoj
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B968A400B3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfNxqTtSyeI3crfNxOxf4; Sun, 13 Dec 2026 23:03:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199417; bh=mzKzaW4I+2iu25T2+aF8WkDpuGHz0AT7951+wTU3EG8=;
 h=From:To:Subject:Date:MIME-Version;
 b=dSHtBxoj2+WvUCvVH3sV/+368Tdz+Pd0mvSCmcg5qQKmkkPMB/deq/hqrvzWQtUJR
 4q+ycJP2miE2Recex+5Z6nmP8Z/SK07O1zT7CFL7jrYZflDzqZXdPnLSaGcn2Tzb1u
 Yxb8XbHjawfrMd6QkF3+oRpQN3JXE7a3bGGo0vL3L01IEfXDcrQV6vS8NsXgtmkWRb
 h2TuDXODsb8nQzf2YzvjBd9cdQnBh7euSksgbopmKcz1l0P/g7Ms1ftPU32DZ38b4l
 mMyCEIu4MtijWcex6zeeC/FJMuAUQ34NltEV5DCWf9CoLINja0++rje0jr0KVaAo6X
 rRPDWmSAoJhxw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jim Reinhart <jimr@tekvox.com>, James Autry <jautry@tekvox.com>,
 Matthew Maron <matthewm@tekvox.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:34 +0100
Message-ID: <d171e59618e146c1c190f3ed5c9ea4e0c02333ba.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPgkJgNW7TN5+W4oPE6iPA5WY/IO/crmHihKbtolSVKoerbdJ7ixYP6/RILwp3mABBKttcsNgruriuHgll9nYYIWexlIugD6kzQDcWrCECl25EegrGw/
 fUHgN05j3faS7wZMFHij1moJHwjls1ltMIE/G6MWZ4yYGaImUubhCYkn0tEA10fRwBwvnM16BYMnwuROeMdtMdqBSJrGi1/tmYq1R1dFE2pApOajhUVohRCF
 296tloSXpjykYT3cRcKniQpgC1OP80wJihKkL2+gSXX9/QO9FBrJ9SMYEVCRpccdrZBSqxAjWwoEaVLLaBuroz1Z2qo+udyP8ZdsAXVXMuTgPowk2hraA0ge
 DKQ2as1B3z/aD8fiVEKRo5qBMDt4suHP+Nm7IGgVK/W0QFTC5j7lTQKMtlh9Lj27OiBgmBReSmhg7TqGvWQaMdFgymrsGRAUF4y4J8OyeTANxnEjPQp+63AJ
 mkGpOoOj24N8DN/2
Subject: [Buildroot] [PATCH v7 06/17] package/dotnet/dotnet-runtime-src: new
 package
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a dotnet-runtime provider that builds the .NET runtime from source,
for the same 11.0.x version and architectures as dotnet-runtime-bin, and
also for riscv64 and loongarch64, that have no official binaries.
Since there are now two providers, a variant choice between the
pre-built runtime and the one built from source is added to the
dotnet-runtime package.

The native parts of the runtime are built with CMake, without the
build.sh and MSBuild scripts of dotnet/runtime, that download a .NET
SDK and NuGet packages:
- src/coreclr: CoreCLR, the JIT, the GC, createdump and the debugging
  libraries
- src/native/libs: the System.*.Native libraries
- src/native/corehost: the dotnet host, hostfxr and hostpolicy

These are three separate CMake projects in the same source tree, so they
are configured and built with the Buildroot toolchain file from a
generic-package, each in its own build directory:
- the binutils are looked up from the compiler target tuple, that the
  Buildroot toolchain file doesn't set, so they are passed with the
  CLR_<TOOL> environment variables
- eng/native/tryrun.cmake provides the results of the checks that can't
  be run when cross-compiling
- the version files, normally generated with MSBuild, are generated
  like build.sh does when MSBuild is not available, but with the real
  version, that the hosts report and use
- CLR_ARM_FPU_TYPE and CLR_ARM_FPU_CAPABILITY are set from the FPU
  selected in Buildroot
- -Wno-template-body is needed with gcc >= 14, that otherwise rejects
  some unused template code

The managed libraries are C# code, that can only be built with MSBuild
and a .NET SDK. So they are taken from the official runtime tarball of
the same version, architecture and C library (they are precompiled for
them), built from the same sources and downloaded with
_EXTRA_DOWNLOADS. Each native binary
of the tarball is replaced by the one built from source, and the
installation fails if one of them was not built, so that the same set
of files as the official runtime is installed.

The System.*.Native libraries are linked against OpenSSL, the tracing
provider against lttng-libust, and ICU and libkrb5 are needed to build
them, and are loaded at runtime. So the
ICU, OpenSSL and Kerberos options of the dotnet-runtime package are
selected, and host gcc >= 7 is needed, like for icu.

The LTTng tracing provider (libcoreclrtraceptprovider.so) is only
installed with the new "LTTng tracing support" option of the
dotnet-runtime package, disabled by default: when it is installed,
every application loads lttng-libust at startup, which starts two
threads waiting for a LTTng session daemon. lttng-libust is needed to
build the runtime even without this option: the LTTng support can't be
disabled in the native code only, because the managed libraries, that
are not built here, use it. The option is not available with the
pre-built runtime, whose glibc provider is linked against
liblttng-ust.so.0, older than the lttng-libust of Buildroot.

The download directory is shared with dotnet-runtime-bin, that uses the
same tarball, so that it is only downloaded once.

On riscv64 (RV64GC) and loongarch64 (LP64D ABI) there is no official
runtime tarball, so the managed libraries are also built from source,
with the build.sh script of dotnet/runtime and host-dotnet-sdk-bin, on
top of the native binaries built with CMake (the build scripts find them
in the artifacts directory where they install them):
- System.Private.CoreLib and the libraries of the shared framework
  (clr.corelib+libs.sfx subsets)
- the runtime pack (Microsoft.NETCore.App.Runtime.<RID>.nupkg), that
  puts them together with the native binaries and generates the
  metadata files of the shared framework. Its content is installed in
  the same layout as the official tarballs, and the pack itself in the
  staging directory, for aspnetcore-runtime-src.
The NuGet packages needed by the build are all downloaded, and checked,
by Buildroot, and are the only package source of the build, so that it
doesn't need the network, like for aspnetcore-runtime-src. The release
version and the build ID of the official binaries are used, so that the
assemblies have the same versions. The managed libraries are not
precompiled (ReadyToRun), which needs a JIT built for the host. These
architectures are only available when host-dotnet-sdk-bin is (x86_64
and aarch64 hosts).

Patch 0001 fixes building the ARM assembly with GNU as. Patch 0002
computes the addresses of the variables used by the ARM assembly
relative to the PC, like with clang, so that libcoreclr.so has no text
relocations, that the musl toolchains don't allow.
Patch 0003 fixes the AVX2 code of the GC, that is built with AVX-512
instructions with GCC: the runtime was killed by SIGILL on the x86_64
CPUs that have AVX2 and not AVX-512. Patch 0004 fixes the link of the
loongarch64 JIT with GCC. Patch 0005, backported from upstream, fixes the
riscv64 JIT, that corrupted the constants stored to the locals of
the methods with a big stack frame. Patch 0006 fixes the check of the
dependencies of libSystem.Globalization.Native.so: it uses the ldd of
the build machine, so it failed on the symbols of the C library when
the one of the target is newer than the one of the build machine. It
now ignores the symbols that have a version, like the ones of the C
library.

CMake >= 3.26 is needed, and two more CMake options:
- FEATURE_DYNAMIC_CODE_COMPILED, that the MSBuild scripts set by
  default, and without which tiered compilation, ReJIT and PGO are
  disabled (and the ARM thunk templates don't build)
- the WHOLE_ARCHIVE link feature, used for the static apphost, which
  CMake only defines when it identifies the linker from the "gcc -v"
  output, which fails with toolchains that only show collect2 there

Cc: Jim Reinhart <jimr@tekvox.com>
Cc: James Autry <jautry@tekvox.com>
Cc: Matthew Maron <matthewm@tekvox.com>
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
Changes v6 -> v7:
- add patch 0005, a backport of the upstream fix of the riscv64 JIT
  stack stores (https://github.com/dotnet/runtime/pull/134584, merged
  for .NET 12, not backported to 11.0), needed by Avalonia on riscv64
- bump to 11.0.1, with the build ID of its official binaries, and the
  NuGet packages of the build of the managed libraries (riscv64,
  loongarch64) to the ones that 11.0.1 restores: the 11.0.0 packages
  that its API compatibility is checked against, instead of the 10.0.0
  ones, and the 10.0.16 reference packs that the 11.0.101 SDK targets.
  THIRD-PARTY-NOTICES.TXT has a new notice for ICU.
- add patch 0006, submitted upstream: the check of the dependencies of
  libSystem.Globalization.Native.so failed for x86_64 glibc in the
  Buildroot Docker image (glibc 2.36): "Undefined symbol(s) found:
  __isoc23_sscanf". The check now ignores the symbols that have a
  version, like the ones of the C library.
- always set the SDK version of global.json: 11.0.1 asks for a
  released SDK (11.0.100), not a release candidate anymore
- patches 0002 and 0003 are merged upstream: update their Upstream:
  tags (0001 and 0002 are in release/11.0 for the next 11.0 release,
  all the patches are still needed with 11.0.1)

Changes v5 -> v6:
- add riscv64 and loongarch64, where the managed libraries are also
  built from source, with the host .NET SDK and NuGet packages
  downloaded by Buildroot, and patch 0004, that fixes the link of the
  loongarch64 JIT with GCC
- move to the package/dotnet/ directory, and use the version, the
  download site and the RID of dotnet.mk
- add the CPE ID
- share the download directory with dotnet-runtime-bin, so that the
  runtime tarball is only downloaded once
- only install createdump, libmscordaccore.so and libmscordbi.so with
  BR2_ENABLE_RUNTIME_DEBUG, like dotnet-runtime-bin
- add a "LTTng tracing support" option, disabled by default, to install
  libcoreclrtraceptprovider.so: with it, every application loads
  lttng-libust and starts its two listener threads at startup.
  lttng-libust is still needed to build the runtime.
- fix the comment and the commit message about the managed libraries:
  they are not architecture independent, they are precompiled for each
  architecture and C library (the right tarball was already used)
- the segmentation fault of the runtime with musl, in liblttng-ust, is
  fixed by the previous patch
- add patch 0003, that fixes a SIGILL on the x86_64 CPUs with AVX2 and
  without AVX-512, submitted upstream:
  https://github.com/dotnet/runtime/pull/138578

Changes since the dotnet6-runtime RFC (addressing Arnout's review):
- rename dotnet6-runtime to dotnet-runtime-src, as a provider of the
  dotnet-runtime virtual package, next to dotnet-runtime-bin, and add
  the variant choice to dotnet-runtime
- build the native parts with CMake instead of build.sh, take the
  managed libraries from the official runtime tarball: no .NET SDK or
  NuGet packages are downloaded anymore, so an x86_64 host is not
  needed, and x86_64 targets are also supported
- support 11.0.0, like dotnet-runtime-bin, drop 6.0
- drop patches 0001 and 0002, upstream since 9.0, and patches 0003
  (-skipcrossarchnative) and 0004 (--verbosity), only needed with
  build.sh, add a GNU as fix, merged upstream in main:
  https://github.com/dotnet/runtime/pull/138021
  and a fix for the text relocations of the ARM assembly with GNU as,
  both submitted for release/11.0:
  https://github.com/dotnet/runtime/pull/138374
- drop the redundant threads dependency (glibc and musl always have
  threads), the dependencies are now in the dotnet-runtime package
- no static linking is done, so !BR2_STATIC_LIBS is enough
- drop the select of host-cmake, use $(BR2_CMAKE_HOST_DEPENDENCY) and
  BR2_HOST_CMAKE_AT_LEAST_3_26
- force libopenssl, since the build with libressl has not been tested
- select the ICU, OpenSSL and Kerberos options of dotnet-runtime
  instead of icu, libkrb5 and openssl, and depend on host gcc >= 7
- one dependency per line
- use BR2_ENABLE_RUNTIME_DEBUG, through the Buildroot toolchain file
- also handle NEON and ARMv8 FPUs, and require ARMv7-A and the
  hard-float ABI on ARM
- drop libcurl, not used since .NET 5
- drop /etc/dotnet/install_location and the profile.d script, add a
  /usr/bin/dotnet symlink
- add THIRD-PARTY-NOTICES.TXT to the license files
---
 ...ix-WriteBarriers.S-build-with-GNU-as.patch |  52 ++
 ...m-Avoid-text-relocations-with-GNU-as.patch |  70 +++
 ...-Fix-the-GCC-target-of-the-AVX2-code.patch |  37 ++
 ...Don-t-inline-genJumpToThrowHlpBlk_la.patch |  44 ++
 ...ack-store-and-cast-check-bugs-134584.patch |  84 +++
 ...ndefined-symbols-that-have-a-version.patch |  60 ++
 .../dotnet-runtime-src.hash                   | 166 ++++++
 .../dotnet-runtime-src/dotnet-runtime-src.mk  | 516 ++++++++++++++++++
 package/dotnet/dotnet-runtime/Config.in       |  85 ++-
 .../dotnet/dotnet-runtime/dotnet-runtime.mk   |   7 +-
 package/dotnet/dotnet.mk                      |   4 +
 11 files changed, 1117 insertions(+), 8 deletions(-)
 create mode 100644 package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0005-Fix-RISC-V-JIT-stack-store-and-cast-check-bugs-134584.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/0006-verify-so.sh-Ignore-the-undefined-symbols-that-have-a-version.patch
 create mode 100644 package/dotnet/dotnet-runtime-src/dotnet-runtime-src.hash
 create mode 100644 package/dotnet/dotnet-runtime-src/dotnet-runtime-src.mk

diff --git a/package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch b/package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch
new file mode 100644
index 0000000000..811655dbbc
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0001-CoreCLR-runtime-arm-Fix-WriteBarriers.S-build-with-GNU-as.patch
@@ -0,0 +1,52 @@
+From 6e8557db27c0d1af8f2547a16f7cda68c75046c7 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 26 Nov 2026 16:57:47 +0100
+Subject: [PATCH] CoreCLR: runtime: arm: Fix WriteBarriers.S build with GNU
+ as (#138021)
+
+GNU as doesn't concatenate a quoted string with a following macro
+argument, so it sees "RhpAssignRefAvLocation"\EXPORT_REG_NAME as two
+arguments to GLOBAL_LABEL and fails with:
+
+src/coreclr/runtime/arm/WriteBarriers.S:123: Error: too many positional
+arguments
+
+The label names don't need to be quoted, and the LEAF_ENTRY names in the
+same macros are already unquoted: drop the quotes. clang generates the
+same RhpAssignRefAvLocation<reg> and RhpCheckedAssignRefAvLocation<reg>
+symbols with both forms.
+
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
+(cherry picked from commit f3075b382cd458205fe6066539084c9b1f17f190)
+Upstream: https://github.com/dotnet/runtime/commit/f3075b382cd458205fe6066539084c9b1f17f190
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/coreclr/runtime/arm/WriteBarriers.S | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/coreclr/runtime/arm/WriteBarriers.S b/src/coreclr/runtime/arm/WriteBarriers.S
+index ee906187b99..b202a3296dc 100644
+--- a/src/coreclr/runtime/arm/WriteBarriers.S
++++ b/src/coreclr/runtime/arm/WriteBarriers.S
+@@ -120,7 +120,7 @@ ALTERNATE_ENTRY RhpAssignRef
+ 
+           // Write the reference into the location. Note that we rely on the fact that no GC can occur between here
+           // and the card table update we may perform below.
+-GLOBAL_LABEL "RhpAssignRefAvLocation"\EXPORT_REG_NAME  // WriteBarrierFunctionAvLocation
++GLOBAL_LABEL RhpAssignRefAvLocation\EXPORT_REG_NAME  // WriteBarrierFunctionAvLocation
+ .ifc \REFREG, r1
+ GLOBAL_LABEL RhpAssignRefAVLocation
+ .endif
+@@ -190,7 +190,7 @@ ALTERNATE_ENTRY RhpCheckedAssignRef
+           dmb
+           // Write the reference into the location. Note that we rely on the fact that no GC can occur between here
+           // and the card table update we may perform below.
+-GLOBAL_LABEL "RhpCheckedAssignRefAvLocation"\EXPORT_REG_NAME // WriteBarrierFunctionAvLocation
++GLOBAL_LABEL RhpCheckedAssignRefAvLocation\EXPORT_REG_NAME // WriteBarrierFunctionAvLocation
+ .ifc \REFREG, r1
+ GLOBAL_LABEL RhpCheckedAssignRefAVLocation
+ .endif
+-- 
+2.47.3
+
diff --git a/package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch b/package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch
new file mode 100644
index 0000000000..b60400245f
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0002-CoreCLR-vm-arm-Avoid-text-relocations-with-GNU-as.patch
@@ -0,0 +1,70 @@
+From 412cef445ace759b034d44a811a061fce4a8a305 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 26 Nov 2026 17:01:09 +0100
+Subject: [PATCH] CoreCLR: vm: arm: Avoid text relocations with GNU as
+
+With GNU as, the addresses of g_TrapReturningThreads and g_pPollGC are
+loaded from literal pools, as absolute addresses. In libcoreclr.so,
+these literals in .text need dynamic relocations, so the library gets
+DT_TEXTREL, and fails to link when text relocations are an error, like
+with musl toolchains:
+
+  ld: read-only segment has dynamic relocations
+
+Compute the addresses relative to the PC with movw/movt instead, like
+the clang code path does with its literal pool, so that the linker
+resolves them and no dynamic relocations are needed.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/dotnet/runtime/commit/07acc81419160f50587e2351c12401ce930fe4db
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/coreclr/vm/arm/asmhelpers.S   | 8 ++++++--
+ src/coreclr/vm/arm/pinvokestubs.S | 4 +++-
+ 2 files changed, 9 insertions(+), 3 deletions(-)
+
+diff --git a/src/coreclr/vm/arm/asmhelpers.S b/src/coreclr/vm/arm/asmhelpers.S
+index d09438bf62d..275858a0bff 100644
+--- a/src/coreclr/vm/arm/asmhelpers.S
++++ b/src/coreclr/vm/arm/asmhelpers.S
+@@ -832,7 +832,9 @@ ProbeLoop:
+ 1:
+         add     r2, pc
+ #else
+-        ldr     r2, =g_TrapReturningThreads
++        movw    r2, #:lower16:g_TrapReturningThreads - (. + 12)
++        movt    r2, #:upper16:g_TrapReturningThreads - (. + 8)
++        add     r2, pc
+ #endif
+         ldr     r2, [r2]
+         cbnz    r2, LOCAL_LABEL(JIT_PollGCRarePath)
+@@ -843,7 +845,9 @@ LOCAL_LABEL(JIT_PollGCRarePath):
+ 1:
+         add     r2, pc
+ #else
+-        ldr     r2, =g_pPollGC
++        movw    r2, #:lower16:g_pPollGC - (. + 12)
++        movt    r2, #:upper16:g_pPollGC - (. + 8)
++        add     r2, pc
+ #endif
+         ldr     r2, [r2]
+         EPILOG_BRANCH_REG r2
+diff --git a/src/coreclr/vm/arm/pinvokestubs.S b/src/coreclr/vm/arm/pinvokestubs.S
+index b102ae12d79..c3cafd48c74 100644
+--- a/src/coreclr/vm/arm/pinvokestubs.S
++++ b/src/coreclr/vm/arm/pinvokestubs.S
+@@ -138,7 +138,9 @@
+ 1:
+         add     r2, pc
+ #else
+-        ldr     r2, =g_TrapReturningThreads
++        movw    r2, #:lower16:g_TrapReturningThreads - (. + 12)
++        movt    r2, #:upper16:g_TrapReturningThreads - (. + 8)
++        add     r2, pc
+ #endif
+         ldr     r2, [r2]
+         cbnz    r2, LOCAL_LABEL(RarePath)
+-- 
+2.47.3
+
diff --git a/package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch b/package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch
new file mode 100644
index 0000000000..274059046b
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0003-CoreCLR-gc-vxsort-Fix-the-GCC-target-of-the-AVX2-code.patch
@@ -0,0 +1,37 @@
+From 0dc266c9e4e1f8be6df8f0197f2c928ef05739fb Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 30 Nov 2026 11:24:44 +0100
+Subject: [PATCH] CoreCLR: gc: vxsort: Fix the GCC target of the AVX2 code
+
+vxsort_targets_enable_avx2.h enables the "avx2" target with clang, but
+"avx512f" with GCC. So with GCC the AVX2 code path, that is used on the
+CPUs that support AVX2 but not AVX-512, is built with AVX-512
+instructions. For example do_vxsort_avx2() clears its local variables
+with:
+
+  vmovdqu64 %zmm0,(%rsp)
+
+and the runtime is killed by SIGILL in the first garbage collection
+that sorts the mark list on such a CPU.
+
+Enable the "avx2" target with GCC too.
+
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/dotnet/runtime/commit/53fddb87b07fa1dc119baded21878b400028ef39
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/coreclr/gc/vxsort/vxsort_targets_enable_avx2.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/coreclr/gc/vxsort/vxsort_targets_enable_avx2.h b/src/coreclr/gc/vxsort/vxsort_targets_enable_avx2.h
+index 343d7ae1850..b0d7e850b98 100644
+--- a/src/coreclr/gc/vxsort/vxsort_targets_enable_avx2.h
++++ b/src/coreclr/gc/vxsort/vxsort_targets_enable_avx2.h
+@@ -6,6 +6,6 @@
+ #pragma clang attribute push (__attribute__((target("avx2"))), apply_to = any(function))
+ #else
+ #pragma GCC push_options
+-#pragma GCC target("avx512f")
++#pragma GCC target("avx2")
+ #endif
+ #endif
diff --git a/package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch b/package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch
new file mode 100644
index 0000000000..db25261a99
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0004-CoreCLR-jit-loongarch64-Don-t-inline-genJumpToThrowHlpBlk_la.patch
@@ -0,0 +1,44 @@
+From a32cef643adb1ad96b6a85d94d4672c7b93f10ab Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sun, 6 Dec 2026 13:31:26 +0100
+Subject: [PATCH] CoreCLR: jit: loongarch64: Don't inline
+ genJumpToThrowHlpBlk_la()
+
+CodeGen::genJumpToThrowHlpBlk_la() is defined as inline in
+codegenloongarch64.cpp, but it is also called from emitloongarch64.cpp.
+An inline function must be defined in every translation unit that uses
+it, and GCC doesn't emit an out-of-line copy of it when it inlines all
+the calls of codegenloongarch64.cpp, so the link fails:
+
+  ld: libcoreclr_static.a(emitloongarch64.cpp.o): in function
+  `emitter::emitInsTernary(instruction, emitAttr, GenTree*, GenTree*, GenTree*)':
+  emitloongarch64.cpp:5180: undefined reference to
+  `CodeGen::genJumpToThrowHlpBlk_la(SpecialCodeKind, instruction,
+  _regNumber_enum, BasicBlock*, _regNumber_enum)'
+
+Remove the inline specifier, like in the RISC-V version of the
+function.
+
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/dotnet/runtime/pull/138792
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/coreclr/jit/codegenloongarch64.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/coreclr/jit/codegenloongarch64.cpp b/src/coreclr/jit/codegenloongarch64.cpp
+index 83503a6b1a2..a720a836d75 100644
+--- a/src/coreclr/jit/codegenloongarch64.cpp
++++ b/src/coreclr/jit/codegenloongarch64.cpp
+@@ -6407,7 +6407,7 @@ void CodeGen::genAllocLclFrame(unsigned frameSize, regNumber initReg, bool* pIni
+     }
+ }
+ 
+-inline void CodeGen::genJumpToThrowHlpBlk_la(
++void CodeGen::genJumpToThrowHlpBlk_la(
+     SpecialCodeKind codeKind, instruction ins, regNumber reg1, BasicBlock* failBlk, regNumber reg2)
+ {
+     assert(INS_beq <= ins && ins <= INS_bgeu);
+-- 
+2.47.3
+
diff --git a/package/dotnet/dotnet-runtime-src/0005-Fix-RISC-V-JIT-stack-store-and-cast-check-bugs-134584.patch b/package/dotnet/dotnet-runtime-src/0005-Fix-RISC-V-JIT-stack-store-and-cast-check-bugs-134584.patch
new file mode 100644
index 0000000000..c3bf7a6dc9
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0005-Fix-RISC-V-JIT-stack-store-and-cast-check-bugs-134584.patch
@@ -0,0 +1,84 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Adeel Mujahid <3840695+am11@users.noreply.github.com>
+Date: Tue, 27 Oct 2026 21:40:34 +0200
+Subject: [PATCH] Fix RISC-V JIT stack store and cast check bugs (#134584)
+
+Storing a contained constant to a stack local built it in the reserved
+register, which the emitter reused to form large frame offsets, so the
+stored value was clobbered. Small-int overflow checks on int sources
+compared all 64 bits, although the upper half of an int register is
+not guaranteed to be sign-extended.
+
+Fixes #130562
+
+Upstream: https://github.com/dotnet/runtime/commit/83ec957c1922c2705733bceea5da6e2cbfa7eccd
+[Giulio: drop the changes of the System.Runtime.Numerics tests]
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/coreclr/jit/codegenriscv64.cpp | 22 +++++++++++++++++++---
+ src/coreclr/jit/emitriscv64.cpp    |  2 ++
+ 2 files changed, 21 insertions(+), 3 deletions(-)
+
+diff --git a/src/coreclr/jit/codegenriscv64.cpp b/src/coreclr/jit/codegenriscv64.cpp
+index 8ad7c67..fe2356c 100644
+--- a/src/coreclr/jit/codegenriscv64.cpp
++++ b/src/coreclr/jit/codegenriscv64.cpp
+@@ -1308,7 +1308,9 @@ void CodeGen::genCodeForStoreLclVar(GenTreeLclVar* lclNode)
+             else if (data->IsIntegralConst())
+             {
+                 ssize_t cnsVal = data->AsIntConCommon()->IconValue();
+-                dataReg        = (targetReg == REG_NA) ? rsGetRsvdReg() : targetReg; // Use tempReg if spilled
++                // If spilled, use RA as the temp: the reserved register may be needed below
++                // to form the address of a stack local whose offset does not fit in simm12.
++                dataReg = (targetReg == REG_NA) ? REG_RA : targetReg;
+ 
+                 if (data->IsIconHandle() && data->AsIntCon()->FitsInAddrBase(m_compiler) &&
+                     data->AsIntCon()->AddrNeedsReloc(m_compiler))
+@@ -5724,7 +5726,11 @@ void CodeGen::genIntCastOverflowCheck(GenTreeCast* cast, const GenIntCastDesc& d
+                 const bool     isDstSigned = !varTypeIsUnsigned(cast->gtCastType);
+                 const unsigned excludeMsb  = isDstSigned ? 1 : 0;
+                 const unsigned typeSize    = 8 * castSize - excludeMsb;
+-                GetEmitter()->emitIns_R_R_I(INS_srli, EA_8BYTE, tempReg, reg, typeSize);
++                // The upper 32 bits of an (u)int source are not guaranteed to be sign-extended,
++                // so only shift within the lower 32 bits
++                const bool isSrcInt = desc.CheckSrcSize() == 4;
++                GetEmitter()->emitIns_R_R_I(isSrcInt ? INS_srliw : INS_srli, isSrcInt ? EA_4BYTE : EA_8BYTE, tempReg,
++                                            reg, typeSize);
+                 genJumpToThrowHlpBlk_la(SCK_OVERFLOW, INS_bne, tempReg, nullptr, REG_R0);
+             }
+             else // Signed to signed cast
+@@ -5733,7 +5739,17 @@ void CodeGen::genIntCastOverflowCheck(GenTreeCast* cast, const GenIntCastDesc& d
+                 const auto extensionSize = (8 - castSize) * 8;
+                 GetEmitter()->emitIns_R_R_I(INS_slli, EA_8BYTE, tempReg, reg, extensionSize);
+                 GetEmitter()->emitIns_R_R_I(INS_srai, EA_8BYTE, tempReg, tempReg, extensionSize);
+-                genJumpToThrowHlpBlk_la(SCK_OVERFLOW, INS_bne, tempReg, nullptr, reg);
++                if (desc.CheckSrcSize() == 4) // int
++                {
++                    // The upper 32 bits of an int source are not guaranteed to be sign-extended,
++                    // so compare only the lower 32 bits
++                    GetEmitter()->emitIns_R_R_R(INS_subw, EA_4BYTE, tempReg, tempReg, reg);
++                    genJumpToThrowHlpBlk_la(SCK_OVERFLOW, INS_bne, tempReg, nullptr, REG_R0);
++                }
++                else
++                {
++                    genJumpToThrowHlpBlk_la(SCK_OVERFLOW, INS_bne, tempReg, nullptr, reg);
++                }
+             }
+         }
+         break;
+diff --git a/src/coreclr/jit/emitriscv64.cpp b/src/coreclr/jit/emitriscv64.cpp
+index bcbabd8..e27f25f 100644
+--- a/src/coreclr/jit/emitriscv64.cpp
++++ b/src/coreclr/jit/emitriscv64.cpp
+@@ -369,6 +369,8 @@ void emitter::emitIns_S_R_R(instruction ins, emitAttr attr, regNumber reg1, regN
+         // If immediate does not fit to store immediate 12 bits, construct necessary value in rsRsvdReg()
+         // and keep tmpReg hint value unchanged.
+         assert(isValidSimm20((imm + 0x800) >> 12));
++        // The value being stored must not live in rsRsvdReg(), it would be overwritten by the address
++        assert(reg1 != codeGen->rsGetRsvdReg());
+ 
+         emitIns_R_I(INS_lui, EA_PTRSIZE, codeGen->rsGetRsvdReg(), (imm + 0x800) >> 12);
+         emitIns_R_R_R(INS_add, EA_PTRSIZE, codeGen->rsGetRsvdReg(), codeGen->rsGetRsvdReg(), reg2);
+-- 
+2.47.3
+
diff --git a/package/dotnet/dotnet-runtime-src/0006-verify-so.sh-Ignore-the-undefined-symbols-that-have-a-version.patch b/package/dotnet/dotnet-runtime-src/0006-verify-so.sh-Ignore-the-undefined-symbols-that-have-a-version.patch
new file mode 100644
index 0000000000..9792cdb18b
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/0006-verify-so.sh-Ignore-the-undefined-symbols-that-have-a-version.patch
@@ -0,0 +1,60 @@
+From 5960393ccf2ac6d6c9e3d041c2d8ccd55af75a13 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sun, 13 Dec 2026 22:25:11 +0100
+Subject: [PATCH] verify-so.sh: Ignore the undefined symbols that have a
+ version
+
+verify-so.sh checks with "ldd -r" that System.Globalization.Native.so
+and System.Security.Cryptography.Native.OpenSsl.so have no undefined
+symbols, which resolves them against the libraries of the build
+machine.
+
+When the target is built against a newer C library than the one of
+the build machine, for example when cross-compiling for linux-x64
+with glibc >= 2.38 on a build machine with glibc 2.36, the check
+fails on the symbols that only the newer C library has:
+
+  Verifying System.Globalization.Native.so dependencies
+  Undefined symbol(s) found:
+   __isoc23_sscanf,
+
+ldd reports these symbols with their version:
+
+  undefined symbol: __isoc23_sscanf, version GLIBC_2.38	(...)
+
+A symbol only gets a version when the linker finds it in a library
+that the .so is linked against, so it is not one of the ICU or OpenSSL
+APIs missing from icushim.h or opensslshim.h that the check looks
+for, which have no version. Ignore them.
+
+Contributes to #84508.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://github.com/dotnet/runtime/pull/139231
+Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
+---
+ src/native/libs/verify-so.sh | 10 ++++++++++
+ 1 file changed, 10 insertions(+)
+
+diff --git a/src/native/libs/verify-so.sh b/src/native/libs/verify-so.sh
+index ef9b0703091..0c3101a663b 100755
+--- a/src/native/libs/verify-so.sh
++++ b/src/native/libs/verify-so.sh
+@@ -15,6 +15,16 @@ while read -r line; do
+       continue
+     fi
+ 
++    # A symbol only gets a version when the linker finds it in a library
++    # that the .so is linked against, like the C library. ldd reports it
++    # as undefined when the build machine has an older version of that
++    # library than the one the .so was built against, for example when
++    # cross-compiling against a newer C library. These symbols are not
++    # the missing dependencies that we look for here.
++    if [[ "$line" =~ "undefined symbol: "[^[:space:]]+", version " ]]; then
++      continue
++    fi
++
+     if [[ "$count" -eq 0 ]]; then
+       printf "Undefined symbol(s) found:\n"
+     fi
diff --git a/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.hash b/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.hash
new file mode 100644
index 0000000000..7edf3de221
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.hash
@@ -0,0 +1,166 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  d918ed6e891c1d8fae3c433409ae2136e40451387057fa96cf725b77c13bc45d54b4f3bff1243ab0c6f8d6afb4148ee2e12bc5dac24ce904f0ae71e1b468f247  dotnet-runtime-11.0.1-linux-arm.tar.gz
+sha512  a5fb1ed3d8410f58e1bc7612920db4c26be799e3908283a71218a17d782de1652d6f55da2e416208618e5f560126e8edf4b22980875226c46df51b2a164d6d95  dotnet-runtime-11.0.1-linux-arm64.tar.gz
+sha512  a8ad5880dc0c11d23f84301195d7763affa8b4804b965eb574d9b0669dc365303d55ec4f54f5953132bc10c3a3c11aa76a83b17eb2636b743c62d73713729b05  dotnet-runtime-11.0.1-linux-musl-arm.tar.gz
+sha512  6392094bbee8308401cfd523a50ebb90e6dc1729ad1e58ae30a98f10d726a12cc62b9fe8750805b187b4aa005d2c4cb48270b28a2e0220c3a19cbcf34a6f6721  dotnet-runtime-11.0.1-linux-musl-arm64.tar.gz
+sha512  76191dd2197ed57cb2370f6a4771e4df071057c7e99aba6266419a1aaf7ea6643393458d116cc7a8d27ea2f2995432d35ade05d73abd1b4fbae3994d284c6920  dotnet-runtime-11.0.1-linux-musl-x64.tar.gz
+sha512  9fab9a585caf3b67338603403e9ba766fa886da51b1bf6ddb73fab1a4d435defbee99f760405fc93f6c8f824a91c9e0f2d51d8c965db032eb3779e7923c5ae7d  dotnet-runtime-11.0.1-linux-x64.tar.gz
+# Locally calculated
+sha256  216063f9503d034c2a271fe81008705a2ac1c053cee3974ba1b44f6b316007e9  dotnet-runtime-src-11.0.1.tar.gz
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.TXT
+sha256  63602f4e12a4521c80c921faf58bd2abaabb376a5895dfe87857d4547c1c1179  THIRD-PARTY-NOTICES.TXT
+
+# NuGet packages, locally computed
+sha256  117be88dd74fbbef492a0386f4d4908144df5aad51a4e630eda7710cf28327aa  humanizer.core.2.14.1.nupkg
+sha256  e50ea845a57cc073ce347ade2af07be158d5d855b7ea6c02de7fb4e48b79bf22  humanizer.core.2.2.0.nupkg
+sha256  c362c367dec550214adb7303e0a1fc687af0016efd732a6a60c22a57e2647cc5  microsoft.aspnetcore.app.ref.10.0.16.nupkg
+sha256  0aad37c8a5ac211d389b03ce6171023f9ff0271b357b2e9ce07cc028dd4763a6  microsoft.bcl.asyncinterfaces.11.0.0.nupkg
+sha256  6e92637094944991f419e397a19235db151039fd9246dc46eec655d1d592e532  microsoft.bcl.asyncinterfaces.5.0.0.nupkg
+sha256  e3df87fe2170a7e01f0880af59caa8f6eb380b3c40a4f282dfb43912aaf0f895  microsoft.bcl.asyncinterfaces.6.0.0.nupkg
+sha256  06c5cd3961207c5ab7633ed54ed2ba9bfa2fe3f7ab46ac81ce2796488a667355  microsoft.bcl.asyncinterfaces.9.0.0.nupkg
+sha256  dd80ecdd5bee6e64e0c214c8f4542c1a59010cbfbb1332ca4069de0449ce753a  microsoft.bcl.memory.11.0.0.nupkg
+sha256  c7e2f3fefe1b8089aadd56dcdd74480aa2d47d769e9626b46c4e1dd18c5c5e5b  microsoft.build.17.11.48.nupkg
+sha256  686b79a414e9431c4f4fe5189689defbc8d025020454002d832d328227f015ac  microsoft.build.framework.17.11.48.nupkg
+sha256  30fcb53534312728269a9c892d1dd54059ebbac6b4f403c0de1f76cd58552e9c  microsoft.build.notargets.3.7.0.nupkg
+sha256  8b0e0a667c28f6d3a9f28afd3765754bf5396ebe131568f55749382e85e1ce27  microsoft.build.traversal.3.4.0.nupkg
+sha256  5bc9ad8d9d8850f30af26d0259d72cc2f71b32636c8a032e681132975ce00bdf  microsoft.build.utilities.core.17.11.48.nupkg
+sha256  38c1fd5e064302092c5800dba53899b47b91de2f41b8cb7302dd4741f6e72351  microsoft.codeanalysis.5.0.0-2.26070.104.nupkg
+sha256  80a69622f2778dc0cecce37d817259c08252e272bb440c87b95f3d76feb75322  microsoft.codeanalysis.analyzers.5.12.0-1.26565.102.nupkg
+sha256  2b7ad3d92e02cb70c01f7be198ffd7c39f937833d00115340b9cdff92ef7194b  microsoft.codeanalysis.bannedapianalyzers.5.12.0-1.26565.102.nupkg
+sha256  94e5b9ab5900024f96a7079bf53699d4bced5b300e0edf7264a7ba48de6b915f  microsoft.codeanalysis.common.3.11.0.nupkg
+sha256  494d563cc960db6e39c3d045852dc61ed1046eeb3eb5501869e987096dd8b22b  microsoft.codeanalysis.common.4.0.1.nupkg
+sha256  51164e73f84e80398276b97f4fcc908e8c2fb105285ae498567ae4da4d0d4f51  microsoft.codeanalysis.common.4.4.0.nupkg
+sha256  d4a31240f0dd5edb66e3feb92fe4112142dca51974485ba7737d0fbb3ed37951  microsoft.codeanalysis.common.5.0.0-2.26070.104.nupkg
+sha256  01516fd5ce9e322e4973a197c8bd8fdd64acf584ceb3784f3bb886abdb5926c0  microsoft.codeanalysis.csharp.3.11.0.nupkg
+sha256  8ba5ed11cca67f5ec270392210567acd2b8b25d944b77699da82dff35c74d2c0  microsoft.codeanalysis.csharp.4.0.1.nupkg
+sha256  a7e7d43f1a5a1211eb678a019d8bf67df89b66a5b684443be4c6a31f8aa95a72  microsoft.codeanalysis.csharp.4.4.0.nupkg
+sha256  794065a8e16b51e1060a38716ffa84623b09cd2771ba8f10294f970f43d071be  microsoft.codeanalysis.csharp.5.0.0-2.26070.104.nupkg
+sha256  088ebd1dbf25f8bd2f3788cf08edb2d4a7722a2ebbf07b879773414c263ea624  microsoft.codeanalysis.csharp.codestyle.5.0.0-2.26070.104.nupkg
+sha256  e16420c0e76629b08c7d3d9ce0afb966412b537ce445ba093b43911e19d4be9a  microsoft.codeanalysis.csharp.workspaces.3.11.0.nupkg
+sha256  a5efaeffefa1db5349945715c895112284b8b540c1cf81064abec83f89981748  microsoft.codeanalysis.csharp.workspaces.4.0.1.nupkg
+sha256  07677d64646fcd6444171adee486e4ade77fd23f2fedb90100a550f49691f6a7  microsoft.codeanalysis.csharp.workspaces.4.4.0.nupkg
+sha256  de3a379c8ac12fd2776a9f7a62cddc45cbeb603d686137ed74b89e3ee1c849d0  microsoft.codeanalysis.csharp.workspaces.5.0.0-2.26070.104.nupkg
+sha256  f82ff8d3defd32005300a355cca3fb92e6b11bf9e861dab65a0431fe7768ba9e  microsoft.codeanalysis.netanalyzers.11.0.101.nupkg
+sha256  516b0ccd28351c0c769867b22477100a4d0cc1815f9d7ca940b1d17ab50b9c2d  microsoft.codeanalysis.visualbasic.5.0.0-2.26070.104.nupkg
+sha256  1e1e956fcae986b765cbb7374c560902bc8b4dc92d3c74611c60a30d368f2931  microsoft.codeanalysis.visualbasic.workspaces.5.0.0-2.26070.104.nupkg
+sha256  9a427fa647fbc7b910d8d9e0625f323a5130248123a612fce0ac940b9bc42a1e  microsoft.codeanalysis.workspaces.common.3.11.0.nupkg
+sha256  ab414e1d898fe4ff957faa136526580811c8b2630bba320d8895699c8970ad63  microsoft.codeanalysis.workspaces.common.4.0.1.nupkg
+sha256  b85c2c95fd3c2a66de0784f33a251ee3549ca290c6fd9980bfe64504a828b7d2  microsoft.codeanalysis.workspaces.common.4.4.0.nupkg
+sha256  feb54029e1a76b204a0323b291a1fd459afb9ad6e475c20776cb5aa672d88971  microsoft.codeanalysis.workspaces.common.5.0.0-2.26070.104.nupkg
+sha256  6aba168bb1eed08b9b49a57ee68c00db32bc9450e15d19b33080e91761bee10b  microsoft.diasymreader.native.18.9.1-beta1.26515.1.nupkg
+sha256  4c432316adbaa76e79e227e545000b038feb688f85c2134999af95c823e80a0e  microsoft.dotnet.apicompat.task.11.0.101.nupkg
+sha256  e3f3756c5c97fe16190af23867244762325d3833977a0b09586c853528351bd7  microsoft.dotnet.arcade.sdk.11.0.0-beta.26565.102.nupkg
+sha256  b207c6bc0c9b28dfe9f234b55f856b8eaf3440c5557401680524c969795901fd  microsoft.dotnet.build.tasks.filecatalog.11.0.0-beta.26565.102.nupkg
+sha256  7656955baf0c8242c76a1417f27fee23cf4c339e82084635db73b6827afbfb85  microsoft.dotnet.build.tasks.installers.11.0.0-beta.26565.102.nupkg
+sha256  dd38b3a9ee0594dfa23bd861c0f62db48d082011bdd9dc4217a8fbfec93af51a  microsoft.dotnet.build.tasks.packaging.11.0.0-beta.26565.102.nupkg
+sha256  ef3a1dba54772b942d545840d2331c6f2d9d2cd47ee8ffd243996f020abcf550  microsoft.dotnet.build.tasks.targetframework.11.0.0-beta.26565.102.nupkg
+sha256  84d0f4778ff775f2e9cf4a1a027f44eaf4d6a096bbe6c8bdd65535b7503e73bd  microsoft.dotnet.build.tasks.templating.11.0.0-beta.26565.102.nupkg
+sha256  a106c09fa3fd429241e35ecc837ddd33b010fc283cbc9201b40ab287bbb2a010  microsoft.dotnet.cecil.0.11.5-preview.26565.102.nupkg
+sha256  ad4cdab4c8b1815eb39a52d186d40baef4b8d2935d531b30060ebc8cff630f41  microsoft.dotnet.codeanalysis.11.0.0-beta.26565.102.nupkg
+sha256  c46087cff5424a1cb83607a45e30fa01b650d3c26f9aaa469f826f97c4c67e67  microsoft.dotnet.genapi.11.0.0-beta.26565.102.nupkg
+sha256  234a5083949407a6f0427e2dec87787338cdd6d1a7efdbadf3afcdf2ad5d9207  microsoft.dotnet.genfacades.11.0.0-beta.26565.102.nupkg
+sha256  fde490e52f1260ea795ed5ca4481c53145c07e120b8dc3b4efd27d6f822b5043  microsoft.dotnet.sharedframework.sdk.11.0.0-beta.26565.102.nupkg
+sha256  fd18067d09d1df3d672576ce90c19c13a39cfe510898ff1dd83775906b751c23  microsoft.dotnet.xlifftasks.11.0.0-beta.26565.102.nupkg
+sha256  6b145aaecc0af00687747d4f1039b44d11273bda06023fd1efc1a911783c359e  microsoft.extensions.caching.abstractions.11.0.0.nupkg
+sha256  408e96ed0ec019c9ca54ef2b30c7ac9de91e6dc06628c5681d2a9761c18bd85b  microsoft.extensions.configuration.abstractions.11.0.0.nupkg
+sha256  2bb9ba44ab003c647b323e2c8a632b2e2ed54d735346340e1ea7787eaf37f270  microsoft.extensions.dependencyinjection.abstractions.11.0.0.nupkg
+sha256  5d72e61da8a388bf195c6ce5eca8e7f0061f43c867a9d3a229522644e9f03565  microsoft.extensions.diagnostics.abstractions.11.0.0.nupkg
+sha256  d59a0e432f045a04a91d63219c5a6cf9a15c2e68f60a53a35a97d20cbc458b84  microsoft.extensions.fileproviders.abstractions.11.0.0.nupkg
+sha256  080be4fff71a2ed37df8ba7a25903dd5fba59dab2bbeb70e84d66a828058c361  microsoft.extensions.hosting.abstractions.11.0.0.nupkg
+sha256  8bf2e244848021a81502e342d7ae282f60f04c9d57a8c4e2ea5219293941fc71  microsoft.extensions.logging.abstractions.11.0.0.nupkg
+sha256  bf32112e786768ba6ed07f4a84ded2ce81d9d316e3c0f56a494f4f75e1f618a5  microsoft.extensions.options.11.0.0.nupkg
+sha256  9a50d36b575222def721c36babaeace2b0af6f6007671fae0ec9008a5ada3913  microsoft.extensions.primitives.11.0.0.nupkg
+sha256  99175f33bab834d2c7e439f468914d01d5ddd14ff9e10fdc54def132b704956b  microsoft.net.compilers.toolset.5.12.0-1.26565.102.nupkg
+sha256  5222303e533aa1e27baf757e65e8af3a67463b85bf8aef69c70d9af75e41422f  microsoft.net.illink.tasks.11.0.0.nupkg
+sha256  d46dbab242b683c793f522ce1e5a8f25486ec7b87a2cf1b6e72ac15503605016  microsoft.net.illink.tasks.11.0.1.nupkg
+sha256  a77bf9e3cd00f9872931e4bc510edf7130a9cbb9c1975cfadcd83c66c3d95819  microsoft.netcore.app.ref.10.0.16.nupkg
+sha256  15e338d24b5c39b4099389cc612841eb51ff13c07bb4829f97d39b27420e7023  microsoft.netcore.platforms.1.1.0.nupkg
+sha256  141a093f90c7645d101ccd312e6f727781c965540eb92a52280f95411a698441  microsoft.netframework.referenceassemblies.1.0.3.nupkg
+sha256  ee692a845743500910855d4c330ca6e9ef87c16e16f740e4474d187185d66e21  microsoft.netframework.referenceassemblies.net462.1.0.3.nupkg
+sha256  ffa0a5570a39f911399164d0581ffddef99b5e3dfbaa5f220e5ce22969bcf57c  microsoft.netframework.referenceassemblies.net472.1.0.3.nupkg
+sha256  37cf66e80b8a6b47b1f556d6941b5fd99a99c86b845ecdb7886747a51af46996  microsoft.private.intellisense.10.0.0-preview-20251006.1.nupkg
+sha256  c87cf0dc04050b914e425e69ebe4d5081b394a00de5d59bf912da6282e101b33  microsoft.wix.6.0.3-dotnet.6.nupkg
+sha256  616aeb896f9fa518ba5efbcd607055244ca7db1f72fef155805496b6db42209f  microsoft.wixtoolset.bal.wixext.6.0.3-dotnet.6.nupkg
+sha256  b1e584ea3ed0d1931fdd353063e913535393757b7d7c20c0fb8e052016534c47  microsoft.wixtoolset.dependency.wixext.6.0.3-dotnet.6.nupkg
+sha256  8a722827d8f4da3f97827ca0f7a95098c40c5bc6417c9d453d2aea2d4499661a  microsoft.wixtoolset.heat.6.0.3-dotnet.6.nupkg
+sha256  0ab9af6b55a2670e8f60b1529e002afcc8aee739d888a90a69e55a7a94d6e99b  microsoft.wixtoolset.ui.wixext.6.0.3-dotnet.6.nupkg
+sha256  4afbc8eadb4a341ef2c080cb5d162b56385e0b4d1e1ff6edc35226c497e06bc1  microsoft.wixtoolset.util.wixext.6.0.3-dotnet.6.nupkg
+sha256  3eb87644f79bcffb3c0331dbdac3c7837265f2cdf58a7bfd93e431776f77c9ba  netstandard.library.2.0.3.nupkg
+sha256  46ea2fcbd10a817685b85af7ce0c397d12944bdc81209e272de1e05efd33c78a  netstandard.library.ref.2.1.0.nupkg
+sha256  e8c77cc1e5806c43b0f3ed8e9818eadf812382787e727ee0846d8283c5a73ae1  optimization.linux-x64.mibc.runtime.1.0.0-prerelease.26527.2.nupkg
+sha256  a95c8e041e0bb11aa8be8aab153b8de1022b822dbcf4ed2a8dc44a22a3c3f911  staticcs.0.2.0.nupkg
+sha256  f7b61841caf9bd9c53be2dfaeb4f1e524035c1beb1965650ed47176e3ad821f5  stylecop.analyzers.1.2.0-beta.556.nupkg
+sha256  695a29edaf6bf97d91b191138278019b7a903c42223c15a01f389c1924c4ca67  stylecop.analyzers.unstable.1.2.0.556.nupkg
+sha256  c30b3dd2c7e2f4cee4b823d692fd42118309b42ab1f5007f923d329a5b0d6b12  system.buffers.4.5.1.nupkg
+sha256  736425805075e8895f066b3960bb1308543f41e2a84baa61d5af6675192afc97  system.buffers.4.6.0.nupkg
+sha256  b00451e91d016fbec091ad1e361f3a7015e1d91d4047f7e48a74455b2a673d79  system.buffers.4.6.1.nupkg
+sha256  48cc34693bf66e99c609d92f032a94ce72445625ca3eb0ba2b175658f579fdc5  system.collections.immutable.11.0.0.nupkg
+sha256  19dc122232cc334b957c4e7a55448b54d8295b407ffe809e4858fcfe14a56ccf  system.collections.immutable.5.0.0.nupkg
+sha256  0ca11ba45a9708811faa9f69ddecea69d9f96ff4b5613937dbf1102beb4449cb  system.collections.immutable.6.0.0.nupkg
+sha256  17b3958ca370a6a6d487c95389d6ea256622e3bea7b2af67fba934f90551a37c  system.collections.immutable.8.0.0.nupkg
+sha256  fbaab954c7a87396e6e1616ca15ea705703d755e696bf3b8c96fa039d8bcc9a7  system.collections.immutable.9.0.0.nupkg
+sha256  d29493d541e0a5e13ac49ad87f947e53b0302251f7ad50b74a982e8a523f3008  system.componentmodel.annotations.5.0.0.nupkg
+sha256  c1c4041ba30245ad52d37b3761bdc4ded7ec20166277df4ced60e171be3c4229  system.composition.1.0.31.nupkg
+sha256  1f94e79f13b08a123457246eca46ce5ae28548258d37e314118ca5a1adf6f0dc  system.composition.6.0.0.nupkg
+sha256  15e84e910daed69f26434ff09f7719fb6e078e14cb75c93c55961603509c81b3  system.composition.9.0.0.nupkg
+sha256  bbe5e75df8fa2d0dce5f0adbf4aa87456e1afdaf721f32eb24e5f00d0d5afec6  system.composition.attributedmodel.1.0.31.nupkg
+sha256  d370d1f1e7041d229f833c2e4eec6db115b419beda42d0d2e0b0180a165d19d7  system.composition.attributedmodel.6.0.0.nupkg
+sha256  6bbcbb1face3fa499892594d1c0e34d83a157d8f486aa0b73a8cacf15ce5db83  system.composition.attributedmodel.9.0.0.nupkg
+sha256  1905a8d580f2437af638c70a5be19b47705b64d2007702bbf5701f8a7363f801  system.composition.convention.1.0.31.nupkg
+sha256  6b70d94bc093da457c755a46c472a83f9c0754ab13fa488f262c5c92961f750a  system.composition.convention.6.0.0.nupkg
+sha256  b70e2f13925143ad2e6d36416f1a0c3e1b63390082dd7a031541fb3473bba3c5  system.composition.convention.9.0.0.nupkg
+sha256  7e0f41218fb35ad88404825e7d83f694a1c361ae2bfefb4f4ebdd923c7b42bb8  system.composition.hosting.1.0.31.nupkg
+sha256  7e9a21e9604d99a1c41eccf094147f4cd8ddf399707ac7cced991086a62d2f2e  system.composition.hosting.6.0.0.nupkg
+sha256  a0ec54f833c411f302b8d2e05bac12919a74258e6062de381493675adfbdebbb  system.composition.hosting.9.0.0.nupkg
+sha256  9aa7f18c09d5c84d580a05cc39c577e085a16059ef5d52a3328f58fdddf20eea  system.composition.runtime.1.0.31.nupkg
+sha256  9c666f836c588616b30233a3856aa5b41b9efa144e28fd083a21463fcc8c056f  system.composition.runtime.6.0.0.nupkg
+sha256  03221ef9d8b54eac1405b489fec27c43cb73b274cdf9505d270e0af31673e37b  system.composition.runtime.9.0.0.nupkg
+sha256  c3d02971426bee360fe157f9f9e7c822aa169abe6ff51e7a5b8b82d27f0a92d4  system.composition.typedparts.1.0.31.nupkg
+sha256  e2e0044df98bd42bc68c76a3cd6a30b049898132a7b850bcbbd95b60fcc03779  system.composition.typedparts.6.0.0.nupkg
+sha256  1797e94d4b3746bef23ff372233afe5e7e4d7535d7a7caeb8c19c5f540415288  system.composition.typedparts.9.0.0.nupkg
+sha256  16e694e83a96da9e27e15038b10c0a37a87605433287cb464fc4d1f9e4597647  system.diagnostics.diagnosticsource.11.0.0.nupkg
+sha256  4bfa5deb012efb78cd5afb550f182d530f58765523bd12d805fa3315326ef90b  system.formats.asn1.11.0.0.nupkg
+sha256  4437f27fa5a33dbee9e3c79630469bba2f96cb9e200dae670658c30f8fcda941  system.io.pipelines.11.0.0.nupkg
+sha256  db34f9b818b2626fa32c8a09a6920a26db53b6970c34ac5decb8b44045636eff  system.io.pipelines.5.0.1.nupkg
+sha256  bfe14e9a34512a50ed0d6ebe4df9b23228a48b4d746065536b41305eef57edc9  system.io.pipelines.6.0.3.nupkg
+sha256  bdbd0dacf8df11aa3791f674b5abe9d89ff6f579ec4132605efdffa9a030c33d  system.io.pipelines.9.0.0.nupkg
+sha256  cd66be770094e12f87dca49a4fcac81f486008f919b7ac1f3a8df62272dba8b6  system.linq.asyncenumerable.11.0.0.nupkg
+sha256  dec0847f33b8823e4260672d97d657411461c00ada3107ec7bbcb32a845eeb91  system.memory.4.5.4.nupkg
+sha256  10f43da352a29fb2b3188e4edd4dcf5100194c8b526e4f61fe2e2b5623775a22  system.memory.4.5.5.nupkg
+sha256  3a10042b350ce9e11a1fdf4370668ccf6a452c6feafcde0a556aaa881614385a  system.memory.4.6.0.nupkg
+sha256  26078aeb758c9ae985e8bf851f973026061da6a5eb4837204d0c2d2204c72955  system.memory.4.6.3.nupkg
+sha256  1897716273c52175282315ad3ef896573efc8e18bc4bf4d154132c2ba82c90f0  system.net.http.json.11.0.0.nupkg
+sha256  b6a9923f5abace4038bd7211646091d4f4fb1d9acc9cea0e7bf9c5b2c0d23f3f  system.net.serversentevents.11.0.0.nupkg
+sha256  6ae5d02b67e52ff2699c1feb11c01c526e2f60c09830432258e0809486aabb65  system.numerics.vectors.4.4.0.nupkg
+sha256  a9d49320581fda1b4f4be6212c68c01a22cdf228026099c20a8eabefcf90f9cf  system.numerics.vectors.4.5.0.nupkg
+sha256  7ca4b7b964361e647af6f3610c7a8f2d834eb77aa98e25903976431ef444d475  system.numerics.vectors.4.6.0.nupkg
+sha256  2bc500a86dcb02f2032d6d877f9e2d6e9e4a79080e57239b4198679d4031f2c7  system.numerics.vectors.4.6.1.nupkg
+sha256  82d9919163f62b0af79c7b43874c98b5c7b7f33d70ac6cdbe9f8e6e2ff3037a4  system.objectmodel.4.3.0.nupkg
+sha256  3ea7606f8e90ae3de719886a312167441beaac209a11013d9f11a6d5cb5649d0  system.reflection.metadata.11.0.0.nupkg
+sha256  5a8f8c8aa85c3fd750e8db851ab413c3a8696c9391170a7e4c1353ab6ca11a9f  system.reflection.metadata.5.0.0.nupkg
+sha256  750182df425ab880d63565ccad234e2677156b5ba6475b228dacd8c140dd4881  system.reflection.metadata.8.0.0.nupkg
+sha256  6af1166dc0a1ed7829b127ac9d1dff4a0c568bfe82e4ec6347cf497ff49f4634  system.reflection.metadata.9.0.0.nupkg
+sha256  8d2e573d98878d8d822459cb4b12fa53b94cad4dd9927bc1e043a031b1b42c4a  system.reflection.metadataloadcontext.8.0.0.nupkg
+sha256  f1e5175c658ed8b2fbb804cc6727b6882a503844e7da309c8d4846e9ca11e4ef  system.runtime.compilerservices.unsafe.4.5.2.nupkg
+sha256  96764c52a44ee1161151e48ef07489f72047a851cb55b99e9f01d6908536d1a9  system.runtime.compilerservices.unsafe.4.5.3.nupkg
+sha256  9de0114a92cf5333f110a849470a01ce13f12be70a222b4bc7b58162772c620a  system.runtime.compilerservices.unsafe.5.0.0.nupkg
+sha256  6c41b53e70e9eee298cff3a02ce5acdd15b04125589be0273f0566026720a762  system.runtime.compilerservices.unsafe.6.0.0.nupkg
+sha256  372aaaa51707ba6cd2c69b2044382e0f9486c1d50d1c16e8d0e39dccb4c8cc25  system.runtime.compilerservices.unsafe.6.1.0.nupkg
+sha256  5f6a7f53af3465f92beb6da873ebe0e496206c313313b98badee4355a6b25937  system.runtime.compilerservices.unsafe.6.1.2.nupkg
+sha256  cc4dd770dbd555740ffa37605a1b2234eeb1c16e5aac5b40b5c6c333a370647e  system.runtime.serialization.formatters.11.0.0.nupkg
+sha256  a8ec961016cdaf7123c92f9eb451bcff331bb8f8c0f8ef9d8bbd7b24ff42c728  system.security.accesscontrol.6.0.0.nupkg
+sha256  081390c25f6f78592b28ada853c24514488a221fe9f9a24efaaf5373643ff3d6  system.security.principal.windows.5.0.0.nupkg
+sha256  41667a5baba8d1bd4ae4968a1cee0295e4f86457aafb30d5edc1958be20ae673  system.text.encoding.codepages.11.0.0.nupkg
+sha256  3c8864bf9f485e3ca2b9e7dd84ac52f6141f1303bd61646e36e769a39dc741fc  system.text.encoding.codepages.4.5.1.nupkg
+sha256  9c673603a5d89f0a8672af2b7e04d18c6afebe8212c4d7bfefa9362b7e9ca23e  system.text.encoding.codepages.6.0.0.nupkg
+sha256  7e308b41cd4f456d08c7921995d8345cabfe2750ea3d27eef698ccc8d069edd1  system.text.encoding.codepages.8.0.0.nupkg
+sha256  158559041c95d986f68e09ae61791dc5615e14453fb9380a06ed638e7987e151  system.text.encodings.web.11.0.0.nupkg
+sha256  03f5c915d50d0d9601354c3e529e40965581866075bbbddf756b4164842a080d  system.text.json.11.0.0.nupkg
+sha256  c5242395f0b7e528840e94538d5872bb94565e6baa6c4bef11edef4e0b219aea  system.threading.accesscontrol.11.0.0.nupkg
+sha256  f33e48842a1014a0ca2efb985d266089ec6a7984f2eae0258d5e45afeeec455a  system.threading.channels.11.0.0.nupkg
+sha256  7394d8a0b3570cbae82c83e795fc8c1e4ee767bd1001c91cfdced5d7df580a18  system.threading.channels.8.0.0.nupkg
+sha256  d156ceb034777f7f8211ce95cdf9d3de278d7eedf913ddd3be6b119534230125  system.threading.tasks.dataflow.11.0.0.nupkg
+sha256  a304a963cc0796c5179f9c6b7d8022bbce3b2fa7c029eb6196f631f7b462d678  system.threading.tasks.extensions.4.5.4.nupkg
+sha256  3b0201d1da5c767c9fbd35148fa8107ca5b65c5da95ac421ca4c0cd473421ea6  system.threading.tasks.extensions.4.6.0.nupkg
+sha256  1abc92c7517a021ead7e79d0b7f3c70be75bce0fac7cfe3b38e157d32245ff1a  system.threading.tasks.extensions.4.6.3.nupkg
+sha256  76fd0e366a2b90655fd15d557b0b79504197748358cb578fe3193f6d97bdd9aa  system.valuetuple.4.6.2.nupkg
diff --git a/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.mk b/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.mk
new file mode 100644
index 0000000000..c6d5b2b2f2
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-src/dotnet-runtime-src.mk
@@ -0,0 +1,516 @@
+################################################################################
+#
+# dotnet-runtime-src
+#
+################################################################################
+
+DOTNET_RUNTIME_SRC_VERSION = $(DOTNET_VERSION)
+DOTNET_RUNTIME_SRC_SITE = $(call github,dotnet,runtime,v$(DOTNET_RUNTIME_SRC_VERSION))
+DOTNET_RUNTIME_SRC_LICENSE = MIT
+DOTNET_RUNTIME_SRC_DL_SUBDIR = dotnet-runtime
+DOTNET_RUNTIME_SRC_LICENSE_FILES = LICENSE.TXT THIRD-PARTY-NOTICES.TXT
+DOTNET_RUNTIME_SRC_CPE_ID_VENDOR = microsoft
+DOTNET_RUNTIME_SRC_CPE_ID_PRODUCT = .net
+DOTNET_RUNTIME_SRC_PROVIDES = dotnet-runtime
+# lttng-libust is needed to build the runtime, even when its LTTng
+# tracing provider is not installed: the LTTng support can't be disabled
+# in the native code only, because the managed libraries use it.
+DOTNET_RUNTIME_SRC_DEPENDENCIES = \
+	$(BR2_CMAKE_HOST_DEPENDENCY) \
+	host-python3 \
+	icu \
+	libkrb5 \
+	lttng-libust \
+	openssl
+
+ifeq ($(BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS),y)
+
+# Only the native parts of the runtime (CoreCLR, the native libraries
+# and the hosts) are built from source, with CMake. The managed
+# libraries are built from C# with MSBuild, which needs a .NET SDK, so
+# they are taken from the official runtime tarball of the target
+# architecture and C library (they are precompiled for it), built from
+# the same sources. It is the tarball of dotnet-runtime-bin, so the
+# download directory is shared with it.
+DOTNET_RUNTIME_SRC_MANAGED_SOURCE = \
+	dotnet-runtime-$(DOTNET_RUNTIME_SRC_VERSION)-$(DOTNET_RID).tar.gz
+DOTNET_RUNTIME_SRC_EXTRA_DOWNLOADS = \
+	$(DOTNET_SITE)/Runtime/$(DOTNET_RUNTIME_SRC_VERSION)/$(DOTNET_RUNTIME_SRC_MANAGED_SOURCE)
+
+else # BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
+
+# There is no official runtime tarball for this architecture, so the
+# managed libraries are also built from source, with the host .NET SDK.
+DOTNET_RUNTIME_SRC_MANAGED_FROM_SOURCE = YES
+DOTNET_RUNTIME_SRC_DEPENDENCIES += host-dotnet-sdk-bin
+
+# The build ID of the official binaries of this version, to get the
+# same file versions.
+DOTNET_RUNTIME_SRC_BUILD_ID = 20261120.4
+
+# NuGet packages needed to build the managed libraries, as name/version.
+# They are all downloaded (and checked) by Buildroot, so that the build
+# doesn't need the network. To update the lists, build without
+# NuGet.config override and look at the packages and the sources in the
+# .nupkg.metadata files of the NUGET_PACKAGES directory.
+DOTNET_RUNTIME_SRC_NUGET_PACKAGES = \
+	humanizer.core/2.14.1 \
+	humanizer.core/2.2.0 \
+	microsoft.aspnetcore.app.ref/10.0.16 \
+	microsoft.bcl.asyncinterfaces/11.0.0 \
+	microsoft.bcl.asyncinterfaces/5.0.0 \
+	microsoft.bcl.asyncinterfaces/6.0.0 \
+	microsoft.bcl.asyncinterfaces/9.0.0 \
+	microsoft.bcl.memory/11.0.0 \
+	microsoft.build.framework/17.11.48 \
+	microsoft.build.notargets/3.7.0 \
+	microsoft.build.traversal/3.4.0 \
+	microsoft.build.utilities.core/17.11.48 \
+	microsoft.build/17.11.48 \
+	microsoft.codeanalysis.common/3.11.0 \
+	microsoft.codeanalysis.common/4.0.1 \
+	microsoft.codeanalysis.common/4.4.0 \
+	microsoft.codeanalysis.csharp.workspaces/3.11.0 \
+	microsoft.codeanalysis.csharp.workspaces/4.0.1 \
+	microsoft.codeanalysis.csharp.workspaces/4.4.0 \
+	microsoft.codeanalysis.csharp/3.11.0 \
+	microsoft.codeanalysis.csharp/4.0.1 \
+	microsoft.codeanalysis.csharp/4.4.0 \
+	microsoft.codeanalysis.workspaces.common/3.11.0 \
+	microsoft.codeanalysis.workspaces.common/4.0.1 \
+	microsoft.codeanalysis.workspaces.common/4.4.0 \
+	microsoft.extensions.caching.abstractions/11.0.0 \
+	microsoft.extensions.configuration.abstractions/11.0.0 \
+	microsoft.extensions.dependencyinjection.abstractions/11.0.0 \
+	microsoft.extensions.diagnostics.abstractions/11.0.0 \
+	microsoft.extensions.fileproviders.abstractions/11.0.0 \
+	microsoft.extensions.hosting.abstractions/11.0.0 \
+	microsoft.extensions.logging.abstractions/11.0.0 \
+	microsoft.extensions.options/11.0.0 \
+	microsoft.extensions.primitives/11.0.0 \
+	microsoft.net.illink.tasks/11.0.0 \
+	microsoft.net.illink.tasks/11.0.1 \
+	microsoft.netcore.app.ref/10.0.16 \
+	microsoft.netcore.platforms/1.1.0 \
+	microsoft.netframework.referenceassemblies.net462/1.0.3 \
+	microsoft.netframework.referenceassemblies.net472/1.0.3 \
+	microsoft.netframework.referenceassemblies/1.0.3 \
+	netstandard.library.ref/2.1.0 \
+	netstandard.library/2.0.3 \
+	staticcs/0.2.0 \
+	stylecop.analyzers.unstable/1.2.0.556 \
+	stylecop.analyzers/1.2.0-beta.556 \
+	system.buffers/4.5.1 \
+	system.buffers/4.6.0 \
+	system.buffers/4.6.1 \
+	system.collections.immutable/11.0.0 \
+	system.collections.immutable/5.0.0 \
+	system.collections.immutable/6.0.0 \
+	system.collections.immutable/8.0.0 \
+	system.collections.immutable/9.0.0 \
+	system.componentmodel.annotations/5.0.0 \
+	system.composition.attributedmodel/1.0.31 \
+	system.composition.attributedmodel/6.0.0 \
+	system.composition.attributedmodel/9.0.0 \
+	system.composition.convention/1.0.31 \
+	system.composition.convention/6.0.0 \
+	system.composition.convention/9.0.0 \
+	system.composition.hosting/1.0.31 \
+	system.composition.hosting/6.0.0 \
+	system.composition.hosting/9.0.0 \
+	system.composition.runtime/1.0.31 \
+	system.composition.runtime/6.0.0 \
+	system.composition.runtime/9.0.0 \
+	system.composition.typedparts/1.0.31 \
+	system.composition.typedparts/6.0.0 \
+	system.composition.typedparts/9.0.0 \
+	system.composition/1.0.31 \
+	system.composition/6.0.0 \
+	system.composition/9.0.0 \
+	system.diagnostics.diagnosticsource/11.0.0 \
+	system.formats.asn1/11.0.0 \
+	system.io.pipelines/11.0.0 \
+	system.io.pipelines/5.0.1 \
+	system.io.pipelines/6.0.3 \
+	system.io.pipelines/9.0.0 \
+	system.linq.asyncenumerable/11.0.0 \
+	system.memory/4.5.4 \
+	system.memory/4.5.5 \
+	system.memory/4.6.0 \
+	system.memory/4.6.3 \
+	system.net.http.json/11.0.0 \
+	system.net.serversentevents/11.0.0 \
+	system.numerics.vectors/4.4.0 \
+	system.numerics.vectors/4.5.0 \
+	system.numerics.vectors/4.6.0 \
+	system.numerics.vectors/4.6.1 \
+	system.objectmodel/4.3.0 \
+	system.reflection.metadata/11.0.0 \
+	system.reflection.metadata/5.0.0 \
+	system.reflection.metadata/8.0.0 \
+	system.reflection.metadata/9.0.0 \
+	system.reflection.metadataloadcontext/8.0.0 \
+	system.runtime.compilerservices.unsafe/4.5.2 \
+	system.runtime.compilerservices.unsafe/4.5.3 \
+	system.runtime.compilerservices.unsafe/5.0.0 \
+	system.runtime.compilerservices.unsafe/6.0.0 \
+	system.runtime.compilerservices.unsafe/6.1.0 \
+	system.runtime.compilerservices.unsafe/6.1.2 \
+	system.runtime.serialization.formatters/11.0.0 \
+	system.security.accesscontrol/6.0.0 \
+	system.security.principal.windows/5.0.0 \
+	system.text.encoding.codepages/11.0.0 \
+	system.text.encoding.codepages/4.5.1 \
+	system.text.encoding.codepages/6.0.0 \
+	system.text.encoding.codepages/8.0.0 \
+	system.text.encodings.web/11.0.0 \
+	system.text.json/11.0.0 \
+	system.threading.accesscontrol/11.0.0 \
+	system.threading.channels/11.0.0 \
+	system.threading.channels/8.0.0 \
+	system.threading.tasks.dataflow/11.0.0 \
+	system.threading.tasks.extensions/4.5.4 \
+	system.threading.tasks.extensions/4.6.0 \
+	system.threading.tasks.extensions/4.6.3 \
+	system.valuetuple/4.6.2
+
+# Packages that are only available from the .NET build feeds
+DOTNET_RUNTIME_SRC_NUGET_DOTNET_ENG = \
+	microsoft.dotnet.arcade.sdk/11.0.0-beta.26565.102 \
+	microsoft.dotnet.build.tasks.filecatalog/11.0.0-beta.26565.102 \
+	microsoft.dotnet.build.tasks.installers/11.0.0-beta.26565.102 \
+	microsoft.dotnet.build.tasks.packaging/11.0.0-beta.26565.102 \
+	microsoft.dotnet.build.tasks.targetframework/11.0.0-beta.26565.102 \
+	microsoft.dotnet.build.tasks.templating/11.0.0-beta.26565.102 \
+	microsoft.dotnet.codeanalysis/11.0.0-beta.26565.102 \
+	microsoft.dotnet.genapi/11.0.0-beta.26565.102 \
+	microsoft.dotnet.genfacades/11.0.0-beta.26565.102 \
+	microsoft.dotnet.sharedframework.sdk/11.0.0-beta.26565.102 \
+	microsoft.dotnet.xlifftasks/11.0.0-beta.26565.102 \
+	microsoft.wix/6.0.3-dotnet.6 \
+	microsoft.wixtoolset.bal.wixext/6.0.3-dotnet.6 \
+	microsoft.wixtoolset.dependency.wixext/6.0.3-dotnet.6 \
+	microsoft.wixtoolset.heat/6.0.3-dotnet.6 \
+	microsoft.wixtoolset.ui.wixext/6.0.3-dotnet.6 \
+	microsoft.wixtoolset.util.wixext/6.0.3-dotnet.6
+DOTNET_RUNTIME_SRC_NUGET_DOTNET_LIBRARIES_TRANSPORT = \
+	microsoft.private.intellisense/10.0.0-preview-20251006.1
+DOTNET_RUNTIME_SRC_NUGET_DOTNET_TOOLS = \
+	microsoft.codeanalysis.analyzers/5.12.0-1.26565.102 \
+	microsoft.codeanalysis.bannedapianalyzers/5.12.0-1.26565.102 \
+	microsoft.codeanalysis.common/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.csharp.codestyle/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.csharp.workspaces/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.csharp/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.visualbasic.workspaces/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.visualbasic/5.0.0-2.26070.104 \
+	microsoft.codeanalysis.workspaces.common/5.0.0-2.26070.104 \
+	microsoft.codeanalysis/5.0.0-2.26070.104 \
+	microsoft.net.compilers.toolset/5.12.0-1.26565.102
+DOTNET_RUNTIME_SRC_NUGET_DOTNET11 = \
+	microsoft.codeanalysis.netanalyzers/11.0.101 \
+	microsoft.diasymreader.native/18.9.1-beta1.26515.1 \
+	microsoft.dotnet.apicompat.task/11.0.101
+DOTNET_RUNTIME_SRC_NUGET_DOTNET11_TRANSPORT = \
+	microsoft.dotnet.cecil/0.11.5-preview.26565.102 \
+	optimization.linux-x64.mibc.runtime/1.0.0-prerelease.26527.2
+
+# $(1): feed base URL, $(2): packages, as name/version
+DOTNET_RUNTIME_SRC_NUGET_URLS = \
+	$(foreach p,$(2),$(1)/$(p)/$(subst /,.,$(p)).nupkg)
+
+DOTNET_RUNTIME_SRC_DNCENG = https://pkgs.dev.azure.com/dnceng/public/_packaging
+
+DOTNET_RUNTIME_SRC_EXTRA_DOWNLOADS = \
+	$(call DOTNET_RUNTIME_SRC_NUGET_URLS,https://api.nuget.org/v3-flatcontainer,$(DOTNET_RUNTIME_SRC_NUGET_PACKAGES)) \
+	$(foreach f,dotnet-eng dotnet-libraries-transport dotnet-tools dotnet11 dotnet11-transport,\
+		$(call DOTNET_RUNTIME_SRC_NUGET_URLS,$(DOTNET_RUNTIME_SRC_DNCENG)/$(f)/nuget/v3/flat2,$(DOTNET_RUNTIME_SRC_NUGET_$(call UPPERCASE,$(f)))))
+
+endif # BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
+
+# The tools are looked up from the compiler target tuple, that the
+# Buildroot toolchain file doesn't set. tryrun.cmake provides the
+# results of the checks that can't be run when cross-compiling.
+DOTNET_RUNTIME_SRC_CMAKE_ENV = \
+	PATH=$(BR_PATH) \
+	CLR_AR="$(TARGET_AR)" \
+	CLR_NM="$(TARGET_NM)" \
+	CLR_RANLIB="$(TARGET_RANLIB)" \
+	CLR_STRINGS="$(TARGET_CROSS)strings" \
+	CLR_OBJDUMP="$(TARGET_OBJDUMP)" \
+	CLR_READELF="$(TARGET_READELF)" \
+	CLR_OBJCOPY="$(TARGET_OBJCOPY)" \
+	TARGET_BUILD_ARCH=$(DOTNET_ARCH) \
+	ROOTFS_DIR=$(STAGING_DIR)
+
+# The hosts report and use the OS part of the RID as their own RID (the
+# fallback OS), like the dotnet/runtime build scripts do.
+DOTNET_RUNTIME_SRC_CMAKE_OPTS = \
+	-C $(@D)/eng/native/tryrun.cmake \
+	-DCMAKE_TOOLCHAIN_FILE=$(HOST_DIR)/share/buildroot/toolchainfile.cmake \
+	-DCMAKE_COLOR_MAKEFILE=OFF \
+	-DCLR_CMAKE_PGO_INSTRUMENT=0 \
+	-DCLR_CMAKE_PGO_OPTIMIZE=0 \
+	-DFEATURE_DISTRO_AGNOSTIC_SSL=0 \
+	-DCLI_CMAKE_PKG_RID=$(DOTNET_RID) \
+	-DCLI_CMAKE_FALLBACK_OS=$(DOTNET_OS) \
+	-DCLI_CMAKE_COMMIT_HASH=N/A
+
+ifeq ($(BR2_arm),y)
+# CLR_ARM_FPU_CAPABILITY is 0x7 with 32 double-precision registers,
+# 0x3 with only 16 of them.
+ifeq ($(BR2_ARM_FPU_VFPV3D16)$(BR2_ARM_FPU_VFPV4D16),y)
+DOTNET_RUNTIME_SRC_CMAKE_OPTS += -DCLR_ARM_FPU_CAPABILITY=0x3
+else
+DOTNET_RUNTIME_SRC_CMAKE_OPTS += -DCLR_ARM_FPU_CAPABILITY=0x7
+endif
+DOTNET_RUNTIME_SRC_CMAKE_OPTS += \
+	-DCLR_ARM_FPU_TYPE=$(call qstrip,$(BR2_GCC_TARGET_FPU))
+endif
+
+# Options that build.sh and the MSBuild scripts normally set:
+# - the JIT related features (tiered compilation, ReJIT, PGO) are only
+#   enabled with FEATURE_DYNAMIC_CODE_COMPILED, that the MSBuild scripts
+#   set by default
+# - the static apphost is linked with $<LINK_LIBRARY:WHOLE_ARCHIVE>.
+#   CMake only defines WHOLE_ARCHIVE when it can identify the linker,
+#   which it can't do from the "gcc -v" output of all the toolchains
+#   (only collect2 is shown), so define it like
+#   eng/native/configurecompiler.cmake does for Haiku.
+DOTNET_RUNTIME_SRC_CMAKE_OPTS += \
+	-DFEATURE_DYNAMIC_CODE_COMPILED=1 \
+	-DCMAKE_LINK_LIBRARY_USING_WHOLE_ARCHIVE="LINKER:--push-state,--whole-archive;<LINK_ITEM>;LINKER:--pop-state" \
+	-DCMAKE_LINK_LIBRARY_USING_WHOLE_ARCHIVE_SUPPORTED=TRUE \
+	-DCMAKE_LINK_LIBRARY_WHOLE_ARCHIVE_ATTRIBUTES="LIBRARY_TYPE=STATIC;DEDUPLICATION=YES;OVERRIDE=DEFAULT"
+
+# Some unused template code doesn't build with gcc >= 14
+ifeq ($(BR2_TOOLCHAIN_GCC_AT_LEAST_14),y)
+DOTNET_RUNTIME_SRC_CMAKE_OPTS += -DCMAKE_CXX_FLAGS="$(TARGET_CXXFLAGS) -Wno-template-body"
+endif
+
+# The version files are normally generated with MSBuild. Generate them
+# like build.sh does when MSBuild is not available, but with the real
+# version, that the hosts report and use.
+DOTNET_RUNTIME_SRC_VERSION_LIST = $(subst ., ,$(DOTNET_RUNTIME_SRC_VERSION))
+DOTNET_RUNTIME_SRC_VERSION_MAJOR = $(word 1,$(DOTNET_RUNTIME_SRC_VERSION_LIST))
+DOTNET_RUNTIME_SRC_VERSION_MINOR = $(word 2,$(DOTNET_RUNTIME_SRC_VERSION_LIST))
+DOTNET_RUNTIME_SRC_VERSION_PATCH = $(word 3,$(DOTNET_RUNTIME_SRC_VERSION_LIST))
+
+# $(1): runtime_version.h path
+define DOTNET_RUNTIME_SRC_RUNTIME_VERSION_H
+	printf '#define %s %s\n' \
+		RuntimeAssemblyMajorVersion $(DOTNET_RUNTIME_SRC_VERSION_MAJOR) \
+		RuntimeAssemblyMinorVersion $(DOTNET_RUNTIME_SRC_VERSION_MINOR) \
+		RuntimeFileMajorVersion $(DOTNET_RUNTIME_SRC_VERSION_MAJOR) \
+		RuntimeFileMinorVersion $(DOTNET_RUNTIME_SRC_VERSION_MINOR) \
+		RuntimeFileBuildVersion $(DOTNET_RUNTIME_SRC_VERSION_PATCH) \
+		RuntimeFileRevisionVersion 0 \
+		RuntimeProductMajorVersion $(DOTNET_RUNTIME_SRC_VERSION_MAJOR) \
+		RuntimeProductMinorVersion $(DOTNET_RUNTIME_SRC_VERSION_MINOR) \
+		RuntimeProductPatchVersion $(DOTNET_RUNTIME_SRC_VERSION_PATCH) \
+		RuntimeProductVersion $(DOTNET_RUNTIME_SRC_VERSION) \
+		> $(1)
+endef
+
+define DOTNET_RUNTIME_SRC_VERSION_FILES
+	mkdir -p $(@D)/artifacts/obj
+	cd $(@D) && $(SHELL) ./eng/native/version/copy_version_files.sh
+	$(call DOTNET_RUNTIME_SRC_RUNTIME_VERSION_H,$(@D)/artifacts/obj/runtime_version.h)
+endef
+DOTNET_RUNTIME_SRC_PRE_CONFIGURE_HOOKS += DOTNET_RUNTIME_SRC_VERSION_FILES
+
+# $(1): component name, $(2): CMake source directory
+define DOTNET_RUNTIME_SRC_CMAKE_CONFIGURE
+	mkdir -p $(@D)/buildroot-build/$(1)
+	cd $(@D)/buildroot-build/$(1) && rm -f CMakeCache.txt && \
+		$(DOTNET_RUNTIME_SRC_CMAKE_ENV) $(BR2_CMAKE) $(@D)/$(2) \
+		$(DOTNET_RUNTIME_SRC_CMAKE_OPTS) \
+		-DCMAKE_INSTALL_PREFIX=$(@D)/buildroot-install/$(1)
+endef
+
+define DOTNET_RUNTIME_SRC_CONFIGURE_CMDS
+	$(call DOTNET_RUNTIME_SRC_CMAKE_CONFIGURE,coreclr,src/coreclr)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_CONFIGURE,libs,src/native/libs)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_CONFIGURE,corehost,src/native/corehost)
+endef
+
+# $(1): component name, $(2): CMake targets
+define DOTNET_RUNTIME_SRC_CMAKE_BUILD
+	$(DOTNET_RUNTIME_SRC_CMAKE_ENV) $(BR2_CMAKE) \
+		--build $(@D)/buildroot-build/$(1) -j$(PARALLEL_JOBS) \
+		$(if $(2),--target $(2))
+endef
+
+# $(1): component name, $(2): CMake install components
+define DOTNET_RUNTIME_SRC_CMAKE_INSTALL
+	$(if $(2),$(foreach c,$(2),\
+		$(BR2_CMAKE) --install $(@D)/buildroot-build/$(1) --component $(c)$(sep)),\
+		$(BR2_CMAKE) --install $(@D)/buildroot-build/$(1))
+endef
+
+define DOTNET_RUNTIME_SRC_BUILD_CMDS
+	$(call DOTNET_RUNTIME_SRC_CMAKE_BUILD,coreclr,runtime)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_INSTALL,coreclr,jit runtime debug)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_BUILD,libs)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_INSTALL,libs)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_BUILD,corehost)
+	$(call DOTNET_RUNTIME_SRC_CMAKE_INSTALL,corehost)
+	$(DOTNET_RUNTIME_SRC_BUILD_MANAGED)
+endef
+
+ifeq ($(DOTNET_RUNTIME_SRC_MANAGED_FROM_SOURCE),YES)
+
+# Use the host .NET SDK, and only the NuGet packages downloaded by
+# Buildroot: restoring any other package fails. The .NET tools of the
+# repository are only used by the tests.
+define DOTNET_RUNTIME_SRC_CONFIGURE_MANAGED
+	$(SED) 's/"\(version\|dotnet\)": "[^"]*"/"\1": "$(DOTNET_SDK_VERSION)"/' \
+		$(@D)/global.json
+	rm -rf $(@D)/buildroot-nuget $(@D)/.config/dotnet-tools.json
+	mkdir -p $(@D)/buildroot-nuget
+	cp $(foreach u,$(filter %.nupkg,$(DOTNET_RUNTIME_SRC_EXTRA_DOWNLOADS)),\
+		$(DOTNET_RUNTIME_SRC_DL_DIR)/$(notdir $(u))) \
+		$(@D)/buildroot-nuget/
+	printf '%s\n' \
+		'<?xml version="1.0" encoding="utf-8"?>' \
+		'<configuration>' \
+		'<packageSources>' \
+		'<clear />' \
+		'<add key="buildroot" value="$(@D)/buildroot-nuget" />' \
+		'</packageSources>' \
+		'</configuration>' \
+		> $(@D)/NuGet.config
+endef
+DOTNET_RUNTIME_SRC_POST_CONFIGURE_HOOKS += DOTNET_RUNTIME_SRC_CONFIGURE_MANAGED
+
+# The directories where the build scripts of dotnet/runtime install,
+# and look for, the native binaries
+DOTNET_RUNTIME_SRC_TFM = \
+	net$(DOTNET_RUNTIME_SRC_VERSION_MAJOR).$(DOTNET_RUNTIME_SRC_VERSION_MINOR)
+DOTNET_RUNTIME_SRC_ARTIFACTS_CORECLR = \
+	$(@D)/artifacts/bin/coreclr/linux.$(DOTNET_ARCH).Release
+DOTNET_RUNTIME_SRC_ARTIFACTS_LIBS = \
+	$(@D)/artifacts/bin/native/$(DOTNET_RUNTIME_SRC_TFM)-linux-Release-$(DOTNET_ARCH)
+DOTNET_RUNTIME_SRC_ARTIFACTS_COREHOST = \
+	$(@D)/artifacts/bin/$(DOTNET_RID).Release
+
+# - DotNetFinalVersionKind, OfficialBuildId: use the release version,
+#   without suffix, and the file versions of the official binaries
+# - EnableSourceLink, EnableSourceControlManagerQueries: the source is
+#   not a Git repository
+# - NuGetAudit: needs the network
+# - PublishReadyToRun: precompiling the managed libraries needs the
+#   CoreCLR JIT built for the host
+# - warnAsError, TreatWarningsAsErrors: without ICU, the host SDK warns
+#   about the localized resources of the NuGet packages
+DOTNET_RUNTIME_SRC_DOTNET_BUILD = \
+	cd $(@D) && $(HOST_DOTNET_SDK_BIN_ENV) \
+		DOTNET_INSTALL_DIR=$(HOST_DIR)/share/dotnet-sdk \
+		DOTNET_CLI_HOME=$(@D)/buildroot-home \
+		NUGET_PACKAGES=$(@D)/buildroot-packages \
+		./build.sh \
+		-arch $(DOTNET_ARCH) \
+		-os $(DOTNET_OS) \
+		-c Release \
+		-nodeReuse false \
+		-warnAsError false \
+		-maxcpucount:$(PARALLEL_JOBS) \
+		-p:DotNetFinalVersionKind=release \
+		-p:EnableSourceControlManagerQueries=false \
+		-p:EnableSourceLink=false \
+		-p:IncludeSymbols=false \
+		-p:NuGetAudit=false \
+		-p:OfficialBuildId=$(DOTNET_RUNTIME_SRC_BUILD_ID) \
+		-p:PublishReadyToRun=false \
+		-p:TreatWarningsAsErrors=false
+
+# Build System.Private.CoreLib and the managed libraries of the shared
+# framework, then the runtime pack, that puts them together with the
+# native binaries and generates the metadata files. The interpreter is
+# not part of the release builds of the runtime.
+define DOTNET_RUNTIME_SRC_BUILD_MANAGED
+	mkdir -p $(DOTNET_RUNTIME_SRC_ARTIFACTS_CORECLR) \
+		$(DOTNET_RUNTIME_SRC_ARTIFACTS_LIBS) \
+		$(DOTNET_RUNTIME_SRC_ARTIFACTS_COREHOST)
+	cp -a $(@D)/buildroot-install/coreclr/. $(DOTNET_RUNTIME_SRC_ARTIFACTS_CORECLR)/
+	rm -f $(DOTNET_RUNTIME_SRC_ARTIFACTS_CORECLR)/sharedFramework/libclrinterpreter.so*
+	cp -a $(@D)/buildroot-install/libs/. $(DOTNET_RUNTIME_SRC_ARTIFACTS_LIBS)/
+	cp -a $(@D)/buildroot-install/corehost/. $(DOTNET_RUNTIME_SRC_ARTIFACTS_COREHOST)/
+	$(DOTNET_RUNTIME_SRC_DOTNET_BUILD) -s clr.corelib+libs.sfx
+	$(DOTNET_RUNTIME_SRC_DOTNET_BUILD) -projects \
+		$(@D)/src/installer/pkg/sfx/Microsoft.NETCore.App/Microsoft.NETCore.App.Runtime.CoreCLR.sfxproj
+endef
+
+DOTNET_RUNTIME_SRC_RUNTIME_PACK = \
+	$(@D)/artifacts/packages/Release/Shipping/Microsoft.NETCore.App.Runtime.$(DOTNET_RID).$(DOTNET_RUNTIME_SRC_VERSION).nupkg
+
+# The runtime pack is needed to build other shared frameworks for the
+# target, like aspnetcore-runtime-src does.
+DOTNET_RUNTIME_SRC_INSTALL_STAGING = YES
+define DOTNET_RUNTIME_SRC_INSTALL_STAGING_CMDS
+	$(INSTALL) -D -m 0644 -t $(STAGING_DIR)/usr/share/dotnet/nuget \
+		$(DOTNET_RUNTIME_SRC_RUNTIME_PACK)
+endef
+
+# /usr/share/dotnet is the default install location, where both the
+# dotnet host and the application hosts find the runtime. The same
+# files as the ones of the official runtime tarballs are installed.
+define DOTNET_RUNTIME_SRC_INSTALL_TARGET_CMDS
+	rm -rf $(@D)/buildroot-pack
+	$(UNZIP) -q $(DOTNET_RUNTIME_SRC_RUNTIME_PACK) \
+		'runtimes/$(DOTNET_RID)/lib/*.dll' \
+		'runtimes/$(DOTNET_RID)/lib/*.json' \
+		'runtimes/$(DOTNET_RID)/native/*' \
+		-d $(@D)/buildroot-pack
+	mkdir -p $(TARGET_DIR)/usr/bin \
+		$(TARGET_DIR)/usr/share/dotnet/host/fxr/$(DOTNET_RUNTIME_SRC_VERSION) \
+		$(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)
+	$(INSTALL) -m 0755 $(@D)/buildroot-install/corehost/corehost/dotnet \
+		$(TARGET_DIR)/usr/share/dotnet/dotnet
+	$(INSTALL) -m 0644 \
+		$(@D)/buildroot-pack/runtimes/$(DOTNET_RID)/lib/$(DOTNET_RUNTIME_SRC_TFM)/* \
+		$(@D)/artifacts/obj/coreclr-pack/Release/$(DOTNET_RUNTIME_SRC_TFM)/$(DOTNET_RID)/.version \
+		$(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)/
+	$(INSTALL) -m 0755 $(@D)/buildroot-pack/runtimes/$(DOTNET_RID)/native/* \
+		$(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)/
+	mv $(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)/libhostfxr.so \
+		$(TARGET_DIR)/usr/share/dotnet/host/fxr/$(DOTNET_RUNTIME_SRC_VERSION)/
+	rm -f $(addprefix $(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)/,$(DOTNET_RUNTIME_REMOVED_FILES))
+	ln -sf ../share/dotnet/dotnet $(TARGET_DIR)/usr/bin/dotnet
+endef
+
+else # DOTNET_RUNTIME_SRC_MANAGED_FROM_SOURCE
+
+DOTNET_RUNTIME_SRC_INSTALL_DIRS = \
+	$(@D)/buildroot-install/coreclr/sharedFramework \
+	$(@D)/buildroot-install/libs \
+	$(@D)/buildroot-install/corehost/corehost
+
+# /usr/share/dotnet is the default install location, where both the
+# dotnet host and the application hosts find the runtime. Only the
+# managed libraries and the metadata files are kept from the official
+# runtime tarball: each of its native binaries is replaced by the one
+# built from source, so that the same set of files is installed.
+define DOTNET_RUNTIME_SRC_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/usr/share/dotnet $(TARGET_DIR)/usr/bin
+	$(call suitable-extractor,$(DOTNET_RUNTIME_SRC_MANAGED_SOURCE)) \
+		$(DOTNET_RUNTIME_SRC_DL_DIR)/$(DOTNET_RUNTIME_SRC_MANAGED_SOURCE) | \
+		$(TAR) -C $(TARGET_DIR)/usr/share/dotnet $(TAR_OPTIONS) - \
+		./dotnet ./host ./shared
+	rm -f $(addprefix $(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_SRC_VERSION)/,$(DOTNET_RUNTIME_REMOVED_FILES))
+	cd $(TARGET_DIR)/usr/share/dotnet && \
+	for f in dotnet $$(find host shared -type f \
+		\( -name '*.so' -o -name createdump \)); do \
+		src=$$(for d in $(DOTNET_RUNTIME_SRC_INSTALL_DIRS); do \
+			ls $$d/$${f##*/} 2>/dev/null; done | head -n 1); \
+		if [ -z "$$src" ]; then \
+			echo "$${f} was not built" >&2; exit 1; \
+		fi; \
+		$(INSTALL) -m 0755 $$src $$f || exit 1; \
+	done
+	ln -sf ../share/dotnet/dotnet $(TARGET_DIR)/usr/bin/dotnet
+endef
+
+endif # DOTNET_RUNTIME_SRC_MANAGED_FROM_SOURCE
+
+$(eval $(generic-package))
diff --git a/package/dotnet/dotnet-runtime/Config.in b/package/dotnet/dotnet-runtime/Config.in
index c79c47f5c4..3ecffe6af5 100644
--- a/package/dotnet/dotnet-runtime/Config.in
+++ b/package/dotnet/dotnet-runtime/Config.in
@@ -1,7 +1,9 @@
-config BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+# Architectures with official binaries
+config BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
 	bool
 	default y if BR2_aarch64
-	# The official ARM binaries are built for ARMv7-A with the
+	# The official ARM binaries, whose managed libraries are also
+	# used when building from source, are built for ARMv7-A with the
 	# hard-float ABI. The CoreCLR JIT also needs at least a VFPv3-D16
 	# FPU.
 	default y if BR2_arm && BR2_ARM_EABIHF && \
@@ -11,11 +13,28 @@ config BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
 		BR2_ARM_FPU_NEON || BR2_ARM_FPU_NEON_VFPV4 || \
 		BR2_ARM_FPU_FP_ARMV8 || BR2_ARM_FPU_NEON_FP_ARMV8)
 	default y if BR2_x86_64
+
+config BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	bool
+	default y if BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
+	# Without official binaries, only built from source, with the
+	# host .NET SDK for the managed libraries. The runtime is built
+	# for, and its JIT generates code for, LA64 with a 64-bit FPU and
+	# RV64GC.
+	default y if BR2_loongarch64 && BR2_LOONGARCH_ABI_LP64D && \
+		BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
+	default y if BR2_RISCV_64 && BR2_RISCV_ISA_RVM && \
+		BR2_RISCV_ISA_RVA && BR2_RISCV_ISA_RVD && \
+		BR2_RISCV_ISA_RVC && BR2_RISCV_ABI_LP64D && \
+		BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
 	depends on BR2_USE_MMU # fork()
 
 config BR2_PACKAGE_DOTNET_RUNTIME
 	bool "dotnet-runtime"
 	depends on BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	# Only built from source without official binaries
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS || \
+		(BR2_TOOLCHAIN_GCC_AT_LEAST_8 && BR2_HOST_GCC_AT_LEAST_7)
 	depends on !BR2_TOOLCHAIN_USES_UCLIBC
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on !BR2_STATIC_LIBS
@@ -35,11 +54,41 @@ config BR2_PACKAGE_DOTNET_RUNTIME
 
 if BR2_PACKAGE_DOTNET_RUNTIME
 
-# The pre-built runtime provided by Microsoft is the only provider
+choice
+	prompt "dotnet-runtime variant"
+	help
+	  Select the .NET runtime provider.
+
 config BR2_PACKAGE_DOTNET_RUNTIME_BIN
-	bool
-	default y
+	bool "pre-built"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
 	select BR2_PACKAGE_HAS_DOTNET_RUNTIME
+	help
+	  Install the pre-built .NET runtime provided by Microsoft.
+
+config BR2_PACKAGE_DOTNET_RUNTIME_SRC
+	bool "built from source"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # aarch64 FPU assembly
+	depends on BR2_HOST_GCC_AT_LEAST_7 # icu
+	select BR2_HOST_CMAKE_AT_LEAST_3_26
+	select BR2_PACKAGE_HAS_DOTNET_RUNTIME
+	select BR2_PACKAGE_DOTNET_RUNTIME_ICU
+	select BR2_PACKAGE_DOTNET_RUNTIME_KRB5
+	select BR2_PACKAGE_DOTNET_RUNTIME_OPENSSL
+	select BR2_PACKAGE_LTTNG_LIBUST # needed to build
+	help
+	  Build the native parts of the .NET runtime (CoreCLR, the
+	  native libraries and the hosts) from source. The managed
+	  libraries, that need a .NET SDK to be built, are taken from
+	  the official runtime release.
+
+	  ICU, OpenSSL and Kerberos are needed to build the native
+	  libraries, so their support is always enabled.
+
+comment "built from source needs a toolchain w/ gcc >= 8, host gcc >= 7"
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_8 || !BR2_HOST_GCC_AT_LEAST_7
+
+endchoice
 
 config BR2_PACKAGE_DOTNET_RUNTIME_ICU
 	bool "ICU support"
@@ -83,12 +132,33 @@ config BR2_PACKAGE_DOTNET_RUNTIME_KRB5
 	  NTLM authentication also needs the gss-ntlmssp plugin, which
 	  is not available in Buildroot.
 
+config BR2_PACKAGE_DOTNET_RUNTIME_LTTNG
+	bool "LTTng tracing support"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_SRC
+	help
+	  Install the LTTng tracing provider of the runtime
+	  (libcoreclrtraceptprovider.so), to trace the events of the
+	  runtime with LTTng.
+
+	  When it is installed, every .NET application loads
+	  lttng-libust at startup, which starts two threads that wait
+	  for a LTTng session daemon, even when nothing is traced. So
+	  only enable it if you need it.
+
+	  The provider of the pre-built runtime can't be used: the one
+	  for glibc is linked against liblttng-ust.so.0, which is older
+	  than the lttng-libust of Buildroot.
+
+comment "LTTng tracing support needs the variant built from source"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN
+
 config BR2_PACKAGE_HAS_DOTNET_RUNTIME
 	bool
 
 config BR2_PACKAGE_PROVIDES_DOTNET_RUNTIME
 	string
 	default "dotnet-runtime-bin" if BR2_PACKAGE_DOTNET_RUNTIME_BIN
+	default "dotnet-runtime-src" if BR2_PACKAGE_DOTNET_RUNTIME_SRC
 
 endif
 
@@ -96,3 +166,8 @@ comment "dotnet-runtime needs a glibc or musl toolchain w/ C++, dynamic library"
 	depends on BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
 	depends on BR2_TOOLCHAIN_USES_UCLIBC || !BR2_INSTALL_LIBSTDCPP || \
 		BR2_STATIC_LIBS
+
+comment "dotnet-runtime needs a toolchain w/ gcc >= 8, host gcc >= 7"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	depends on !BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_8 || !BR2_HOST_GCC_AT_LEAST_7
diff --git a/package/dotnet/dotnet-runtime/dotnet-runtime.mk b/package/dotnet/dotnet-runtime/dotnet-runtime.mk
index 84aa88259b..89f1e1d87d 100644
--- a/package/dotnet/dotnet-runtime/dotnet-runtime.mk
+++ b/package/dotnet/dotnet-runtime/dotnet-runtime.mk
@@ -16,9 +16,10 @@ DOTNET_RUNTIME_REMOVED_FILES += \
 	libmscordbi.so
 endif
 
-# libcoreclrtraceptprovider.so is only used for LTTng tracing and the
-# runtime doesn't need it: don't install it, so that lttng-libust, that
-# it is linked against, is not needed.
+# libcoreclrtraceptprovider.so is only used for LTTng tracing. When it
+# is installed, every application loads lttng-libust at startup.
+ifneq ($(BR2_PACKAGE_DOTNET_RUNTIME_LTTNG),y)
 DOTNET_RUNTIME_REMOVED_FILES += libcoreclrtraceptprovider.so
+endif
 
 $(eval $(virtual-package))
diff --git a/package/dotnet/dotnet.mk b/package/dotnet/dotnet.mk
index 7b4f422ff8..1d2ff404bc 100644
--- a/package/dotnet/dotnet.mk
+++ b/package/dotnet/dotnet.mk
@@ -23,6 +23,10 @@ ifeq ($(BR2_aarch64),y)
 DOTNET_ARCH = arm64
 else ifeq ($(BR2_arm),y)
 DOTNET_ARCH = arm
+else ifeq ($(BR2_loongarch64),y)
+DOTNET_ARCH = loongarch64
+else ifeq ($(BR2_riscv),y)
+DOTNET_ARCH = riscv64
 else ifeq ($(BR2_x86_64),y)
 DOTNET_ARCH = x64
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
