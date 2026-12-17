Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF157606A323
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tjvg7lpS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bU7Amzim
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E42FC821F3;
	Thu, 17 Dec 2026 13:21:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BAOLRzrCzrpG; Thu, 17 Dec 2026 13:21:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E21C68214E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513687;
	b=F8MmKcM9BCBYUCjY8poW/aZd01L5gReTwSDB6ae+MN55WYj0Te0uYohIH3earAsP8nJd
	 eG0AyUK3LQRvpq/VRhNbJYlEJYi0ux9PZI+rILYK664g/1pxGQYoZG5TsdZcLdCoSLRRL
	 3q3mTGz117X7XXlbqTGGX6hXdlKoOuBUrnT1boVPi5oge7Ca+ft6czqsbngSqBRhRi0NH
	 k0RuPBs6qJ89dlDkRhAG1P9sBqjXbaEpT6UBvuifOKhvGNDnOPl9PuIm0nQzdxyg3faHY
	 xcgqQV6ELMrtxKbx8gulivBf3rpZVVvz4dybcyzuUUhA21promgx6EHA/40y6MbUqUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mMmJE/x8N/ffldY/06iM1ji7Eq984gWqO5wTBAOUPXg=;
	b=DA6KOB9c59TRdO10yP0j+A9DClR13VwIaDwP4nsc02f1z3S+79cpGUn7xLmzV8IbGbWm
	 X14Ifflcs+FWJF45DTmwtJGX5eFiVyifc8eJME9F1cxJsg4auZIsP7D/PCPc+EtDWgYtX
	 wqf1ymOv0cKJGlJMjaNm7/QA9g9+qAA6sbU74ZMBLJFVizyhmcI6xJEaT7hqFrXqvM/qD
	 euFCIWmQ+vHodHynb8skQG8yJgOBrUr9HtUjwYrdQ50+Hcxkw0R11e+dmytVMavwQCOJS
	 +zSnjLtoWkYI4zXtFL7yhOYSwU3WfraYLTyE3fPmU3wU9IzTbKKjYOuhSSouE/0De2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797513687;
	bh=mMmJE/x8N/ffldY/06iM1ji7Eq984gWqO5wTBAOUPXg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Tjvg7lpSShM8Ngq2g1QNh0MeJ/9I3cVDTnkCEdchKq/QTDpqtj0G5K3n54Dw6GqdG
	 ELjoFKXEoAlrXYgFWsmMv4b4h30E9kuVfGmmNRtZdNcbSN4dcC7APTNu1T6kOc20G4
	 /xPivvDil4xJMqC9ujBqG5WabOggYd5kn1KLgysIOWpfor2RubmkPMIVTox+ii1cyT
	 CDxHQp34LqnHIHSs1BQnRZNfLL3SrldyHwr3nTFTGOZkV+i0ltnLPtWwMmAaA4/N2k
	 OBJ3k4wmHQiHCabCrch8/s16gULVGMHEGJpYrhcLLph7m0//WvFxxKVZyCdObHhr8b
	 bM7mbiYXoeXhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E21C68214E;
	Thu, 17 Dec 2026 13:21:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 18F0E105
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0794E4106A
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yXAxeWFbsaHM for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 13:21:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB4FD41056
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bU7Amzim
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BB4FD41056
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:22 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso562293f8f.0
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 05:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797513680; x=1798118480; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fADB6hBDbxt+A/JVAP0ovaZJzDG/lXTAPOD+Z7Chz6M=;
 b=bU7Amzim7MtCCr0G7V53bagKEmMIu0W6vN44vawEaDFEPxrkiEWobaHVnF8ocadXB8
 vlRma6TWftRNaMNgaixPXGJx71Q5RdA/JWrwHGid2PvDYWtUasRyxVoJsZrcu+1DC5LO
 SNq7nKzGWtNnZ2RMLiNtpDfBLv5KfylKr/re5J0jEGONkKXapIpFPnec6ah1W2nPbLGB
 Wu8MNsVsvOQrBBO3O5Obe4SSFhYQOGl1JU3LZWxE8mymEdU/oQ4IO+Rvq+pwgnueP88h
 ygwJ6EgXCmvDgoO59rdXWUfxphu6P1D2kb8fFsI1bxg/EVTqZBw2JaCKqcSy9o7NkjBe
 S4Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513680; x=1798118480;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fADB6hBDbxt+A/JVAP0ovaZJzDG/lXTAPOD+Z7Chz6M=;
 b=he4GcEmRJr152Zgfdj+uXMTPjYhGFSPJW52bT+/idkASF89HUqMPMa9CBPyejjxSHX
 reXi+KIAIkF2MGdXx1reVLXVv3wCRzAh5xdngo+kmou2v74pwrX1acyFaivgolZdvN5/
 dzwWpxiAvdUU/Wi7YSiFxWdFlNDikHyY2jK+bLawuLEuEt7DhPPXD8cQ6Wg8SLD86sgY
 ZHUWmC99feM/WAgHxQOKCF3b5lrD24IgnIumh6p8qI26EiTQ/cdr4dwEuUSGyF6pUZjy
 BHVIFSdGe5w+umvcLmD+fJRl9JKHN6vKBoQIXwHHA5xvchsqublU6Am6Uc8bxj7hJ0jd
 J4pw==
X-Gm-Message-State: AB4q+uGnS5VF6v/A4rd2XKHRsusAI4YaEMbeph+ByHxZkMaD965XJVMw
 hdOZOIUs6l1Ur4/JPQfwhc5um88ECDZzvabffQP/NoYBzEMxFuHH11SOO//Shi1L
X-Gm-Gg: AZFdTZeec5Irmf0BBNEL+YxDiFsRWiV70awaSOmAfOkkAM3wfisav7saZFZ2qX9kEQV
 LSmdckg+QqPAu6erTsS7FL8h1FAlrhfeBNM0FUC+nrCPCyJS+P8Cs9Lb3GUQtadUZdFlrUGZ42h
 HhhcRqVkbb3oIm9aMSG3p3cKM5w3Mehta58BFMx+N/SV7Tmti6kSq46zCHlS12+XoDtV2fuCyY1
 H4pBZRORN5kgXhSscsETi0Us/kXj2d4sS1xVOf4ceesqBKwrboxpIOkWUFciOFITGT7AoYPztNQ
 9IyZgkHRWdrQBRdDAfxE0QkCtlpA5CJoLH7B1IQTpas2KINlv5jhjJEFu2sF/TUU2PdkSNUUySa
 sd/rIV5+v3qdY2B5iKdxXug6Ay/niObQfDiryE0xYa0SPKmEygT7nRh46pyYZRpuSfTQnphSd8J
 gTUmGyNmsrHmzq70QPMJANzx3iGkMz6ZJXKaUI5f/7W1MAzaaA4KGfIzlVSCsjB5BrxMcOj9DBb
 ij53msfA14T82kOMbVOJkfcYC5nVHOy4/Sd1xdhmnonpGGRIijc4JZ5bTSupVixwuICY8i68HoT
 DNPzgZewGBII1UhmrRhYELwpkZWqkBvBJOFGkh/FlLWGarpu6RQ7UgAmolLtuH9FOn/1dJ18
X-Received: by 2002:a05:6000:4a05:b0:4ec:a2b6:3615 with SMTP id
 ffacd0b85a97d-4eca2b636c3mr1864113f8f.54.1797513680000; 
 Thu, 17 Dec 2026 05:21:20 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283edsm11846446f8f.42.2026.12.17.05.21.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:21:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Thu, 17 Dec 2026 14:21:16 +0100
Message-ID: <20261217132118.3887587-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/3] package/skeleton-init-common: add option
 to mount an overlayfs on /etc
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a read-only root filesystem, only /var can be made writable, and
only with systemd. /etc cannot be mounted from /etc/fstab or from a
systemd unit, as the init system already needs it when it starts.

Add an option to mount an overlayfs on /etc, with its upper layer on a
persistent device, for the busybox, sysvinit and systemd init systems,
as done by the overlayfs-etc image feature of openembedded-core: the
init program is moved to /usr/libexec/overlayfs-etc/init, keeping its
name as busybox selects its applet from it, and a pre-init script,
adapted from openembedded-core, is installed as /sbin/init. It mounts
the persistent device, mounts the overlayfs on /etc, optionally exposes
the original /etc read-only, and then starts the original init.

This is done in skeleton-init-common, as the pre-init does not depend
on the init system, and overlayfs support is enabled in the kernel with
a package kernel config fixup, as done for the /var overlayfs.

The persistent device must exist and be formatted, which is left to
the integration. If it cannot be mounted, the system boots with the
read-only /etc.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- shorten the Config.in help: the details are in the manual

 .../overlayfs-etc-preinit.sh                  | 39 ++++++++++++
 .../skeleton-init-common.mk                   | 63 +++++++++++++++++++
 system/Config.in                              | 52 +++++++++++++++
 3 files changed, 154 insertions(+)
 create mode 100644 package/skeleton-init-common/overlayfs-etc-preinit.sh

diff --git a/package/skeleton-init-common/overlayfs-etc-preinit.sh b/package/skeleton-init-common/overlayfs-etc-preinit.sh
new file mode 100644
index 0000000000..c97a2b5c14
--- /dev/null
+++ b/package/skeleton-init-common/overlayfs-etc-preinit.sh
@@ -0,0 +1,39 @@
+#!/bin/sh
+# BR2_ROOTFS_OVERLAYFS_ETC pre-init
+#
+# Mount an overlayfs on /etc, with its upper layer on a persistent
+# device, before starting the init system, which already needs /etc.
+#
+# Adapted from overlayfs-etc-preinit.sh.in from openembedded-core.
+
+PATH=/sbin:/bin:/usr/sbin:/usr/bin
+
+MOUNT_POINT="@MOUNT_POINT@"
+OVERLAY_DIR="${MOUNT_POINT}/overlay-etc"
+
+echo "overlayfs-etc: mounting @DEVICE@ on ${MOUNT_POINT}"
+
+mount -t proc proc /proc
+mount -t sysfs sysfs /sys
+
+if mount -n -t "@FSTYPE@" -o "@MOUNT_OPTIONS@" "@DEVICE@" "${MOUNT_POINT}"; then
+	mkdir -p "${OVERLAY_DIR}/upper" "${OVERLAY_DIR}/work"
+
+	if @EXPOSE_LOWER@; then
+		# Read-only access to the original /etc content
+		mkdir -p "${OVERLAY_DIR}/lower"
+		mount -n -o bind,ro /etc "${OVERLAY_DIR}/lower"
+	fi
+
+	mount -n -t overlay \
+		-o "lowerdir=/etc,upperdir=${OVERLAY_DIR}/upper,workdir=${OVERLAY_DIR}/work,index=off,xino=off,redirect_dir=off,metacopy=off" \
+		overlay-etc /etc ||
+		echo "overlayfs-etc: mounting the /etc overlay failed"
+else
+	echo "overlayfs-etc: mounting @DEVICE@ failed, /etc is not writable"
+fi
+
+umount /sys
+umount /proc
+
+exec @INIT@ "$@"
diff --git a/package/skeleton-init-common/skeleton-init-common.mk b/package/skeleton-init-common/skeleton-init-common.mk
index 299f2643b4..ce9d7a8c1f 100644
--- a/package/skeleton-init-common/skeleton-init-common.mk
+++ b/package/skeleton-init-common/skeleton-init-common.mk
@@ -104,4 +104,67 @@ endif
 endif
 SKELETON_INIT_COMMON_TARGET_FINALIZE_HOOKS += SKELETON_INIT_COMMON_SET_BIN_SH
 
+ifeq ($(BR2_ROOTFS_OVERLAYFS_ETC),y)
+SKELETON_INIT_COMMON_OVERLAYFS_ETC_DEVICE = $(call qstrip,$(BR2_ROOTFS_OVERLAYFS_ETC_DEVICE))
+SKELETON_INIT_COMMON_OVERLAYFS_ETC_FSTYPE = $(call qstrip,$(BR2_ROOTFS_OVERLAYFS_ETC_FSTYPE))
+SKELETON_INIT_COMMON_OVERLAYFS_ETC_MOUNT_OPTIONS = $(call qstrip,$(BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_OPTIONS))
+SKELETON_INIT_COMMON_OVERLAYFS_ETC_MOUNT_POINT = $(call qstrip,$(BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_POINT))
+
+ifeq ($(BR_BUILDING)$(BR2_ROOTFS_OVERLAYFS_ETC_DEVICE),y"")
+$(error BR2_ROOTFS_OVERLAYFS_ETC_DEVICE can't be empty)
+endif
+
+ifeq ($(BR_BUILDING)$(BR2_ROOTFS_OVERLAYFS_ETC_FSTYPE),y"")
+$(error BR2_ROOTFS_OVERLAYFS_ETC_FSTYPE can't be empty)
+endif
+
+ifeq ($(BR_BUILDING)$(BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_POINT),y"")
+$(error BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_POINT can't be empty)
+endif
+
+define SKELETON_INIT_COMMON_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_OVERLAY_FS)
+endef
+
+# /sbin/init is replaced by a pre-init mounting the /etc overlay, which
+# then starts the original init, moved to $(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT).
+# The original init keeps the "init" name, as busybox selects its applet
+# from it. A relative symlink is turned into an absolute one, so that it
+# still points to the same file from its new location. The original
+# init is only moved when /sbin/init is not the pre-init yet, so that
+# this hook can run again on rebuilds.
+SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT = /usr/libexec/overlayfs-etc/init
+
+define SKELETON_INIT_COMMON_OVERLAYFS_ETC
+	mkdir -p $(TARGET_DIR)$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_MOUNT_POINT)
+	if ! grep -qs '^# BR2_ROOTFS_OVERLAYFS_ETC pre-init$$' $(TARGET_DIR)/sbin/init; then \
+		mkdir -p $(dir $(TARGET_DIR)$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT)); \
+		rm -f $(TARGET_DIR)$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT); \
+		if [ -L $(TARGET_DIR)/sbin/init ]; then \
+			target="$$(readlink $(TARGET_DIR)/sbin/init)"; \
+			case "$${target}" in \
+			/*) ;; \
+			../*) target="/$${target#../}" ;; \
+			*) target="/sbin/$${target}" ;; \
+			esac; \
+			ln -s "$${target}" $(TARGET_DIR)$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT); \
+			rm -f $(TARGET_DIR)/sbin/init; \
+		else \
+			mv $(TARGET_DIR)/sbin/init $(TARGET_DIR)$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT); \
+		fi; \
+	fi
+	rm -f $(TARGET_DIR)/sbin/init
+	sed -e 's|@DEVICE@|$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_DEVICE)|g' \
+		-e 's|@FSTYPE@|$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_FSTYPE)|g' \
+		-e 's|@MOUNT_OPTIONS@|$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_MOUNT_OPTIONS)|g' \
+		-e 's|@MOUNT_POINT@|$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_MOUNT_POINT)|g' \
+		-e 's|@INIT@|$(SKELETON_INIT_COMMON_OVERLAYFS_ETC_INIT)|g' \
+		-e 's|@EXPOSE_LOWER@|$(if $(BR2_ROOTFS_OVERLAYFS_ETC_EXPOSE_LOWER),true,false)|g' \
+		$(SKELETON_INIT_COMMON_PKGDIR)/overlayfs-etc-preinit.sh \
+		> $(TARGET_DIR)/sbin/init
+	chmod 0755 $(TARGET_DIR)/sbin/init
+endef
+SKELETON_INIT_COMMON_TARGET_FINALIZE_HOOKS += SKELETON_INIT_COMMON_OVERLAYFS_ETC
+endif
+
 $(eval $(generic-package))
diff --git a/system/Config.in b/system/Config.in
index 05095cd3f9..fd7638a431 100644
--- a/system/Config.in
+++ b/system/Config.in
@@ -514,6 +514,58 @@ config BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW
 	  remain read-only.
 	  If unsure, say Y.
 
+config BR2_ROOTFS_OVERLAYFS_ETC
+	bool "mount an overlayfs on /etc"
+	depends on !BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW
+	depends on BR2_ROOTFS_SKELETON_DEFAULT
+	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV || BR2_INIT_SYSTEMD
+	help
+	  Make /etc writable on a read-only root filesystem, with an
+	  overlayfs whose upper layer is on a persistent device.
+
+	  /sbin/init is replaced by a script which mounts the overlay,
+	  then starts the original init. The persistent device must
+	  exist and be formatted.
+
+	  See "Writable /etc on a read-only root filesystem" in the
+	  manual.
+
+if BR2_ROOTFS_OVERLAYFS_ETC
+
+config BR2_ROOTFS_OVERLAYFS_ETC_DEVICE
+	string "persistent device"
+	help
+	  The device holding the upper layer of the /etc overlay, for
+	  example /dev/mmcblk0p3 or ubi0:data.
+
+config BR2_ROOTFS_OVERLAYFS_ETC_FSTYPE
+	string "persistent device filesystem type"
+	default "ext4"
+	help
+	  The filesystem type of the persistent device, for example
+	  ext4 or ubifs.
+
+config BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_OPTIONS
+	string "persistent device mount options"
+	default "defaults"
+	help
+	  The options used to mount the persistent device.
+
+config BR2_ROOTFS_OVERLAYFS_ETC_MOUNT_POINT
+	string "persistent device mount point"
+	default "/data"
+	help
+	  Where the persistent device is mounted. The directory is
+	  created in the root filesystem.
+
+config BR2_ROOTFS_OVERLAYFS_ETC_EXPOSE_LOWER
+	bool "expose the original /etc"
+	help
+	  Bind mount the original /etc content read-only on
+	  <mount point>/overlay-etc/lower.
+
+endif
+
 config BR2_SYSTEM_DHCP
 	string "Network interface to configure through DHCP"
 	default ""
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
