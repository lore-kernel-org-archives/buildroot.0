Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB06606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SxlWP/cM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ET2DK+P0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BE314056B;
	Sun, 27 Dec 2026 14:08:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WOq4azqR1iaV; Sun, 27 Dec 2026 14:08:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 30A2040572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380501;
	b=Tvi+1uSfhavIlT/u4452UVL8QqBbZtbCFNCg3RPmAE+1m1bIjSodIDv4JMuVf4g8FDQS
	 4q0sQm/SWCTuhEyv1RAIpd3oDoRol8DjXqIGT98qwVJMAvhrosTgntnubVOsLNXCur4h8
	 Gfw85eFQHzOqDneXmU4JIr1o5c8CRSkGA/QqZcrvOzcgj4tjpIlPHJlBnC6wiixJswlrL
	 F9SrP2DCTJ6uh+VhWTt9vWwpTKxQCtx/wdwvIJB5OAUQtNnpVWc5nbe2K1tyLYQYIN9ss
	 9YmA3kWSvmAqHTrG1BAJY4lfsWh4Ym0Z0NlJ4DOrg84qkHZIB91LEeTklkRX3+62WQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380501;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8myve5oo90GzxT/xgBbho6WbowWC2RRnXub6Lsmb79g=;
	b=Ovjs/M1jpg/fB184uhLWqGsExGqelesOSYgEQudGoIKLuYPeTz+r7stXOEy2dQKWJLDE
	 MSfhXCVbKozfiddUYDtliBvzTeBuRzsezmF5X8Yo26ZwVBTxYNP8ZocMLzR1QW8pDCG2U
	 OU4GD11KGHU24dd6mDOm+kzVCFSzSKqTHGdXb1hNTZxwBkrLNtMpVAYMzQdexKh79Se2i
	 o8Z1nWAFvZ50SNZgcFm1VUh+VIix/luOffbuDffaDpViu5m8V1Y/eVLe3CdzYtVS+9Dp6
	 dx+Hh/GLpiY1UwcFj4Sb4iSA2ODYtS+pLLuGZ/97eKpSxJNkQ7qahsMEToNWrjXfciw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380501;
	bh=8myve5oo90GzxT/xgBbho6WbowWC2RRnXub6Lsmb79g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SxlWP/cMRJ+vrYhQz0DfubyVDe4wd+ja8ZPcB7Ukr1AVK4puAsVJBCcqOT2iZlKmy
	 lV5/szVllguEOdeP0PecvOx85CrrmwGfFGChMafm9rF6jOXCIsl/pejJyKNAsL0dQ+
	 BKkwkQ/oBNJXfxNG/NyKG+iYlVLkQV7M5O9WWTdq/vdIpz6hRJWa+6tQb5mn/Vvxf1
	 GOwC9G4CwuLsA+pE7Fe8PsRLjsE4pYZU4Db859m4h1vMgZKx26/sMYsbhl4bsB0H7W
	 rG/uKR3ETy1K/BY0BvhWSS7NTTryvHBZKWeJYhJR8LX0J9c8EJzkA1jfAkSk0T8f9C
	 DUwvjmphqLNCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30A2040572;
	Sun, 27 Dec 2026 14:08:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 375F0A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3548B605A9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bi7z-D17BSG2 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F2B78605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ET2DK+P0
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F2B78605D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:16 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso32656395e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380495; x=1798985295;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bA1TacA8ob2Cfg0yXkYH4mn0x4mBVLPYEzqd7zMM7W4=;
 b=ET2DK+P01+2QQZ/PGSZjUcIYNwiDcj5TinhJxM8lEaLVi3Nu7s6frZS1PKl8rN7rbW
 jlDGVv5pJWJbQcCAbskDFrLzsDiPoC4xj7MrbFySYoWgzshMgrb+Wy3mQE2D+rE4funq
 Baiz8tS4jOVbPMGUeBYKxOyu/Y6MFFG3TcSeg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380495; x=1798985295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bA1TacA8ob2Cfg0yXkYH4mn0x4mBVLPYEzqd7zMM7W4=;
 b=27EqoMzuJ0U6De7DZK/ofspTVFEcDJT/TJMK/fgYf5Z1xgKFUQ7WlgLER6vT0AU/JS
 SvN2pVNZDlCZNwKhp4C8PlgvTj3mtCiFnZ06/lJF8vScds4sebriTVmmsNTLz+qsI5JX
 Ofk6nj0kzkXD7M69+avbT+b8huE9AcIunXIPIicGZRUypfZpFINDUAGQdqrFmBU+MD3/
 VEKJjKyV5RSZm3CXOBeNW43ij5LkOfxhWwLUIyRDZxRUtM/2oiGbBiGUEahMwt2N6pB7
 E38+xGcNpQPf+TPqRlWh/5PBIJcALxop6XNeyNw5l5ydLKAxmHPCK6Xop/8jsT4rsB02
 WAKQ==
X-Gm-Message-State: AB4q+uFaOBsy0cHoszzt4QlLVqEyvHz6BD8+r3nkOLOUfpusfngpeM5a
 Fwz+Dt7pUnv2IW6Gd3Egyqjhb9drVKg1E81L8YSCd8EqIgirnDqrc36sQVji02ybTafIAIFPz9L
 acyLJxi4=
X-Gm-Gg: AZFdTZc4vv+C+WSSWoKdliOFqI/Rx7RUcHiz+N1HEDclAffLZWKyFwZQXWtucmK+r//
 dsVoxo0h4GqlN56PyXXAN6f0kjV/4MofXXPh2KdcJ66rqqXdDegY+WkWdYwX7peu0fFPu8RyS/x
 IQiFgeom0JBUihbDv0thHzBK+q7GNtDIcpiP3VxGYyeNVW3OK2nHWi6uaNs2tmbIv7/olScsPqS
 0umydnGeQYV+MrYVn4b8b1a0UT8IyFRLJlExD7XnpXMTcZWO90vrMFhhFfx98t/enTKczOMoBOb
 IbXmq4q+Rm1eOBMaF6QhKxkY0vHDDL4nGISD7vaIZJ9JbeBg8qyG4cKyCwSTAIdLGFtuMiP4V0x
 CjbWRJtPFF14WqgrNdcEuZ2/kK5taVBOW7MIP041QNY0gLHoGnv83NeojfYKzuz3TOjf8BcA/EZ
 bwhnjW5Otwv0BXaoT34wHACTEvKNkRJ4uPuif+q63zbbcu2wTM9MRQUUBz5IRwdboDoLYI5T6ER
 m9UXYgd7s4E8JKYruAJgxJ9bsp3E/lgrIJUh6rdG5OwaK4lWW1VzzRjPn3kXmmNYdLADMVeYyL7
 Ka4wxfKWswOVr0rWpP+KRsJ8exPd/QUZBWH7ypOPxV4HG96JusTMLjxgRlzkDyBY83d3xTkaQNq
 G8BzUlKp33W1ZXkhN1CRKc+Y2ceKvyHFEqK/UIpAeb5RBLxRNJOh+E9hybCq9W0YGtJI8RQmGL1
 AMzc48K+2vffTWfw/M62Wx
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id
 5b1f17b1804b1-4bdcf85bcfamr220848715e9.3.1798380494907; 
 Sun, 27 Dec 2026 06:08:14 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:13 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:34 +0100
Message-ID: <20261227140751.651369-9-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 08/24] docs/manual: document shared state
 cache support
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document enabling sstate-cache, signature inputs, phase artifacts and
manifests, cross-output relocation, limitations, and debugging state
signature logs.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/advanced.adoc             |   2 +
 docs/manual/sstate-cache-support.adoc | 179 ++++++++++++++++++++++++++
 2 files changed, 181 insertions(+)
 create mode 100644 docs/manual/sstate-cache-support.adoc

diff --git a/docs/manual/advanced.adoc b/docs/manual/advanced.adoc
index 7f650e6689..f9f29a5918 100644
--- a/docs/manual/advanced.adoc
+++ b/docs/manual/advanced.adoc
@@ -9,6 +9,8 @@ include::using-buildroot-debugger.adoc[]
 
 include::ccache-support.adoc[]
 
+include::sstate-cache-support.adoc[]
+
 include::download-location.adoc[]
 
 include::package-make-target.adoc[]
diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
new file mode 100644
index 0000000000..41a9e14385
--- /dev/null
+++ b/docs/manual/sstate-cache-support.adoc
@@ -0,0 +1,179 @@
+// -*- mode:doc; -*-
+// vim: set syntax=asciidoc:
+
+[[sstate-cache]]
+==== Using shared state cache (sstate-cache) in Buildroot
+
+The Buildroot shared state cache (sstate-cache) caches the installation
+output of each package. On subsequent builds where the package inputs
+have not changed, the configure, build and install steps are skipped and
+the cached files are restored directly from compressed tarballs stored in
+the cache directory.
+
+When doing almost identical builds from scratch a number of times (for
+example on a CI server or when switching between branches), sstate-cache
+can dramatically speed up the build process.
+
+sstate-cache support is enabled with +Enable shared state cache (sstate)+
+in +Build options+. When enabled, Buildroot will:
+
+* Compute a deterministic state signature (SHA256) for each package,
+  based on its recipe, patches, extra referenced files, a targeted subset
+  of the Buildroot configuration, its source, and the state signatures of
+  all its recursive dependencies.
+* On the first build (cache miss): capture the files installed by the
+  package into the target, staging, host and images directories, along
+  with a completion manifest, and store them in the cache directory.
+* On subsequent builds with a matching signature (cache hit): verify the
+  manifest and artifact checksums, restore the cached files in parallel,
+  apply recorded deletions and relocate embedded paths where needed. The
+  configure, build and install steps are then skipped.
+
+The cache directory is configured with +BR2_SSTATE_CACHE_DIR+, which
+defaults to +$HOME/.buildroot-sstate-cache+. It is located outside of the
+Buildroot output directory so that it can be shared between builds using
+different +O=+ output directories. The +BR2_SSTATE_CACHE_DIR+ environment
+variable can be used to override the configured cache location at build
+time, which is convenient for CI builds.
+
+If you want to get rid of the entire cache, simply remove this directory.
+To remove only the cached artifacts and signature logs for the current
+configuration while keeping artifacts from other configurations, use
++make sstate-clean+.
+
+[[sstate-cache-signatures]]
+===== How state signatures are computed
+
+For each package, Buildroot computes a canonical, path-independent SHA256
+signature from the following inputs:
+
+. All +.mk+ and +.hash+ files in the package directory (the recipe)
+. All patch files applied to the package, including patches from
+  +BR2_GLOBAL_PATCH_DIR+
+. Extra files referenced by the package configuration, such as kconfig
+  files and fragments, custom DTS files and the kernel custom logo
+. A targeted subset of Buildroot configuration variables that affect
+  binary build output (architecture, compiler and toolchain settings,
+  optimization and hardening options, debug/strip settings, init system,
+  global patch directory, etc.). Package-specific configuration options
+  are matched using the package name, so adding or removing unrelated
+  packages does not invalidate the cache.
+. The source tarball, extra downloads, or the content of an
+  +_OVERRIDE_SRCDIR+ tree
+. The exact state signatures of all recursive dependencies. If a
+  dependency's recipe, configuration, source or own dependencies change,
+  all packages depending on it automatically get a new signature.
+
+The signature for each package is saved in
++<cache>/hashes/<pkg>-<hash>.hash+ and a debug log showing the exact
+hashed inputs is saved in +<cache>/hashes/<pkg>-<hash>.log+. Absolute
+build directory paths are not included in the signature, so the same
+inputs produce the same signature across output directories and build
+machines.
+
+[[sstate-cache-artifacts]]
+===== Cached artifacts and manifests
+
+When a package completes its installation steps on a cache miss,
+Buildroot creates one tarball per install destination:
+
+* +<pkg>-<hash>-target.tar.gz+: files installed to the target filesystem
+* +<pkg>-<hash>-staging.tar.gz+: files installed to the staging sysroot
+* +<pkg>-<hash>-host.tar.gz+: files installed to the host directory
+* +<pkg>-<hash>-images.tar.gz+: files installed to the images directory
+  (kernel, bootloaders, firmware, device trees)
+
+Phases with no installed files still get a valid empty tarball so that
+every manifest is complete. A completion manifest
+(+<pkg>-<hash>.manifest+) is published only after all four tarballs have
+been written. It records the artifact checksums and sizes, the origin
+output directory paths used for relocation, and any files deleted from
+the destination directories by the package. Cache writers are serialized
+per package and hash with a lock file, which allows concurrent builds to
+share the same cache safely.
+
+File ownership is tracked using Buildroot's existing
++pkg_size_before+/+pkg_size_after+ mechanism for files and symbolic
+links, extended with tracking of newly created directories and deleted
+paths. On a cache hit, the per-package +.files-list*.txt+ files are
+reconstructed from the restored tarballs so that package file-list
+generation and finalization continue to work normally.
+
+By default, artifacts are built from the tracked file and directory
+lists. When rootless OverlayFS is available, Buildroot can instead
+capture the install phase through OverlayFS and apply whiteout deletions;
+availability is probed at build time and the file-list capture is used as
+a fallback.
+
+[[sstate-cache-cross-directory]]
+===== Reusing the cache across output directories
+
+Artifacts built in one output directory may contain absolute paths
+pointing to that directory. When restoring into a different +O=+ output
+directory, +support/scripts/sstate-relocate.sh+ uses the origin paths
+recorded in the manifest to relocate the restored files:
+
+* Text files containing an origin path have the path rewritten in place.
+* ELF files have their RPATH/RUNPATH rewritten with +patchelf+: host
+  binaries are made +$ORIGIN+-relative and staging/target binaries are
+  sanitized relative to their root filesystem.
+* Absolute symbolic links pointing under an origin directory are
+  rewritten to the corresponding new directory; relative symbolic links
+  are left unchanged.
+
+When the manifest origin paths already match the current output
+directory, relocation is a no-op. Buildroot adds +host-patchelf+ as a
+dependency of all packages (except +host-skeleton+ and +host-patchelf+
+itself) when sstate-cache is enabled so that relocation is available
+before any package is restored.
+
+Root filesystem images and other final images are generated at the end
+of the build from the restored target and images directory contents.
+
+[[sstate-cache-limitations]]
+===== Known limitations
+
+* The source extract and patch steps always run, even on cache hits.
+  These steps are needed to provide source files to kconfig-based
+  packages (Linux, U-Boot, BusyBox) and keep the stamp graph consistent.
+  The download step also remains in the stamp graph.
+* Per-package directories (+BR2_PER_PACKAGE_DIRECTORIES+) are not
+  supported and sstate-cache is disabled in Kconfig when they are
+  enabled.
+* Packages whose build depends on files outside the package directory
+  must expose those files through +<PKG>_SSTATE_EXTRA_FILES+ so that
+  changing them invalidates the package signature.
+* OverlayFS capture is only used when the environment supports mounting
+  an OverlayFS in a user namespace. Otherwise the file-list-based capture
+  is used.
+* The first build after enabling sstate-cache populates the cache and has
+  no speed benefit. Benefits appear from the second build onwards.
+
+[[sstate-cache-debug]]
+===== Debugging cache behavior
+
+To understand why a package was rebuilt (cache miss) instead of restored
+from cache (cache hit), inspect the debug log file:
+
+----
+$ cat ~/.buildroot-sstate-cache/hashes/linux-<hash>.log
+schema sstate-hash-v4
+section recipe
+file boot/linux/linux.mk <sha256>
+...
+section patches
+patch ... <sha256>
+section extra-files
+file ... <sha256>
+section config
+BR2_ARCH="aarch64"
+...
+section source
+source linux-6.12.80.tar.xz <sha256>
+section deps
+dep host-openssl <sha256>
+...
+----
+
+Comparing the debug logs for two different hashes of the same package
+shows exactly which input changed between builds.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
