Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E024606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JWJ2fNcw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dHOJ2kg3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C3C88071B;
	Thu, 24 Dec 2026 06:56:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w9VAp_jDBVp0; Thu, 24 Dec 2026 06:56:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 22B9A8078C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095418;
	b=jI6t+bkJFraVSicYbMrJfphVNncKPhOfrumFwpHMGqTELmghinw5DM/R7X12cMsMlewh
	 kYOnKlt2KEcqgjhT8Tvg8RQSNem6FcsKvWRQ4a8kBQEYQ4mqZMOsfbiPvIDUUnI1YpE6r
	 ERzM14+azxsYQH+R9rRqc2P1w2sVkwX3ELv92/G2Mv0Vv+TpH3rAFj6UI8RTNlc+F5Qx2
	 ujptf44SRmpF+Lmj9x7lJtH8s6kElCwmbJrby7jLvUxUgBb/C0wjs6q5sNYKS33Cfj//X
	 7dc3upITJ4j0NEFbwzMG/gjpEVQQ90OoLtQpOA6hnPtZCWFu5vQFz8/aF0g2jqz7QRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lM7ICpuekE/FzTORp4hJjUXjlWDtDmDrW9MYkyYlfOI=;
	b=OZ2TUMLaaHfOGOlYATmIrf+8T33EPT05sKwDIz82zVIbQ8z0u6Yvu1VwQQMwPVnYYnhe
	 AlLtfQMPOUT9m4pAropeusXkWuS1nsyKJ5BDYc3lCPi+F5d0yYnnTgwxyZJhMZGcuacWp
	 f+hIpIlS67fqPNuGP34oQJAh+ziMJ0XKziNvQrJxNgCmnHmZlIdfSIMJVMrDq2YVEBR87
	 WeOQrtEeUWAMzcip4JE7+nyu134A9Ut4aFuqLQw/QKMN0CgsnnG6YmhlfESmqhbpz5Jg+
	 epMYp35x2YOTUsEfVfLWsvCW/VuMvDyrT7R0kXlIr0F4gINQlYZ69oik3uEPbu657Rw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095418;
	bh=lM7ICpuekE/FzTORp4hJjUXjlWDtDmDrW9MYkyYlfOI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JWJ2fNcw0ebm2SInBPL7v9kzimpdsSSn4pRViPvWX2S9KRVzcaoFoTztVQNz14TW5
	 U0k5blyV9uf3S4QFn/KgARTAuef4yRUiM9QRGmflGK1XrqIb10+YWlrB1sVpaQzKoR
	 /4bBFiGmkA/WIlxrhxP2b3he2+mB/a/3TMFU53xHPNjUhnHepvK+eoxnP/o49z33kR
	 gL5Qhgxwzs3wL2cVJus8AQky0kEbZ1swDzFRiAxm7tOv8CBqse85uEwPSShSeBIyYW
	 uJv9mh3nIZCH/lW2m+zv2aliLWDgRL9besvlpPrvE8Nfs/xcIjnX2P+68lTJ0NsROx
	 jevQcxRCqNMEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 22B9A8078C;
	Thu, 24 Dec 2026 06:56:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 97DCF3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 89ADA60BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s_HZJV1pCH1w for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4198D60B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dHOJ2kg3
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4198D60B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:54 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckvxINqkiOfWgckvx6LjF; Thu, 24 Dec 2026 07:56:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095413; bh=w98ZbSBP/d9nRxHJ8a5kid5peBHCRy+4FZRjT5I3E7Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=dHOJ2kg3zzb9crL5hF2fFEqDUuF7wILkv+FNb0brRPdeaNT6y0+ebIm8E1nZAjXfG
 /dZb4jX3YtQanlBKdd1DM6hd4KbHZ+H+br3ZJdF6NAp2hFhFgpj+2KBr7a39xjVI55
 h06pORwLDJcGTg3xDSx4T5zjb9n8IYSNr92r6EJ+10WRrfWoH9ueRcGJrM7ZRPTVL7
 ki1SPLiVu9+uuSxXIdLENWdcX0ug3aASJfTo8R+C30QJ6cNzuqoZvddD66Hv9a9e5H
 SeBp6ogz9eoXChQ9ghtC8lYnsKCYkbsf3yaNvsZ7BqIKKfq0yFbM4mJznrSIqJoFZ9
 PF58huzwz5htw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:56:46 +0100
Message-ID: <ff298421c8cfb5d00677e383ab056146ba628080.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFf0aUalufsCJGBRsg9LMRKH6udqGn7is3gpk8LEbovKxp3oaPFXgTwtEcLu7FOdUOXSSdaMsWqU7R1XA4DD/owwIL4y7iMbrai4rb2SULBaY17PHK4q
 KYz8JifM/f2sphIOSrMlSGYqSegPCDgUsa+GkcQg3CGkYVnaX74hla+y0o1aW7CWOyy7bPtqwwYLiVJE1OAFO1KwOdB4t+UZTb/vDPQdZVSAJ1CGVMTR5Gh6
 Rb8dcHbafEvDeqECFAkBsLYHk+bEpSW2icBvSw1h1jTCW+3J+GlpMye/6gF61ufoVf13QXOidFbdy0fViRG9Nw==
Subject: [Buildroot] [PATCH 06/21] package/mali-midgard-driver: new package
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

Arm kbase kernel driver for the Mali Midgard GPUs, release r18p0, taken
from the Rockchip kernel and modified to build as an external module
against mainline kernels.

Rockchip changed the job (atom) layout of the user/kernel interface in
this release without changing its version, so the Rockchip Midgard
userspace libraries (Mali-T760, Mali-T860) only work with this driver
and not with mali-driver. The driver also accepts the 48 byte atoms of
the older r14p0 libraries.

The driver handles the same GPUs as DRM_PANFROST, so that kernel
driver gets disabled.

Tested with Linux 7.3.8 on an Asus Tinker Board (RK3288), with the r14p0
and r18p0 Mali-T760 libraries, and on a RockPro64 (RK3399), with the
r18p0 Mali-T860 library.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/mali-midgard-driver/Config.in         | 26 +++++++++++++++++++
 .../mali-midgard-driver.hash                  |  3 +++
 .../mali-midgard-driver.mk                    | 21 +++++++++++++++
 5 files changed, 52 insertions(+)
 create mode 100644 package/mali-midgard-driver/Config.in
 create mode 100644 package/mali-midgard-driver/mali-midgard-driver.hash
 create mode 100644 package/mali-midgard-driver/mali-midgard-driver.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index de6f0a3876..ef1841bc4f 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1360,6 +1360,7 @@ F:	package/libtraceevent/
 F:	package/libtracefs
 F:	package/linux-tools/linux-tool-rtla.mk.in
 F:	package/mali-driver/
+F:	package/mali-midgard-driver/
 F:	package/mali-utgard-driver/
 F:	package/minicom/
 F:	package/mongoose/
diff --git a/package/Config.in b/package/Config.in
index b8849b5ec5..b2fdfb643b 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -551,6 +551,7 @@ endmenu
 	source "package/luksmeta/Config.in"
 	source "package/lvm2/Config.in"
 	source "package/mali-driver/Config.in"
+	source "package/mali-midgard-driver/Config.in"
 	source "package/mali-t76x/Config.in"
 	source "package/mali-utgard-driver/Config.in"
 	source "package/mbpfan/Config.in"
diff --git a/package/mali-midgard-driver/Config.in b/package/mali-midgard-driver/Config.in
new file mode 100644
index 0000000000..0062f7d9f6
--- /dev/null
+++ b/package/mali-midgard-driver/Config.in
@@ -0,0 +1,26 @@
+comment "mali-midgard-driver needs a Linux kernel to be built"
+	depends on BR2_aarch64 || BR2_arm
+	depends on !BR2_LINUX_KERNEL
+
+config BR2_PACKAGE_MALI_MIDGARD_DRIVER
+	bool "mali-midgard-driver"
+	depends on BR2_aarch64 || BR2_arm
+	depends on BR2_LINUX_KERNEL
+	help
+	  This package builds and installs the Arm kbase Linux kernel
+	  driver for the Mali Midgard GPUs, release r18p0, taken from
+	  the Rockchip kernel and modified to build against mainline
+	  kernels.
+
+	  Rockchip changed the user/kernel interface of this release,
+	  so it is the driver needed by the Rockchip Midgard userspace
+	  libraries (Mali-T760 and Mali-T860) of the rockchip-mali
+	  package, which do not work with mali-driver. It also accepts
+	  the job layout of the older r14p0 libraries.
+
+	  The DRM_PANFROST driver of the kernel, which handles the
+	  same GPUs, is disabled.
+
+	  mali-midgard-driver requires a Linux kernel >= 6.13.
+
+	  https://github.com/Benetti-Engineering/mali-midgard-driver
diff --git a/package/mali-midgard-driver/mali-midgard-driver.hash b/package/mali-midgard-driver/mali-midgard-driver.hash
new file mode 100644
index 0000000000..be2597194a
--- /dev/null
+++ b/package/mali-midgard-driver/mali-midgard-driver.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  5cc6fac6aac7523e1c34705f353ecc548b714c23f81dbed7de762a91e8c5fc47  mali-midgard-driver-b4248fd83f339a7d49f2a0e52a7319cf9cbde408.tar.gz
+sha256  4603226ad89dbfb61907e8fc2faaf3bc4488856d46182dbe2488e4686d7a7222  LICENSE
diff --git a/package/mali-midgard-driver/mali-midgard-driver.mk b/package/mali-midgard-driver/mali-midgard-driver.mk
new file mode 100644
index 0000000000..e1d1e11861
--- /dev/null
+++ b/package/mali-midgard-driver/mali-midgard-driver.mk
@@ -0,0 +1,21 @@
+################################################################################
+#
+# mali-midgard-driver
+#
+################################################################################
+
+MALI_MIDGARD_DRIVER_VERSION = b4248fd83f339a7d49f2a0e52a7319cf9cbde408
+MALI_MIDGARD_DRIVER_SITE = $(call github,Benetti-Engineering,mali-midgard-driver,$(MALI_MIDGARD_DRIVER_VERSION))
+MALI_MIDGARD_DRIVER_LICENSE = GPL-2.0
+MALI_MIDGARD_DRIVER_LICENSE_FILES = LICENSE
+MALI_MIDGARD_DRIVER_MODULE_SUBDIRS = drivers/gpu/arm/midgard
+
+define MALI_MIDGARD_DRIVER_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_SYNC_FILE)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PM_DEVFREQ)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND)
+	$(call KCONFIG_DISABLE_OPT,CONFIG_DRM_PANFROST)
+endef
+
+$(eval $(kernel-module))
+$(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
