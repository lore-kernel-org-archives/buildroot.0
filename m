Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE66B606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tma9/kVW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=DiIHgW9L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4C1E606C6;
	Wed, 30 Dec 2026 12:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7pX5XbI4ZuP; Wed, 30 Dec 2026 12:50:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 03DF060707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634982;
	b=jKGRPFbYylcEq3M48t02gy4cV4QG+U/H2BteoVTJSP27UgniQr1YjpSEYWbTO1N2kKlW
	 S9rdNgIjIwKWAfaLF41pRA4f+lafinF6yi0a4aF7ZO7PePznZ6r+3DlB6s/Zb9Z3wDIk0
	 YrDik1OGewKihG5GLh3t7aFoqsAby+oT0x3kxK9Mw1szhneYZWt8OxI4MY6dKmyVdKyvS
	 tAOFAmKEB8y+ny1C9qopQUXQfYtvrjCd6AUaQUFJCQZ3CZ101klC2WoHjZLgiftwPbFRK
	 1PjL+rHwbvobeuvu/s7l3HruhPkUZI2SB6vU9nvo4gcIHDQUNseB+1pDJX1odAYb2Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=W91ErPvQb6i0uA0GrzDYmq+ROH7su6fwubsnwKvGD0Y=;
	b=dIfecOwZnP5g8b/rO1o1EOcQztb3erHwxSuKeNCDN5qN4oV1wqY8AnvsQnI3QFfaiZha
	 /NMGEbS6R/jVo+DYKf0QWLZ6FdRpotnJ0q/IbKRgppub5fOhqei/1MNdJMbHPfTYzRPdU
	 CtiYm4KoWVdJ3SLTrYuRwOxUp9qNu63nax44g3zDZ2gPmJcccCS7/wYVlG4S1oF1VoQHe
	 /EDBhVCOAblulQ7i0H+7FPVFYRWuMjhGyeTo0g6oYLhJ3z97bYkRDnrIqCqZLtGMJ81cA
	 174hKiTYi+akePClC+cyPcG84qy5K8j8e2Y5SWS36+WzxJX6suK4Z3AyKdWFuN8GQ7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634982;
	bh=W91ErPvQb6i0uA0GrzDYmq+ROH7su6fwubsnwKvGD0Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tma9/kVWf48rN4mk1oxLSlyh2k1+GHjNQ0+HlDxEJX1J0R20+WjUwW2lcDRoqCUBD
	 5yn4fijUeq68PavuB8VtQKsBg/kGGOJsvTKgNKWvThbg7u+sTsTtkJ8mi9Xiku2IbF
	 JyZCt6dwdprGV+InQXoBE2sjck6yKImA8QrIVKw+kdGkSGlhmZa6/hG6PT5B9E42MV
	 T/X6wZXXamKV/KO+nJ+pDptD/cWd00gi79eOVCDN7wsavgcoYBUI0wc+DwighiCjP+
	 IbKlUvVuAw9Dsa/G0KqWlaXmjl2V4nW0WOUOQg/y1xwJz8lBjhK3DkLSmjiEfL+tHF
	 OuvjQtTcKOSRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03DF060707;
	Wed, 30 Dec 2026 12:49:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20ECD91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 072774015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u3UY8d2_id2R for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E0864400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=DiIHgW9L
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0864400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:36 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso2498914f8f.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634974; x=1799239774;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DA/fN/QzsOEjkf0qMJ9rdNvDL1w5B22CIYijtzDJY00=;
 b=DiIHgW9LdpZHhBw5lRCjcFT1NP37Ezo2fggyDv6mz8dc4RVBZzYfZ3je7tfDydgjCr
 yPpX4OGHKP7HXjE2+WSr5ItNsi5pqvbiNRyiPQt3qJhSwW/6fiurEzyEnjf9rH4S3mid
 pvy12urLMHl+VTl3+F6XhA9imHJja0voJ0fHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634974; x=1799239774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DA/fN/QzsOEjkf0qMJ9rdNvDL1w5B22CIYijtzDJY00=;
 b=wk/pAa3Vn1QKQoQzv6K3RJAkL8nC68bNUmAmblN258Zf+IMtv4MTN4qannCjP7SkuF
 eNZzUulqzuVOt6aSPWuXXBGZngbi2/6lmmVizwEybUV+l0+8ugq7CfL3M+X76aOi6LPv
 ZolPVnC2YKh+A25KADZl+9IU/yNTaTeaz+hR+MhWSWEtEbMZVzkwLebqfaAgzuAi+ziJ
 DkR0IwYvzQ5UlpR7u+vzpfB630OsC30UfSjv07WL/fw9/XBIaNi5dxY+EDHnpZySEIh3
 jMo/+fnt+86v2BPtfVicumRLvjc9D5AYVJ82GK4uH0Y25G2xPLd+kaL4Dvt9Qp8QXKio
 WWZg==
X-Gm-Message-State: AB4q+uEuWe7OYim52S0DVDVmyAM1Q+U+WtCmQ9z3otF9aXM/zHRD2SA+
 SCHmkqESwJIEsjmN9lU8KTIRCpDIuY6dPcqpoAqtyBgQbBQ8t7oP9Hvw8gy5zv9s2A1gUdHlINX
 xhZd4A9A=
X-Gm-Gg: AZFdTZdFMxLMG/u9C2gdMHpiBhbRFQh8LDxPztso1vJqXmsEAm1rgGELFHKZGyGROyx
 XObcYlEuMLdXILxd6nrsxnTDEXK3pv29UISMlrMJuAsfRM+IsZsRdOcBYfr/xOzrkP0muR8tOia
 w/+aDgR7s1b4hH/9QJF47GwHI5tbcb1SlPF5RmOLFzh0uBKnjhqthbAUAGoU+peskDGux5idT5R
 jR3ooge+qhF+FpjxxH7KbcDhJ0mew7F8aOvUHxOz8fwiP02byIKSzNUXL9kU3S++JBP+KtVryA4
 5rReUizmP0M24ojcyHhUGc7CtT4X6zDnswzR1LK1ebnJaAFjeGuCfbEzNilVo8D2uI888zasPGf
 1WV4XJTQcxgWqCZhqr0Q2Kwb0wbUrlZkhlcsvLxJ+78xIsCAm5ZZwf3ccxw6ULUMs0is0FS/dZF
 u2ICnch4Z6iSjh0bTeuEq4+rWvh/0GQUtF3wpVVjUU2kYyjE+BfZeIFPcJUQLJ1ecSYHY0nvifu
 4rhlwZbKdawMg0AKz9Z5VnEmnBQ6vvKiv9plR6i6c1fsNv1YzadGAzZzLT0bzYyqKckL5HRWvq/
 YJIZfesE+JqhmMfHvgN4FYKS8Hr61kJ016lvwtl5Ikp7GYi8l68aJQPZSFmsaaHd964jntkWGdz
 CSSHL2P/3fKqst0Kb+aGi6lSYQq7cMaA5/2tmxsvAMdwTfTAvx8qewh2gRnVGrG+Fd7c6NXhs/c
 A=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bdcf8a0cddmr417407745e9.12.1798634974429; 
 Wed, 30 Dec 2026 04:49:34 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:33 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:24 +0100
Message-ID: <20261230124832.885341-27-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 26/29] sstate-cache: hash applicable global
 patches per package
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

Do not hash the raw BR2_GLOBAL_PATCH_DIR value globally, since that
invalidates every package when board-specific global patch directories
differ, even if they contain no patches applicable to the package.
Pass applicable global patches as per-package patch inputs instead,
covering versioned directories and the special GCC and Linux header
global patch locations.

Bump the signature schema to sstate-hash-v8, document it and add a
regression test.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/sstate-cache-support.adoc |  7 +++++--
 package/pkg-generic.mk                | 26 +++++++++++++++++++++++---
 support/scripts/compute-hash.sh       |  9 ++++++---
 support/scripts/sstate-cache-test.sh  | 23 +++++++++++++++++++++++
 4 files changed, 57 insertions(+), 8 deletions(-)

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 5c6fd1848f..5f7cb47b22 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -57,6 +57,9 @@ signature from the following inputs:
   entries
 . All downloaded patches applied to the package, including patches from
   +BR2_GLOBAL_PATCH_DIR+
+  (only the patch files actually applicable to the package are hashed,
+  so differing board-specific global patch directory paths do not
+  invalidate unrelated packages)
 . Extra files referenced by the package configuration, such as kconfig
   files and fragments, custom DTS files, the kernel custom logo, and
   files declared through +<PKG>_EXTRA_SOURCES+ (or the legacy
@@ -64,7 +67,7 @@ signature from the following inputs:
 . A targeted subset of Buildroot configuration variables that affect
   binary build output (architecture, compiler and toolchain settings,
   optimization and hardening options, debug/strip settings, init system,
-  global patch directory, etc.), plus non-path +BR2_EXTERNAL_*+ options.
+  etc.), plus non-path +BR2_EXTERNAL_*+ options.
   Package-specific configuration options are matched using the package
   name, so adding or removing unrelated packages does not invalidate the
   cache.
@@ -315,7 +318,7 @@ from cache (cache hit), inspect the debug log file:
 
 ----
 $ cat ~/.buildroot-sstate-cache/hashes/linux-<hash>.log
-schema sstate-hash-v7
+schema sstate-hash-v8
 section package-dir
 file boot/linux/linux.mk 644 <sha256>
 ...
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index f075be2f2a..bd488f59ce 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -230,6 +230,28 @@ define sstate-expected-phases
 $(strip target staging host images)
 endef
 
+# sstate-global-patches
+# Emit --patch arguments for the global patches actually applied to the
+# package. Normal packages use pkg-patches-dirs semantics (versioned
+# subdirectory if present, otherwise the package directory). GCC and Linux
+# headers have special global patch directory layouts.
+define sstate-global-patches
+	$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
+		$(foreach dir,$(if $($(PKG)_VERSION), \
+			$(or $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)), \
+				$(wildcard $(d)/$($(PKG)_RAWNAME))), \
+			$(wildcard $(d)/$($(PKG)_RAWNAME))), \
+			$(foreach p,$(sort $(wildcard $(dir)/*.patch)),--patch '$(p)'))) \
+	$(if $(filter gcc-final gcc-initial,$($(PKG)_RAWNAME)), \
+		$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
+			$(foreach dir,$(wildcard $(d)/gcc/$(GCC_VERSION)) $(wildcard $(d)/gcc), \
+				$(foreach p,$(sort $(wildcard $(dir)/*.patch)),--patch '$(p)')))) \
+	$(if $(filter linux-headers,$($(PKG)_RAWNAME)), \
+		$(if $(filter y,$(BR2_KERNEL_HEADERS_AS_KERNEL)), \
+			$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
+				$(foreach p,$(sort $(wildcard $(d)/linux/*.patch)),--patch '$(p)'))))
+endef
+
 # sstate-compute-hash
 # Called from .stamp_sstate_checked to compute package state signature.
 define sstate-compute-hash
@@ -249,9 +271,7 @@ define sstate-compute-hash
 			$(if $($(PKG)_OVERRIDE_SRCDIR),--override-src "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))",) \
 			$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/*.patch)),--patch '$(p)') \
 			$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)') \
-			$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
-				$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/*.patch)),--patch '$(p)') \
-				$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)')) \
+			$(call sstate-global-patches) \
 			$(foreach e,$($(PKG)_EXTRA_DOWNLOADS),--extra-source "$($(PKG)_DL_DIR)/$(notdir $(e))")) \
 		$(foreach f,$(call qstrip,$($(PKG)_KCONFIG_FILE)) $(call qstrip,$($(PKG)_KCONFIG_FRAGMENT_FILES)) $($(PKG)_SSTATE_EXTRA_FILES) $($(PKG)_EXTRA_SOURCES),--extra-file '$(f)') \
 		$(if $(wildcard $(PACKAGE_OVERRIDE_FILE)),--extra-file '$(PACKAGE_OVERRIDE_FILE)') \
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index 2b1fd73b78..543f4b132b 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -36,7 +36,7 @@
 
 set -euo pipefail
 
-SSTATE_HASH_SCHEMA="sstate-hash-v7"
+SSTATE_HASH_SCHEMA="sstate-hash-v8"
 
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 HOST_ENV=0
@@ -74,7 +74,11 @@ DEPS=()
 #   Init system:    BR2_INIT_* (package install scripts are init-dependent)
 #   Build options:  BR2_REPRODUCIBLE, BR2_PER_PACKAGE_DIRECTORIES,
 #                   BR2_TARGET_OPTIMIZATION
-#   Global patches: BR2_GLOBAL_PATCH_DIR
+#
+# BR2_GLOBAL_PATCH_DIR is deliberately not hashed here: only its path value
+# would be included, which over-invalidates every package for board-specific
+# patch directories that contain no applicable patches. Global patch files are
+# instead collected per package with --patch by sstate-global-patches.
 #
 # NOTE: the trailing '=' or prefix match ensures we match the resolved value
 # line (e.g. BR2_GCC_VERSION="15.3.0"), not the choice menu entry
@@ -107,7 +111,6 @@ CONFIG_KEY_PREFIXES=(
     "BR2_REPRODUCIBLE"
     "BR2_PER_PACKAGE_DIRECTORIES"
     "BR2_TARGET_OPTIMIZATION="
-    "BR2_GLOBAL_PATCH_DIR="
     "BR2_EXTERNAL_"
 )
 
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index cd34335927..35490638d3 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -164,6 +164,29 @@ EOF
     fi
     pass "hash input contains no absolute checkout paths"
 
+    # The global patch directory path itself must not invalidate a package;
+    # applicable global patch files are hashed as --patch inputs instead.
+    printf 'BR2_GLOBAL_PATCH_DIR="/global-patch/a"\n' >> "$root_a/.config"
+    local h_gp1 h_gp2
+    h_gp1=$(run_hash "$root_a" demo "$state" out-gp1 \
+        --source "$root_a/demo-1.0.tar.gz" \
+        --patch "$root_a/extra/0001-demo.patch" \
+        --extra-file "$root_a/extra/demo.config" \
+        --dep depa --dep depb)
+    assert_eq "$h_a" "$h_gp1" \
+        "BR2_GLOBAL_PATCH_DIR path must not change package hash"
+    sed -i 's#^BR2_GLOBAL_PATCH_DIR=.*#BR2_GLOBAL_PATCH_DIR="/global-patch/b"#' \
+        "$root_a/.config"
+    h_gp2=$(run_hash "$root_a" demo "$state" out-gp2 \
+        --source "$root_a/demo-1.0.tar.gz" \
+        --patch "$root_a/extra/0001-demo.patch" \
+        --extra-file "$root_a/extra/demo.config" \
+        --dep depa --dep depb)
+    assert_eq "$h_gp1" "$h_gp2" \
+        "different BR2_GLOBAL_PATCH_DIR paths must produce the same hash"
+    sed -i '/^BR2_GLOBAL_PATCH_DIR=/d' "$root_a/.config"
+    pass "global patch directory path does not invalidate package hashes"
+
     # Package-specific config must invalidate the hash
     sed -i 's/BR2_PACKAGE_DEMO_ENABLE=y/BR2_PACKAGE_DEMO_ENABLE=n/' "$root_a/.config"
     local h_cfg
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
