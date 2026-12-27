Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD86606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YQKC41Df;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=my59cr/I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 643304032B;
	Sun, 27 Dec 2026 14:09:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OyjYTvdiioD8; Sun, 27 Dec 2026 14:08:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 043C340555
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380513;
	b=b82n4zVYOjNxm4ilrYyVv7Rqgt8pLoFcd26vCIL1ovh6E/TMUU5ZHl9By4rwpytVzwVo
	 tUmrpGGjUzgHfNhSCevaHqyjssDgFZzIJMzFAFnstYwNxgUAOxV+90TCDaazktV7/e59j
	 zEK+ykg1H9wKfhJnO80TklHOegdIULClGtSvZxWCVco6HgTfySPsmbQnoaL2fKAkjKqpu
	 d9uduxSChneSlS2RjiVod4rAMAOWWcBkoPSn/D4I2m9urvIMcAq3TN5HSZnMj/4jxaf1J
	 dUxas2nHU8PBAUyRBx7C0IhtsN45V9EnQNQb/wj8Q/nuhEi6kqvHSgwJ/tgw3TeWJnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MOUTWRnTtSft+B6Qa7/Gr7+Lw+UA0T5ikS+xjUEYA9M=;
	b=p4Ua5s2ixhrHJEedR8QoALx/bGutRdRrt+vGQHsRYUk1uhHBi6mcqwFxWlevPQlH6Uds
	 miQM+I6AT1ax6XNrbroOWm2ju+6v5+FO7tbSp4X2vkycqaumxDi5iRgmaJyrZEItBZzXT
	 Us80JtpY0sfBFJh4GjN658YEh+LN3I28m/NXOHAb2S+wnnuSLiGjgFIrkVYk/pfcfi+Po
	 rJk21Kvwyzuw2JU8+GAMwZLN36/9AFb6nEGXhHpDz802zt/Ffy4twc+oexQTPp+xkgcCJ
	 GCm1eWgKPglmfIx1dqb/OVSAsYeQ8RA7eTzDDkA3Q2nihaJ9LRPEMRvf89KCnNiI8Ug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380513;
	bh=MOUTWRnTtSft+B6Qa7/Gr7+Lw+UA0T5ikS+xjUEYA9M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YQKC41DfASUL6QzXM34Hv9y/yRqz0R26HLvp/It9jtfwHeyYxxs84TuquPN6pqlx6
	 IQLso/ux1hxpaULpkkfuAExDO+Uz195XBY/bdFckgALHVFFYPkSroqzfeMqTaaYLUt
	 dR00kA1ZpBz09URp8vj46EInvfHacNKeaUfb5qCmGYVcJp+JcnFJNz7KCYVEjIX8U3
	 aDmevVjDTHd6zOKN2CH+C0FuiMZdX960jcXljxOjVKqdQHOhZKrlV9IIXWhg78kb2f
	 LYDKmazAemRUjbyk3OFWwGxJDP6psSocqro2LFF10OmWAIys3+ubZ4QhhO4WkWABu8
	 Kx3tCNmw+SHCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 043C340555;
	Sun, 27 Dec 2026 14:08:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EAF56A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8BF7605D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NezN0ixjKB7j for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 334A0605A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=my59cr/I
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 334A0605A9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:26 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso38446065e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380505; x=1798985305;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F+H54G2g1Y3zY5e+g4Rxq58Wic119qJyFd/Jjbdtih8=;
 b=my59cr/I3pDf//IyYe0izuVdiK8zJIU0n4o1Sna73W+WjlusXd+pxyXbUNThNqEWKK
 quC2BISrDYCkjxfzWQnH0KApe26wyAZJki4uGHjyOzNWJR1CtGjWZx0yd7kTBzrWYkGg
 DzSw1wgA6Ibx+hIOKNLeZR0IOTMFkXH0PLFjw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380505; x=1798985305;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F+H54G2g1Y3zY5e+g4Rxq58Wic119qJyFd/Jjbdtih8=;
 b=Dz/YnOzPZpvbYNRYh+JaVDapwxs2Eg5nt20CAGOGKlT6kUin4L2eHN2MIevbYYQIix
 NYkOqQA2oTViLkS156Qy0SVoSxmlpC0UVTG77aOjmus6K8pJd/JUuA7RH9cJgDhzrlDz
 4Kq9uQRXEBXT6qCVmXANiqZHTl2Wqrs/+3kjElJTsv3IaME8nLOF62mZ7xeleolRMHz4
 UGGlSKrgpMpnxqw2M+77/ew3ovNY2ATuQMu1G2Z/aoX0PCT22DgfEcYzku+kaJKst23n
 ThFp5eHe+uk1UIuvgoeSv0sJoakbqGvemcXT99s+W9r5WWyuVS458OQtnzz+Kv6HTL4H
 30wQ==
X-Gm-Message-State: AB4q+uFVOWN9eIuWhNwGmD9TAP1cX+FWIXGxzd1AT76dYQYDmsKWT6fi
 JDsomxcKwIog1SGghU12Qp6aEuHAocHJ39LjJnU6UTsiMDNne/kgOmtC1LywFnBF32zMu2y87i/
 0GvcIIwc=
X-Gm-Gg: AZFdTZfRdcv0K0tkLC/A7OMH3+N4lhSnwMs7QPdx3+fyCBYqhc8cTG0/kNjLFNemCAV
 ggEBS5SlpNYmp5r4t5fWRHB4/+ZUgDBQBCuPkGFWRRmdEanZ5EkZvkzOfI5DIkdC/6en9dbLPCT
 PhcEnwCJKnfDBVZ8SR9b3NLD2eCX3Cr91fQ3+95kieOx6zTK2JapXd85gha8mmw5xjmvRKzJbKD
 vF39+DVpW4ssaIB1JZsy700btMQkTkbi2VQV0dUG80E/6IeMmzzDP2OGIcGPCnsE3f6sys7eWXh
 fEcTZc62Wn2BXc4bQltzNGHGKGze0MvibnCRSq8/BOzkUvYZ+A4Nz3MmHoSr2IgRWHyeBhSf799
 0crdkzkiknVdd7RGz5/4q1XeTV6bqoM/94cs3P/6aCGYTHkgDcNBx8VEDZXS9nVqFhPW/hRTPup
 P7LjS1t9ys6tdRnwda/Geqtr92e2UCfGEf/l02Oqyg+IS5LdCjzrDd14Upnom3lpBNj/2GBynZl
 ndYkSAlWhEJwYp7ooBTqkSFaeoLnZydz8L5KlEEY+SY4WuWopBrJV3zxf08p/UsBH0AYHBCUX4o
 kz/KbAckI/R1fovBfJD/mIl8SLlz9eW+ajVX15ZflNu5A/2ozRMYC6PpMH372U960rqNmBMAVUS
 23JfQWpIwDIgTidQ/0xRJ2tIBzjqN80Ha2SLueWbbAEpGhmLDIDgWWbf0sBJaAfJ0cWcWvQDtbl
 Q=
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id
 5b1f17b1804b1-4bdcf8b1e9emr202829695e9.25.1798380505067; 
 Sun, 27 Dec 2026 06:08:25 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:24 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Sun, 27 Dec 2026 15:07:39 +0100
Message-ID: <20261227140751.651369-14-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 13/24] sstate-cache: hash external trees,
 package dirs and local sources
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

Extend the package signature (schema sstate-hash-v5) for external
projects and local source packages. Borrowing ideas from Yann E. Morin's
yem/br-cache branch:

- Hash the complete package directory tree recursively, including file
  modes, symlinks and directory entries.
- Canonicalize paths under external trees as @EXTERNAL@/<name>/<rel>
  instead of collapsing them to basenames, while keeping external tree
  paths out of the signature.
- Hash non-path BR2_EXTERNAL_* configuration values, excluding the
  external _PATH and _DESC variables.
- Hash local SITE source trees via --local-src, ignoring VCS metadata.
- Fail closed if a dependency is marked as excluded from caching.
- Accept both _EXTRA_SOURCES (canonical, as in Yann's series) and the
  existing _SSTATE_EXTRA_FILES alias. Linux, U-Boot and ARM Trusted
  Firmware now use _EXTRA_SOURCES.

Extend the unit tests for external tree path independence, external
configuration and make-file invalidation, recursive package directory
hashing, local source trees, and single-pass relocation.

Assisted-By: LLM
Suggested-by: Yann E. Morin <yann.morin.1998@free.fr>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 .../arm-trusted-firmware.mk                   |   2 +-
 boot/uboot/uboot.mk                           |   2 +-
 linux/linux.mk                                |   4 +-
 support/scripts/compute-hash.sh               | 142 ++++++++++++-----
 support/scripts/sstate-cache-test.sh          | 145 ++++++++++++++++++
 5 files changed, 256 insertions(+), 39 deletions(-)

diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index 237e1860b8..c5ba512643 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -248,6 +248,6 @@ endif
 
 endif
 
-ARM_TRUSTED_FIRMWARE_SSTATE_EXTRA_FILES = $(ARM_TRUSTED_FIRMWARE_CUSTOM_DTS_PATH)
+ARM_TRUSTED_FIRMWARE_EXTRA_SOURCES = $(ARM_TRUSTED_FIRMWARE_CUSTOM_DTS_PATH)
 
 $(eval $(generic-package))
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index 1d6322d000..e95dbaef2c 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -652,7 +652,7 @@ endif # BR2_TARGET_UBOOT_CUSTOM_GIT || BR2_TARGET_UBOOT_CUSTOM_HG
 
 endif # BR2_TARGET_UBOOT && BR_BUILDING
 
-UBOOT_SSTATE_EXTRA_FILES = $(UBOOT_CUSTOM_DTS_PATH)
+UBOOT_EXTRA_SOURCES = $(UBOOT_CUSTOM_DTS_PATH)
 
 ifeq ($(BR2_TARGET_UBOOT_BUILD_SYSTEM_LEGACY),y)
 UBOOT_DEPENDENCIES += \
diff --git a/linux/linux.mk b/linux/linux.mk
index 37fa084eee..f6ae249ea8 100644
--- a/linux/linux.mk
+++ b/linux/linux.mk
@@ -703,11 +703,11 @@ endif # BR_BUILDING
 
 # Extra files referenced by the kernel configuration whose content affects
 # the build result (hashed into the sstate signature).
-LINUX_SSTATE_EXTRA_FILES = \
+LINUX_EXTRA_SOURCES = \
 	$(LINUX_CUSTOM_DTS_PATH) \
 	$(if $(LINUX_KERNEL_CUSTOM_LOGO_PATH),$(LINUX_KERNEL_CUSTOM_LOGO_PATH))
 ifneq ($(LINUX_KERNEL_CUSTOM_DTS_DIR),)
-LINUX_SSTATE_EXTRA_FILES += \
+LINUX_EXTRA_SOURCES += \
 	$(shell find $(LINUX_KERNEL_CUSTOM_DTS_DIR) -type f 2>/dev/null)
 endif
 
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index a789ee5ec2..41431ed3ab 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -3,24 +3,26 @@
 #
 # The hash is computed from a canonical, machine-independent description of
 # the package inputs:
-#   - the package recipe (.mk files) and top-level .hash files
-#   - all patches applied to the package
+#   - the entire package directory tree (recipes, patches, configs, assets)
+#   - all downloaded patches applied to the package
 #   - extra files referenced by the package configuration (kconfig files,
-#     fragments, DTS files, ...)
-#   - a targeted subset of the Buildroot .config (global build settings plus
-#     package-specific options)
-#   - the source tarball, or the content of an override source directory
+#     fragments, DTS files, extra sources, external make files, ...)
+#   - a targeted subset of the Buildroot .config (global build settings,
+#     package-specific options and non-path external-tree options)
+#   - the source tarball, extra downloads, a local site source tree, or an
+#     override source directory
 #   - the state signatures of the package dependencies
 #
-# Only content hashes and logical (usually repository-relative) file names are
-# written to the hashed stream; absolute build paths are deliberately kept out
-# so that the same inputs produce the same signature on different machines or
-# in different output directories.
+# Only content hashes and logical (repository- or external-tree-relative)
+# file names are written to the hashed stream; absolute build paths are
+# deliberately kept out so that the same inputs produce the same signature
+# on different machines or in different output directories.
 #
 # Usage:
 #   compute-hash.sh --pkg-name <name> --pkg-dir <dir> --config <file> \
 #       --state-dir <dir> --output <file> [--log-dir <dir>] \
-#       [--source <file>] [--override-src <dir>] \
+#       [--source <file>] [--local-src <dir>] [--override-src <dir>] \
+#       [--external-root <name>=<dir> ...] \
 #       [--patch <file> ...] [--extra-file <file> ...] [--dep <name> ...]
 #
 # Outputs:
@@ -32,7 +34,7 @@
 
 set -euo pipefail
 
-SSTATE_HASH_SCHEMA="sstate-hash-v4"
+SSTATE_HASH_SCHEMA="sstate-hash-v5"
 
 PKG_NAME=""
 PKG_DIR=""
@@ -41,7 +43,10 @@ STATE_DIR=""
 LOG_DIR=""
 OUTPUT_FILE=""
 SOURCE_FILE=""
+LOCAL_SRC=""
 OVERRIDE_SRC=""
+EXTERNAL_ROOT_NAMES=()
+EXTERNAL_ROOT_PATHS=()
 PATCH_FILES=()
 EXTRA_FILES=()
 EXTRA_SOURCES=()
@@ -98,17 +103,45 @@ CONFIG_KEY_PREFIXES=(
     "BR2_PER_PACKAGE_DIRECTORIES"
     "BR2_TARGET_OPTIMIZATION="
     "BR2_GLOBAL_PATCH_DIR="
+    "BR2_EXTERNAL_"
 )
 
 canonical_path() {
-    local p="$1"
+    local p="$1" i root rel
     p="${p#./}"
     case "$p" in
-        "$PWD"/*)
-            printf '%s\n' "${p#"$PWD"/}"
-            ;;
         /*)
-            printf '%s\n' "$(basename "$p")"
+            local best_len=0 best_root="" best_name=""
+            for i in "${!EXTERNAL_ROOT_PATHS[@]}"; do
+                root="${EXTERNAL_ROOT_PATHS[$i]}"
+                case "$p" in
+                    "$root"|"$root"/*)
+                        if [ "${#root}" -gt "$best_len" ]; then
+                            best_len=${#root}
+                            best_root="$root"
+                            best_name="${EXTERNAL_ROOT_NAMES[$i]}"
+                        fi
+                        ;;
+                esac
+            done
+            if [ -n "$best_name" ]; then
+                rel="${p#"$best_root"}"
+                rel="${rel#/}"
+                if [ -n "$rel" ]; then
+                    printf '@EXTERNAL@/%s/%s\n' "$best_name" "$rel"
+                else
+                    printf '@EXTERNAL@/%s\n' "$best_name"
+                fi
+                return
+            fi
+            case "$p" in
+                "$PWD"/*)
+                    printf '%s\n' "${p#"$PWD"/}"
+                    ;;
+                *)
+                    printf '%s\n' "$(basename "$p")"
+                    ;;
+            esac
             ;;
         *)
             printf '%s\n' "$p"
@@ -130,15 +163,26 @@ hash_tree() {
         printf 'missing-dir %s\n' "$prefix" >> "$INPUT_FILE"
         return
     fi
-    while IFS= read -r rel; do
+    local type mode rel path
+    while IFS=$'\t' read -r type mode rel; do
         [ -n "$rel" ] || continue
-        local path="$root/$rel"
-        if [ -L "$path" ]; then
-            printf 'link %s/%s -> %s\n' "$prefix" "$rel" "$(readlink "$path")" >> "$INPUT_FILE"
-        elif [ -f "$path" ]; then
-            printf 'file %s/%s %s\n' "$prefix" "$rel" "$(sha256_file "$path")" >> "$INPUT_FILE"
-        fi
-    done < <(cd "$root" && find . \( -name .git -o -name .svn -o -name .hg \) -prune -o \( -type f -o -type l \) -print | sed 's#^\./##' | LC_ALL=C sort)
+        path="$root/$rel"
+        case "$type" in
+            f)
+                printf 'file %s/%s %s %s\n' "$prefix" "$rel" "$mode" \
+                    "$(sha256_file "$path")" >> "$INPUT_FILE" ;;
+            l)
+                printf 'link %s/%s %s -> %s\n' "$prefix" "$rel" "$mode" \
+                    "$(readlink "$path")" >> "$INPUT_FILE" ;;
+            d)
+                printf 'dir %s/%s %s\n' "$prefix" "$rel" "$mode" >> "$INPUT_FILE" ;;
+            *)
+                printf 'node %s/%s %s %s\n' "$prefix" "$rel" "$mode" "$type" \
+                    >> "$INPUT_FILE" ;;
+        esac
+    done < <(cd "$root" && find . -mindepth 1 \
+        \( -name .git -o -name .svn -o -name .hg -o -name .bzr -o -name CVS \) -prune -o \
+        -printf '%y\t%m\t%p\n' | sed 's#^\([^\t]*\t[^\t]*\t\)\./#\1#' | LC_ALL=C sort)
 }
 
 # Parse arguments
@@ -158,8 +202,28 @@ while [ $# -gt 0 ]; do
             OUTPUT_FILE="$2"; shift 2 ;;
         --source)
             SOURCE_FILE="$2"; shift 2 ;;
+        --local-src)
+            LOCAL_SRC="$2"; shift 2 ;;
         --override-src)
             OVERRIDE_SRC="$2"; shift 2 ;;
+        --external-root)
+            external_value="$2"; shift 2
+            case "$external_value" in
+                *=*) ;;
+                *) echo "ERROR: invalid --external-root value: $external_value" >&2; exit 1 ;;
+            esac
+            external_name="${external_value%%=*}"
+            external_path="${external_value#*=}"
+            while [ "${external_path%/}" != "$external_path" ] && [ "$external_path" != "/" ]; do
+                external_path="${external_path%/}"
+            done
+            if [ -z "$external_name" ] || [ -z "$external_path" ]; then
+                echo "ERROR: invalid --external-root value: $external_value" >&2
+                exit 1
+            fi
+            EXTERNAL_ROOT_NAMES+=("$external_name")
+            EXTERNAL_ROOT_PATHS+=("$external_path")
+            ;;
         --patch)
             PATCH_FILES+=("$2"); shift 2 ;;
         --extra-file)
@@ -192,14 +256,11 @@ INPUT_FILE="$TMPDIR/input-data"
 
 printf 'schema %s\n' "$SSTATE_HASH_SCHEMA" >> "$INPUT_FILE"
 
-# 1. Recipe: all top-level .mk and .hash files in the package directory
-echo "=== Recipe: .mk/.hash files ===" >> "$INPUT_FILE"
-printf 'section recipe\n' >> "$INPUT_FILE"
+# 1. Recipe and all package-local assets: hash the whole package directory tree
+echo "=== Package directory ===" >> "$INPUT_FILE"
+printf 'section package-dir\n' >> "$INPUT_FILE"
 if [ -d "$PKG_DIR" ]; then
-    while IFS= read -r f; do
-        [ -n "$f" ] || continue
-        printf 'file %s %s\n' "$(canonical_path "$f")" "$(sha256_file "$f")" >> "$INPUT_FILE"
-    done < <(find "$PKG_DIR" -maxdepth 1 \( -name '*.mk' -o -name '*.hash' \) -type f | LC_ALL=C sort)
+    hash_tree "$PKG_DIR" "$(canonical_path "$PKG_DIR")"
 else
     printf 'missing_pkg_dir %s\n' "$(canonical_path "$PKG_DIR")" >> "$INPUT_FILE"
 fi
@@ -234,7 +295,8 @@ if [ ${#EXTRA_FILES[@]} -gt 0 ]; then
         elif [ -L "$extra" ]; then
             printf 'link %s -> %s\n' "$logical" "$(readlink "$extra")" >> "$INPUT_FILE"
         elif [ -f "$extra" ]; then
-            printf 'file %s %s\n' "$logical" "$(sha256_file "$extra")" >> "$INPUT_FILE"
+            printf 'file %s %s %s\n' "$logical" "$(stat -c %a -- "$extra")" \
+                "$(sha256_file "$extra")" >> "$INPUT_FILE"
         else
             printf 'missing %s\n' "$logical" >> "$INPUT_FILE"
         fi
@@ -274,7 +336,9 @@ if [ -f "$CONFIG_FILE" ]; then
     done
     GREP_PATTERN="${GREP_PATTERN})"
 
-    if ! { grep -E "$GREP_PATTERN" "$CONFIG_FILE" || true; } | LC_ALL=C sort -u > "$TMPDIR/config-filtered"; then
+    if ! { grep -E "$GREP_PATTERN" "$CONFIG_FILE" || true; } | \
+         grep -Ev '^BR2_EXTERNAL_[A-Za-z0-9_]+_(PATH|DESC)=' | \
+         LC_ALL=C sort -u > "$TMPDIR/config-filtered"; then
         echo "ERROR: failed to filter config variables" >&2
         exit 1
     fi
@@ -311,10 +375,14 @@ if [ ${#EXTRA_SOURCES[@]} -gt 0 ]; then
         fi
     done < <(printf '%s\n' "${EXTRA_SOURCES[@]}" | LC_ALL=C sort)
 fi
+if [ -n "$LOCAL_SRC" ]; then
+    hash_tree "$LOCAL_SRC" "@LOCAL_SRC@"
+fi
 if [ -n "$OVERRIDE_SRC" ]; then
     hash_tree "$OVERRIDE_SRC" "@OVERRIDE_SRC@"
 fi
-if [ -z "$SOURCE_FILE" ] && [ ${#EXTRA_SOURCES[@]} -eq 0 ] && [ -z "$OVERRIDE_SRC" ]; then
+if [ -z "$SOURCE_FILE" ] && [ ${#EXTRA_SOURCES[@]} -eq 0 ] && \
+   [ -z "$LOCAL_SRC" ] && [ -z "$OVERRIDE_SRC" ]; then
     printf 'NO_SOURCE\n' >> "$INPUT_FILE"
 fi
 
@@ -326,6 +394,10 @@ printf 'section deps\n' >> "$INPUT_FILE"
 if [ ${#DEPS[@]} -gt 0 ]; then
     while IFS= read -r dep; do
         [ -n "$dep" ] || continue
+        if [ -f "$STATE_DIR/${dep}.excluded" ]; then
+            echo "ERROR: dependency '$dep' is excluded from sstate-cache" >&2
+            exit 3
+        fi
         dep_file="$STATE_DIR/${dep}.hash"
         if [ ! -f "$dep_file" ]; then
             echo "ERROR: state hash for dependency '$dep' not found: $dep_file" >&2
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index d320d8839e..f9464bd296 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -286,6 +286,115 @@ EOF
     pass "package config token matching uses underscore boundaries"
 }
 
+test_external_and_local_hash() {
+    echo "== external tree and local source hash tests"
+    local tmp="$WORK/ext-hash"
+    local tree_a="$tmp/a/MYTREE"
+    local tree_b="$tmp/b/MYTREE"
+    local state="$tmp/state"
+    local logs="$tmp/logs"
+    mkdir -p "$state" "$logs"
+    printf '1111111111111111111111111111111111111111111111111111111111111111\n' \
+        > "$state/depa.hash"
+
+    local t
+    for t in "$tree_a" "$tree_b"; do
+        mkdir -p "$t/package/demo/empty" "$t/package/demo/sub" \
+            "$t/src/sub" "$t/src/.git"
+        cat > "$t/package/demo/demo.mk" <<'EOF'
+DEMO_VERSION = 1.0
+DEMO_SITE = /some/path
+DEMO_SITE_METHOD = local
+EOF
+        printf 'aux data\n' > "$t/package/demo/sub/asset.txt"
+        printf '#!/bin/sh\necho aux\n' > "$t/package/demo/aux.sh"
+        chmod 755 "$t/package/demo/aux.sh"
+        printf 'include $(sort $(wildcard $(BR2_EXTERNAL_MYTREE_PATH)/package/*/*.mk))\n' \
+            > "$t/external.mk"
+        printf 'source\n' > "$t/src/main.c"
+        printf 'ignored vcs metadata\n' > "$t/src/.git/config"
+        cat > "$t/.config" <<EOF
+BR2_ARCH="aarch64"
+BR2_EXTERNAL_MYTREE_PATH="$t"
+BR2_EXTERNAL_MYTREE_DESC="Test tree"
+BR2_EXTERNAL_MYTREE_OPTION=y
+BR2_PACKAGE_DEMO_ENABLE=y
+EOF
+    done
+
+    run_ext_hash() {
+        local tree="$1" out="$2"
+        "$HASH_SCRIPT" \
+            --pkg-name demo \
+            --pkg-dir "$tree/package/demo" \
+            --external-root "MYTREE=$tree" \
+            --config "$tree/.config" \
+            --state-dir "$state" \
+            --log-dir "$logs" \
+            --output "$out" \
+            --extra-file "$tree/external.mk" \
+            --local-src "$tree/src" \
+            --dep depa
+    }
+
+    local h_a h_b h_new
+    h_a=$(run_ext_hash "$tree_a" "$tmp/out-a")
+    h_b=$(run_ext_hash "$tree_b" "$tmp/out-b")
+    assert_eq "$h_a" "$h_b" "external tree path must not affect the hash"
+    pass "external tree path is normalized and path-independent"
+
+    if grep -RFq "$tmp" "$logs" "$state"; then
+        fail "absolute external tree path leaked into hash logs"
+    fi
+    pass "external tree paths are canonicalized in hash logs"
+
+    sed -i 's|^BR2_EXTERNAL_MYTREE_PATH=.*|BR2_EXTERNAL_MYTREE_PATH="/elsewhere"|;
+            s|^BR2_EXTERNAL_MYTREE_DESC=.*|BR2_EXTERNAL_MYTREE_DESC="Other"|' \
+        "$tree_a/.config"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-path")
+    assert_eq "$h_a" "$h_new" "external tree path/description config must not affect hash"
+
+    sed -i 's/^BR2_EXTERNAL_MYTREE_OPTION=y$/BR2_EXTERNAL_MYTREE_OPTION=n/' \
+        "$tree_a/.config"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-extcfg")
+    assert_ne "$h_a" "$h_new" "non-path external configuration must invalidate hash"
+    sed -i 's/^BR2_EXTERNAL_MYTREE_OPTION=n$/BR2_EXTERNAL_MYTREE_OPTION=y/' \
+        "$tree_a/.config"
+    pass "external tree path is excluded while non-path options are hashed"
+
+    printf 'aux data changed\n' > "$tree_a/package/demo/sub/asset.txt"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-asset")
+    assert_ne "$h_a" "$h_new" "package-directory asset change must invalidate hash"
+    printf 'aux data\n' > "$tree_a/package/demo/sub/asset.txt"
+
+    chmod 644 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode")
+    assert_ne "$h_a" "$h_new" "package-directory mode change must invalidate hash"
+    chmod 755 "$tree_a/package/demo/aux.sh"
+
+    mkdir "$tree_a/package/demo/new-empty-dir"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-dir")
+    assert_ne "$h_a" "$h_new" "new empty package-directory must invalidate hash"
+    rmdir "$tree_a/package/demo/new-empty-dir"
+    pass "package directory content, modes and directories are hashed recursively"
+
+    printf 'changed make logic\n' >> "$tree_a/external.mk"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-extmk")
+    assert_ne "$h_a" "$h_new" "external.mk content change must invalidate hash"
+    printf 'include $(sort $(wildcard $(BR2_EXTERNAL_MYTREE_PATH)/package/*/*.mk))\n' \
+        > "$tree_a/external.mk"
+
+    printf 'source changed\n' > "$tree_a/src/main.c"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-localsrc")
+    assert_ne "$h_a" "$h_new" "local source tree change must invalidate hash"
+    printf 'source\n' > "$tree_a/src/main.c"
+
+    printf 'more vcs metadata\n' > "$tree_a/src/.git/other"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-vcs")
+    assert_eq "$h_a" "$h_new" "VCS metadata in local source must be ignored"
+    pass "local source trees and external make fragments are hashed correctly"
+}
+
 test_manifest() {
     echo "== manifest helper unit tests"
     local tmp="$WORK/manifest"
@@ -388,6 +497,40 @@ EOF
     cmp -s "$tmp/src/host/share/data.bin" "$new_host/share/data.bin" \
         || fail "binary file was modified by relocation"
     pass "text paths and absolute symlinks relocate from manifest origin to new output"
+
+    # New output paths must not be re-processed by later origin mappings,
+    # even when a new path contains an old path as a prefix.
+    local nested_base="$tmp/new-base-extended"
+    local nested_host="$nested_base/host"
+    local nested_staging="$nested_host/sysroot"
+    local nested_target="$nested_base/target"
+    local nested_binaries="$nested_base/images"
+    local nested_restore="$tmp/restore-nested"
+    mkdir -p "$nested_restore"
+    cat > "$tmp/src/host/share/demo.pc" <<EOF
+prefix=$old_host
+libdir=$old_staging/usr/lib
+target=$old_target/usr
+base=$old_base
+EOF
+    ln -sfn "$old_host/share/real" "$tmp/src/host/share/abs-link"
+    ( cd "$tmp/src/host" && tar czf "$tmp/demo-nested.tar.gz" \
+        ./share/demo.pc ./share/abs-link )
+    "$CAPTURE_SCRIPT" restore --tarball "$tmp/demo-nested.tar.gz" \
+        --dest "$nested_host"
+    "$RELOCATE_SCRIPT" \
+        --manifest "$cache/demo-abc.manifest" \
+        --new-base-dir "$nested_base" --new-host-dir "$nested_host" \
+        --new-staging-dir "$nested_staging" --new-target-dir "$nested_target" \
+        --new-binaries-dir "$nested_binaries" \
+        --patchelf "$tmp/nonexistent-patchelf"
+    assert_eq "$(cat "$nested_host/share/demo.pc")" \
+        "$(printf 'prefix=%s\nlibdir=%s/usr/lib\ntarget=%s/usr\nbase=%s' \
+            "$nested_host" "$nested_staging" "$nested_target" "$nested_base")" \
+        "nested new output paths were not relocated correctly"
+    assert_eq "$(readlink "$nested_host/share/abs-link")" "$nested_host/share/real" \
+        "nested new output path symlink was not relocated correctly"
+    pass "relocation is single-pass when new paths contain old paths as prefixes"
 }
 
 test_capture() {
@@ -874,6 +1017,7 @@ main() {
     case "$mode" in
         unit)
             test_compute_hash_real
+            test_external_and_local_hash
             test_manifest
             test_relocate
             test_capture
@@ -883,6 +1027,7 @@ main() {
             ;;
         all)
             test_compute_hash_real
+            test_external_and_local_hash
             test_manifest
             test_relocate
             test_capture
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
