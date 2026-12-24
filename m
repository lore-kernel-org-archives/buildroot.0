Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECAF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c+4HNFXr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L0ZxZSVY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88DC140CF5;
	Thu, 24 Dec 2026 06:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1a5AFF4imrQV; Thu, 24 Dec 2026 06:56:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A48C40D05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095419;
	b=kKooIseipgiO/bwjFJUKZbIj5Ns2YWmoPnmO/No7xr4wSayGhprjRl5pn7GVt9IE8CZ5
	 dsc9vpip0dUBw70udrxdn8nhGWmlUAYjxN29iA3lNO47u5KCLn5fSptvcM+0J+vyUYcs0
	 tP15LqzsK021+3NYuHj9v7tYBpUcRqoJWGMyYB5Feoo5Hd/lSmHpITfQx5Q7b9Ubz0RmF
	 TnHfN6P2ulPZ5JcYK2DfjzvGCKKAYOS8K+9uGlPNgwt4VpsQnHp0pfO+FfeF6M/A7/qjN
	 ijiJN2RRp3LFPFaax/ynFLENu+ymZVCDjA3RfEznTp80flFvfWxiNML8zWQ6jB0ktzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZLT8zrDxF+VpNcmDZMy+N2C3CuOaETAolACCM21QhcI=;
	b=ofZv+ukJ24nWBHgbzEoYsir65WmHBVF7nyqN5mNyMU0Sw5Ke7wXw8+ch3ZyuMxAx7ATs
	 pIO1UewO9n7gBmXf21hcebCRzrOS2Y7DUkfYsAQNMZkBlAbegHeUSwukugxtG0Ep8pl6V
	 P8z2Le5+qlrVLRQwPnVykPtwSySM0hhd85QzT1onO4Xc1sLvj/gFVutN+DbOiXMbanLr3
	 NV6dYvOn0BdJKafaIsfkZ8YIe5WqT85xh+xoS5R7yos+Z7DeDJScJElAwlgwMt0aDDHr7
	 evzeDPzHAz4sBKVm34B7JesKzitFwCkJifa03ikr8Wq1/+axVog+VTNDktqhYULKy3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095419;
	bh=ZLT8zrDxF+VpNcmDZMy+N2C3CuOaETAolACCM21QhcI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c+4HNFXrYZ0OaGZ2poYgxb8XAqhFRQZDBdNO3ai0lLfJyct6DZlPy4Wqf0PqVxRrF
	 oxdaYpiGhiFQdjNuRbr+BzCm0Vrji7aQlaWN7+A6LK7B/3/YMSAuY3BwI/lFfqxnlK
	 A8EgQK6kUuvYcnAQ0RiGqwdsEgXOjkb7Adas2VATsXAMDM69KPIf2ZYN0wCJ54tWaz
	 u27VwdCth4Mndhb9S2CEX3yg80DPAp/y6QmNvzkADX4BwkW/guHCZMDppBK1YK43am
	 Ae9upwzX6ey87Y7C5X+sQYPkODvc21AfdoYcjADXIhfSIVExGq2YKEUQbe+mfBQsHJ
	 30zsrMYXdqldg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A48C40D05;
	Thu, 24 Dec 2026 06:56:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E23D12A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C869160BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmqsnShOgxDz for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E65260B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L0ZxZSVY
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E65260B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckvxINqkiOfWgckxx6LkB; Thu, 24 Dec 2026 07:56:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095415; bh=kUSIluAz84tnBRkkK+LeuVnKjq4sZJsmuWkkvRtULHA=;
 h=From:To:Subject:Date:MIME-Version;
 b=L0ZxZSVYF131hDWY7AA6yIzbMfHWjbgmrgrMFJj4Ztc/Xu/7CvZvodTzGiHr8SxwR
 QfuNb6k2D5fOi+nDj+eT9PIDacmM4XHEY6ezfnxeqkxcr4GD6x74PVlMF/xKMeZl3f
 mnz8JJxuNvhoA7sLQVYgTlSVCcAErlDZCXrRWd8M3l2c8/kERQ82fYiITsTzBLjwOn
 6Mdb7ZLJd1uSXx5RDjmFnClIZptHPL07o8i9mhLpM2EMfdXhb1T8gOp83XeeTUZjZR
 poK35KJwyffX8JNEkzu9B1naj1aPZLRxxnh2kutCwtxlZRZUrtZmKN2dc47tg3Kg3w
 1EoD9+5FvzVxA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:56:48 +0100
Message-ID: <ee3e2156c3d4ffe1b4daf2b5d662495a73eeedae.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC+kQh8qR3Zi7okawhqXQ/snIUtlLFdoNtsDrCxXQYCnOY6Cuj7amvKIByCxeyoKN6Gt7MzEvzlin3DC3XyaNViWlFcYybHninPaoI0orD6fwc6K7c+o
 sl3aHvR4lW1T9rYPBBLL6p8CmtPi82S18qDZNQESrGByXw7iUlI0Ozoha9Q0KxMfgswf0y/+a0gNyj/uLqtCOugh4u1bJxDhAy3wcjiOI0R1H/n3Mcpj57V2
 KU6qxKTTh4fGAxpsqrNRtAoIO+b1TTU8hIk4RJV2PJf/Yw/dWua5HVH7f6YjxOo+swUuiNWSD8FTFpsPO78gfQ==
Subject: [Buildroot] [PATCH 08/21] package/mali-valhall-driver: new package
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

Add the Arm kbase kernel driver for the Mali Valhall CSF GPUs (e.g.
the Mali-G610 of the RK3588), release g29p1, as found in the Rockchip
kernel (branch develop-6.12) and modified to build as an external
module against mainline kernels up to Linux 7.3.

It provides the 1.x CSF user/kernel interface that the proprietary
Mali userspace libraries of these GPUs need. The CSF firmware is
not part of the driver repository: the driver loads it from
/lib/firmware.

The driver handles the same GPUs as DRM_PANTHOR, so that kernel
driver gets disabled.

Build-tested only. Not tested on hardware yet.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/mali-valhall-driver/Config.in         | 29 +++++++++++++++++++
 .../mali-valhall-driver.hash                  |  3 ++
 .../mali-valhall-driver.mk                    | 27 +++++++++++++++++
 5 files changed, 61 insertions(+)
 create mode 100644 package/mali-valhall-driver/Config.in
 create mode 100644 package/mali-valhall-driver/mali-valhall-driver.hash
 create mode 100644 package/mali-valhall-driver/mali-valhall-driver.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 7e1a3d945b..52261d08e3 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1363,6 +1363,7 @@ F:	package/mali-bifrost-driver/
 F:	package/mali-driver/
 F:	package/mali-midgard-driver/
 F:	package/mali-utgard-driver/
+F:	package/mali-valhall-driver/
 F:	package/minicom/
 F:	package/mongoose/
 F:	package/mmc-utils/
diff --git a/package/Config.in b/package/Config.in
index 4c1b92f242..ddb1dfde7d 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -555,6 +555,7 @@ endmenu
 	source "package/mali-midgard-driver/Config.in"
 	source "package/mali-t76x/Config.in"
 	source "package/mali-utgard-driver/Config.in"
+	source "package/mali-valhall-driver/Config.in"
 	source "package/mbpfan/Config.in"
 	source "package/mdadm/Config.in"
 	source "package/mdevd/Config.in"
diff --git a/package/mali-valhall-driver/Config.in b/package/mali-valhall-driver/Config.in
new file mode 100644
index 0000000000..3846a6d734
--- /dev/null
+++ b/package/mali-valhall-driver/Config.in
@@ -0,0 +1,29 @@
+comment "mali-valhall-driver needs a Linux kernel to be built"
+	depends on BR2_aarch64 || BR2_arm
+	depends on !BR2_LINUX_KERNEL
+
+config BR2_PACKAGE_MALI_VALHALL_DRIVER
+	bool "mali-valhall-driver"
+	depends on BR2_aarch64 || BR2_arm
+	depends on BR2_LINUX_KERNEL
+	help
+	  This package builds and installs the Arm kbase Linux kernel
+	  driver for the Mali Valhall CSF GPUs (Mali-G310, G510, G610,
+	  G710), release g29p1, taken from the Rockchip kernel and
+	  modified to build against mainline kernels.
+
+	  It provides the 1.x (CSF) user/kernel interface, needed by
+	  the proprietary Mali userspace libraries of these GPUs, for
+	  example the Mali-G610 libraries of the rockchip-mali
+	  package.
+
+	  The CSF firmware is not provided: the driver loads
+	  g29p1-11eac0.mali_csffw.bin from /lib/firmware. For the
+	  Mali-G610, the rockchip-mali package installs it.
+
+	  The DRM_PANTHOR driver of the kernel, which handles the same
+	  GPUs, is disabled.
+
+	  mali-valhall-driver requires a Linux kernel >= 4.9.
+
+	  https://github.com/Benetti-Engineering/mali-valhall-driver
diff --git a/package/mali-valhall-driver/mali-valhall-driver.hash b/package/mali-valhall-driver/mali-valhall-driver.hash
new file mode 100644
index 0000000000..8bd774e221
--- /dev/null
+++ b/package/mali-valhall-driver/mali-valhall-driver.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  f8f9d05e3c7e7cea04b6b05d41dec25f1f2d95e91279437fb1b7cd2adeeb9064  mali-valhall-driver-afe88cd6c809f30e7ee1be3e510a318c5b0e5e7b.tar.gz
+sha256  4603226ad89dbfb61907e8fc2faaf3bc4488856d46182dbe2488e4686d7a7222  LICENSE
diff --git a/package/mali-valhall-driver/mali-valhall-driver.mk b/package/mali-valhall-driver/mali-valhall-driver.mk
new file mode 100644
index 0000000000..51917ed12f
--- /dev/null
+++ b/package/mali-valhall-driver/mali-valhall-driver.mk
@@ -0,0 +1,27 @@
+################################################################################
+#
+# mali-valhall-driver
+#
+################################################################################
+
+MALI_VALHALL_DRIVER_VERSION = afe88cd6c809f30e7ee1be3e510a318c5b0e5e7b
+MALI_VALHALL_DRIVER_SITE = $(call github,Benetti-Engineering,mali-valhall-driver,$(MALI_VALHALL_DRIVER_VERSION))
+MALI_VALHALL_DRIVER_LICENSE = GPL-2.0
+MALI_VALHALL_DRIVER_LICENSE_FILES = LICENSE
+MALI_VALHALL_DRIVER_MODULE_SUBDIRS = drivers/gpu/arm/valhall
+
+# Name of the CSF firmware file the driver loads from /lib/firmware,
+# which another package provides
+MALI_VALHALL_DRIVER_FIRMWARE = g29p1-11eac0.mali_csffw.bin
+
+define MALI_VALHALL_DRIVER_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_SYNC_FILE)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PM_DEVFREQ)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_THERMAL)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_THERMAL)
+	$(call KCONFIG_DISABLE_OPT,CONFIG_DRM_PANTHOR)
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
