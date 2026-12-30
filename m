Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01202606A686
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y329zNm/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GJllMthC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFE6360828;
	Wed, 30 Dec 2026 12:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ec5BB6NPMuem; Wed, 30 Dec 2026 12:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B40A860858
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634991;
	b=hczLfwLRbRZQJR1ny2i6Gg0gmPW4jDi/aoYApcYnXh88jLuEd1YAl4yTaRVFR0IIOke/
	 JYlQUQrJ6dekMfeNLmOPk+Ef97Mt3VnoevjAlt8pzA5dE/MwrSpe8NNi47rFwc5NS8Uhq
	 78MV1eEfHClRLE8oGQJUZFu21TQ/vCBkHixnrGXZBxKUVbRzJk9H8lwkarkO1sVF+pko3
	 1DXhWdkLf86Xhw6GPgW/zo1t+XpRSWr8gzsqwuvOfrMF8TUOfnsfrRxtWNgqxL0lhMkXo
	 FkTPveTthgOF0Oksx7LenoN4SpQjDHRsexfdrkz1kxMI3IswuNB/6ZJmO0HOyYX4pyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=g/6GnrIf5Pv6uVWNEzLWqVI/6pj0aMLo0RQvvMNMi94=;
	b=DeHQfYKDH+kyTaSulIC+fQwmDtUDjx7jATIAji00ecSQAGUFi+SYYC4lxTuLTBEM6drT
	 4ssBblLw/D+BLvNxy8uBhjl2WDseF/71TlUEdvgc2uIwNDjhaDUFhO5+bxu/DIzkvpMWb
	 xvnZWrtoMhZY4p7mX8XPMtibGpBjRIHSWOA5BXhddEhODb1xszXNZp3ZydMs2XS0Mt7pH
	 oarN4enndUVL3BXDentc/02lruL76dklUTF8/jNwBY9sygo/y5MDivWLa/FEOwy4UbtxM
	 rgVMBcFsUQtCOCPmPENcbDVztx7rP7yR/xoQsqM0WyEmci5rQfB17kN6EzRiRn2yuRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634991;
	bh=g/6GnrIf5Pv6uVWNEzLWqVI/6pj0aMLo0RQvvMNMi94=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y329zNm/zAZCQgFGN18zc3kKlCYyu6CDXsDPL1hfkIu+9H45vZUii7pMF0zk0pF99
	 UhsQ/elJGrBFDz1ZCQWAW7IRPSl/ar5S5F6hKmCP6ou58yt/i3Oe4y5KP9KUYLC38g
	 BRhfWrZYBViXW5k8HwJZPP21ivY8auJy+jiw2aYn73RcH50vZywjTRobsA+jsle7h7
	 aZVArQJob8xAB7wTOffG4CVec2ZDDhXJWmq6MMng8h1NCNG5SEN0WuFlZ09Kg5tOz2
	 mDoN4pa56U/bkNDXaWaouaKzo/9j9XPJWFmGx3p9cGrPoVScPL2HthlD9+E0poNM+Z
	 c/wcoCnPTyXLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B40A860858;
	Wed, 30 Dec 2026 12:49:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BCE9C91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 99DD54015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjRzY2LZ73Op for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9B8A5400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GJllMthC
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9B8A5400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:42 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso69052145e9.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634980; x=1799239780;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8ji03lsgOHV0MFYUP5ScBvjKKLJ4nE/TsJa5d73H0js=;
 b=GJllMthCOqt0WDo9C/zPKgp1V3QKFz3XASVfo+7k2ntneLZYxttPwh1CB/7+38JOO8
 u407ZwVh0lQIK5o9AWCjzZqu2fbLc5n39R2puKAIJo9rE41yflBaUuGJfmGz7uLpaQ1i
 vakp1ug4z5OKoQNH9IrX/x68fsiKUVvMP0qXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634980; x=1799239780;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8ji03lsgOHV0MFYUP5ScBvjKKLJ4nE/TsJa5d73H0js=;
 b=hWgwkB6cRC4e62PV0vFzKfZiHdhWtj1hHb/+3s8cwmwOD/Wk4bvyKiJKyt6KAB2+1y
 UZN2RXcyCs8GalAQnnKECKY3qnKeZxh4OubMu0sLFrW0dGFDrP0GFUOAQYV1gmP8IGbA
 AaGu+K8srn0qDuhZUV8waHw+/7vj2nHDcXzELAdalARmBVcRvGoMGajIBitz0HgC8Ac8
 ycraawLjPbs3J/59RDGKogFMw4B4TRzT63DdaB1q39+SvWnmtPVxi5UciM3WwOXeLdD4
 nM3hSKtTR4aKgZbWfWJfbFDMjVO7jOgr0uZSaEqNIsCAztcFi2pa5Z5h06pTcGColuc6
 p2WA==
X-Gm-Message-State: AB4q+uE3O83u7Hlget1hF5jR2gt/NVNZoNQA+4vROfVx7rO2wYf/vXOS
 96NMfIqflX4LAHiaN5oZE1E1YeQPvxUmu0VGtJHfwJawExT5syjQD3Uess+HDGnTkU2aNmp0LcZ
 oP50x6HU=
X-Gm-Gg: AZFdTZej97YkcjbhFz4c6SkH8Sd7h9im5zTiW9Jigus7qYSedC2bECEZix8FexvaSdi
 qLcXWvVdXEoHGX5IUNfBSmdXAN1yOuzW8yCg7kKR9dWq5K/szAukrChUhKKVGIfqQo09Y2Erz0q
 cgRfFbnwSIXzpuHYa3gTAMIGrVfCyzZuJarGwyV9QokU5898axxNxyK8DuE0hwACRTb/Y3rxDcl
 48iVQYgN1EGsKDzJOCHFJsGiFa+Y1Uxh5ygQdBzJFePLMe8GioQdCmJiM23+o6EJSTp/XaX0S61
 7LSy0vhqgUy+Q4tDL+AXE85k9rvBVKuB3CAyNA5ZlKBCuKxnwgcHc6q7zfzm5b45oCW0IhWosem
 Rw8NRpNV/qx1g/XL9nRTgwEWHYeAPAnwumJCq6CPhr2YwI14uCSlvrLezK7QTR0HO6AK7q3uyMu
 xqj03Aph9ucltkelAZCM4t8oF5yF2YN/1ppciEwlS0rWxB5T/WrxgP8fpqXZmuFbCVbXCDtEGSK
 buHxrsiPm5K5eQtID+ROQZVkRsGWHaJWUE7s/AoV3NFYicjFeTH+5qXwYUxXQBAX4OKV+q+5lAa
 stCF80Dk8xS9TLmaGuXDBnr/NiHRROwiEgVl/XBssvbWpY3qDWptPlia7WidmTNGXSu53C/10b8
 a1HPsYvDq/mGd78slAGkPtU6vk4O50oRrjjw7sH4srsneShXUbS9JixeElLKHecARN1Ld+z8Ti1
 s+NSnmK52RUuOkEsHwsT0W
X-Received: by 2002:a05:600c:524c:b0:4bf:402e:9a2d with SMTP id
 5b1f17b1804b1-4bf402e9b6cmr74747205e9.33.1798634980310; 
 Wed, 30 Dec 2026 04:49:40 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:39 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:27 +0100
Message-ID: <20261230124832.885341-30-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 29/29] sstate-cache: restore package
 build-directory outputs from cache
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

Add support for <PKG>_SSTATE_BUILD_OUTPUTS, a list of paths relative to
the package build directory (wildcards allowed) that must be preserved
in the cache. These files are captured in a build manifest phase on a
cache miss and restored at .stamp_installed on a cache hit, after the
extract and patch steps.

Use this for U-Boot to cache generated arch/arm/dts/*.dtb files, which
Freescale i.MX8M EVK post-image scripts expect in the U-Boot build
directory even when the U-Boot build is skipped on a cache hit.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 boot/uboot/uboot.mk                   |  5 +++++
 docs/manual/sstate-cache-support.adoc |  7 +++++++
 package/pkg-generic.mk                | 24 +++++++++++++++++++++++-
 3 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index e95dbaef2c..7f45db0c3b 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -14,6 +14,11 @@ UBOOT_CPE_ID_PRODUCT = u-boot
 
 UBOOT_INSTALL_IMAGES = YES
 
+# Post-image scripts for some boards reference generated U-Boot DTBs in the
+# build directory. Keep them in the sstate cache so cache hits can restore
+# them without running the U-Boot build.
+UBOOT_SSTATE_BUILD_OUTPUTS = arch/arm/dts/*.dtb
+
 # u-boot 2020.01+ needs make 4.0+
 UBOOT_DEPENDENCIES = host-pkgconf $(BR2_MAKE_HOST_DEPENDENCY)
 UBOOT_MAKE = $(BR2_MAKE)
diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index afafd10b53..99c38d9f0b 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -116,6 +116,13 @@ the destination directories by the package. Cache writers are serialized
 per package and hash with a lock file, which allows concurrent builds to
 share the same cache safely.
 
+Packages whose post-image scripts need generated files from the package
+build directory can declare +<PKG>_SSTATE_BUILD_OUTPUTS+ (paths relative
+to the package build directory, wildcards allowed). Those files are
+captured in a +build+ manifest phase on cache misses and restored in the
+package build directory on cache hits. U-Boot uses this mechanism for
+generated DTB files referenced by Freescale i.MX8M EVK post-image scripts.
+
 File ownership is tracked using Buildroot's existing
 +pkg_size_before+/+pkg_size_after+ mechanism for files and symbolic
 links, extended with tracking of newly created directories and deleted
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index bd488f59ce..98b075e34e 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -227,7 +227,7 @@ endef
 # more than one destination (e.g. a target package installing host toolchain
 # symlinks).
 define sstate-expected-phases
-$(strip target staging host images)
+$(strip target staging host images $(if $($(PKG)_SSTATE_BUILD_OUTPUTS),build))
 endef
 
 # sstate-global-patches
@@ -358,6 +358,7 @@ define sstate-restore-all
 					target) SSTATE_DEST="$(TARGET_DIR)";; \
 					staging) SSTATE_DEST="$(STAGING_DIR)";; \
 					images) SSTATE_DEST="$(BINARIES_DIR)";; \
+					build) continue;; \
 					*) echo "WARNING: unknown sstate phase '$$SSTATE_PHASE'" >&2; \
 					   SSTATE_RESTORE_FAIL=1; continue;; \
 				esac; \
@@ -431,6 +432,21 @@ define sstate-relocate
 		--patchelf "$(HOST_DIR)/bin/patchelf"
 endef
 
+# sstate-restore-build
+# Restore extra build-directory outputs declared by the package. This runs
+# from .stamp_installed on cache hits, after extract/patch, because the
+# package build directory is recreated by those earlier steps.
+define sstate-restore-build
+		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+		while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
+			[ "$$SSTATE_TAG" = "phase" ] || continue; \
+			[ "$$SSTATE_PHASE" = "build" ] || continue; \
+			$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
+				--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+				--dest "$(@D)" || exit 1; \
+		done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"
+endef
+
 # sstate-restore-filelists
 # Reconstruct pkg_size_before/pkg_size_after file lists from the restored phase
 # artifacts so that finalization and package file-list generation remain
@@ -468,12 +484,17 @@ define sstate-create-artifacts
 			staging) file_list="$(@D)/.files-list-staging.txt"; dir_list="$(@D)/.files-dirs-staging.txt"; dest="$(STAGING_DIR)";; \
 			host) file_list="$(@D)/.files-list-host.txt"; dir_list="$(@D)/.files-dirs-host.txt"; dest="$(HOST_DIR)";; \
 			images) file_list="$(@D)/.files-list-images.txt"; dir_list="$(@D)/.files-dirs-images.txt"; dest="$(BINARIES_DIR)";; \
+			build) file_list=""; dir_list=""; dest="$(@D)";; \
 			*) echo "WARNING: unknown sstate phase '$$phase'" >&2; continue;; \
 		esac; \
 		combined="$(@D)/.sstate-filelist-$$phase.$$$$"; \
 		: > "$$combined"; \
 		[ ! -f "$$file_list" ] || cat "$$file_list" >> "$$combined"; \
 		[ ! -f "$$dir_list" ] || cat "$$dir_list" >> "$$combined"; \
+		if [ "$$phase" = "build" ]; then :; \
+			$(foreach f,$(sort $(wildcard $(addprefix $(@D)/,$($(PKG)_SSTATE_BUILD_OUTPUTS)))), \
+				printf '%s,./%s\n' "$$PNAME" "$(patsubst $(@D)/%,%,$(f))" >> "$$combined";) \
+		fi; \
 		if [ "$$phase" = "images" ]; then \
 			( exec 7>"$(BUILD_DIR)/.sstate-images.lock"; \
 			  flock -x 7; \
@@ -896,6 +917,7 @@ $(BUILD_DIR)/%/.stamp_installed:
 			mkdir -p "$$(dirname "$(SSTATE_TIMING_LOG)")"; \
 			SSTATE_T_MARK=$$(date +%s%N); \
 		fi; \
+		$(call sstate-restore-build); \
 		$(call sstate-restore-filelists); \
 		if [ "$(SSTATE_TIMING)" = "1" ]; then \
 			SSTATE_T_NOW=$$(date +%s%N); \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
