Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7CC606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IiKKBNK3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=K4UwVQNG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 261F76071F;
	Wed, 30 Dec 2026 12:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1GINuAMkspn; Wed, 30 Dec 2026 12:49:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 993E060702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634943;
	b=gEiREhaaW0o971f1IVzP8Rf+NHzZGMwwiI/MJ4U3DviDXFasCl8DTgIJHo4iRKV6CwqG
	 +1cXs38mI5PoBa0ELPqLjoEHEkX6HIp/Hahus546obxX5RXuVVODhGh5cnwW718GMbozM
	 QW7Mw8jm2dai/XYFOx5y98d53o/LXS68/sUX1634V0f9mQruBLn2h8h8fhEWH0u0Kg0Ia
	 9gEAnQU3MR+vSj/XFDV7EDPfuOs102c/C3hnOg8qImKowRxl8rxp48Y/mQiuuxYxSQ9/m
	 6m+6nXJq2RmZLkEini49PkPROoV5g6RxiiJ8RtfJS0cFfcPO+p/7xjwKTdViLQMHHTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634943;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8WvxLJrgZjobAaXREfiW/3ZPq8rK/O/n8ccJ7wkJUUM=;
	b=Z5AHwOlihPxmZDul7CfNYNZpkocnSnGUGDWYSxhL5tZD8flbr+opGEhlmJ+5c+RpjEev
	 D7PBYRYoLhvJiw9/VC0A9uzAlT4Ap6Zj2rW+6Vs7ve8MywbSDEgZnFqQRZWoQena3uNEG
	 RWdFyA843ACEkdxz+mPJwCnIPJkRAy9h4DoNH82fMihLxIYdQ9VUTnno/Oe+XMCbxJO9u
	 rxjn5/JILZ/0Se/1BWW4bSWZT7pSjfnrpe7DYJur/oVPWpmL2XOKBE0IAj7qbPP+jYfRR
	 T+rffsHpDviGxdMouRu6/IeOQkghn/6HGFrktf2y1Ox+F5NjGEFGgP/+DfUkpKUW3Mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=K4UwVQNG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634943;
	bh=8WvxLJrgZjobAaXREfiW/3ZPq8rK/O/n8ccJ7wkJUUM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IiKKBNK3AxyI4P5tFO0OWmO0+wlLBCrcGkX9QSNWGKmQxMf/Q+nc57Ud+ynnzapqG
	 ULulumcRvsLAlVnpIwp10iso7fIRWDPrGve5zTQ5FoonBMkZL2BkLtwVkp1DlQ7YyQ
	 5vvUhOWNXLiwDqphE2Ue6ajTJ6HDTHJsoc6QyQP5q09BcMiItUIMHoM+zjJBrjE2CK
	 kjq5whVZJmbSeHbsycSog5DwgxPFYpahIKdEQe8Cs7t0jKvA5N6BguTKhTD7IuRASR
	 2wNr1gKN7yIOl+uGJFQSEWTeWmRIlpy5x4rtffH+2xXi0q0OZMkOraooIdAWVzbfpB
	 cQJrWh607jyJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 993E060702;
	Wed, 30 Dec 2026 12:49:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA8F31A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C91FC606F4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yWvEmrFemLD3 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7466A6072C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=K4UwVQNG
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7466A6072C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:55 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bf3936422aso21577775e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634934; x=1799239734;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YPucdbtaTIdBL0XgsE5BNTqS6dSzAoluvMVQd3H4PqY=;
 b=K4UwVQNGpPAJl2DQGDoh89l2ELzwE0dZ02anLHZDlmvlk0SejIyWLHMuCl6s/evhlG
 ITlN1jX/tzzXXEfwXoIQmuHW+MeufpJahylW9lcM/0M66gnbThUjcb6KkPp/PnFdeLBZ
 Zpma1+lZq+dElQjLypwhWNJSWTU4jqDHOw7eQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634934; x=1799239734;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YPucdbtaTIdBL0XgsE5BNTqS6dSzAoluvMVQd3H4PqY=;
 b=EP+ntoZnSSAr/0iuxuxDbTYyxaDu7T9dxVpjwEg751FOTMkW+XFm+hy9lmQMlId+AH
 HAZmIXSWZNo1q5X3Wo9jHbDpPpYvm83SIiKW7sGTrGTGjiEjA1jQpbku76v5T28j52gQ
 4tmhA78NWd9av3EbnkZF6JxU3qpuVnC9gxWdUmuO0fuqpKBr9NkAPT6rCmOkMirO/R/7
 WDKnfmKug4qbDfgjFesk1L5IunIGsJgtX5YCYrLWDJbJimlVdJ5D8Muflmbna/zX55RI
 sZ87DilZqmIMEAQDwW5vfEXHOxwvBW94wXFJZ/FssfJsOfcYea7JhAdvlWaSrYiFlIVz
 3tFA==
X-Gm-Message-State: AB4q+uFd3EXGzzlAuFeZA5VC2uK0wUYQJwMgt5+cNYK2nVdh/kSzaaJQ
 tUMJyr2CKc0Lr8ZfSkMQYo0Bs+Y5qM1c0/CioBSpG2V3XC7OtMybJLuQd9WicSr6FZUbW+GcDrw
 EaM8Yvyo=
X-Gm-Gg: AZFdTZfUorBNmPfWlIoZ52Ms/KMb3hfjyCJmbR6Gz3z2Phh2zZ1XUTmW9wFYWQgUO+S
 V5jO0HwILfcCZAIFFlNlvfxuXtItigZTjRM/e6PNHhWccpUixOrhRPJ/LOXJmFN8T9wjhjWhzlR
 XvNl4K42MycQUCc0xUrW9gnTfkmQ0RJQ7xp2MWcyskizTK/5+rjQxeQMqLk8KFq39lcNeYkleur
 mN2CtwBx+d22Ms+un0KInb9uj2PUlpSm5JmSm3SFU/MMLkN4+8d+MYp6obf8H3cQP7nH3gRMLRF
 5SfJVsgvyiBlmWgoQ1pf2nBqgbD/llBbSr73SgvKcq0syXc84t1aNBIzQSnAiuvm2BB/zkxyu/L
 jd36bmD6XReSKYtKEjZZfeTwGB4WqI5pZ6kb7Wj6kMSntxuo/m2ahrwy2rKnxjsyCOw+mqKYRa8
 lDX6i1T/9ZjYrLVWuEjz/j4IIt3lSC/pd+j8lLRASqCdXeZ8besx6AmQAXbkiI1Q5k+vk4vcp2G
 riWINdnAL+F2z4sYihwSadPJBpv1hYqn5oUbm/LpNhSuI0UE+3NerX4PBmhC00VH8L3k8a0euoo
 9n3er26Tot+YYDyvURzXUWVoDNp2BnSY7WPVlAkP67cL6YWGJKJ6Wci8o0ADfbvfAPROhoI2mCC
 eDVbXX9ElcjdzJIinbgzALSSdsh7DvRFEi1l/Ky2u8yqw5h2tQbwPre87Y6FpXyitqIYrxYtb6P
 0=
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id
 5b1f17b1804b1-4bdd110009emr429103895e9.31.1798634934039; 
 Wed, 30 Dec 2026 04:48:54 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:53 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:06 +0100
Message-ID: <20261230124832.885341-9-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 08/29] docs/manual: document shared state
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document enabling sstate-cache, signature inputs, phase artifacts and
manifests, cross-output relocation, limitations, and debugging state
signature logs.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/advanced.adoc             |   2 +
 docs/manual/sstate-cache-support.adoc | 172 ++++++++++++++++++++++++++
 2 files changed, 174 insertions(+)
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
index 0000000000..16157e155c
--- /dev/null
+++ b/docs/manual/sstate-cache-support.adoc
@@ -0,0 +1,172 @@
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
+Artifacts are built from the tracked file and directory lists.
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
