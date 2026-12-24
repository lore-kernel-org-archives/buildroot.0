Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6820B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k+E0JXwC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TC3pMjdc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4029540CDC;
	Thu, 24 Dec 2026 06:57:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77V6Gvrplcx2; Thu, 24 Dec 2026 06:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 17F8F40D18
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095422;
	b=XdLxzWpJTntzpz2P4MRHmPM6x3LShtLf20xLi9WUNULqMPdb9PeTxB8vOw4ZhyAgh5DK
	 3AsxlJKGs3KnP+Pyfe8mjgl5ilNQW50CGW66BZTzNjvoRDjdaK6u+dmUKQXxS3VKP4Nie
	 P0pzW6sMctUitDA1edmPV3/7Ujklck0uHUssgN/WXddfBnZvGMiUNTJZ0uR22sz5p4vrb
	 zG4Ba6pSIwQZeaXR8wseVnMIALgxGqIN1sUrkhZ0Lf/8i79o2E5iAmDpSxNiCrl359rkF
	 jcUZyF0YC0Rxvs1G97Je83sXAxyq51STlMTnO7HKJ0VY7ZQnmduIF9Iu058Bcap44xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=go4En43QzJLJiMNHPrvuprZfwLxi+xr+cB6eBFrgNYI=;
	b=CUVxy+xwHOmc5Kp5m3JWmHQJs9T564EmeokxHrCDGqHZu+A0E4vprFB7N9UBsz0FNFyk
	 MMRUkutOkL4aJvrJTqTXz1cz+42PqOZj2UTAZXpVlQoat9JP6gola1uhNa21wYKBBsD21
	 ECaOah2PT2XeEFKxs3QEHKrU9SlFm/NAo3aRNnP709CoB+mcsHBXk3fsOvQ9mlYolkPGN
	 YXBBrf2Q5Nhv9JtDAGv+janQxOdCKD/8sRKKqA+1DMbbjd48TVeQXD3+nG6FdHWdlE2a4
	 PLj8A6sXl107jJTcsjS1QdFwH/oaHAXv9pHiVetPnxBPKpkd3xCHxxNJuUtAYMU1ZmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095422;
	bh=go4En43QzJLJiMNHPrvuprZfwLxi+xr+cB6eBFrgNYI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k+E0JXwCCYPYkIJBtQjscoWc4/A/VnuSCrSRoblA7ZikTgZgHl0T0Zv0SamCz1j31
	 YcIAH80v3om9zVRQsgQNBhNWfiIW6IaX8g3Os+m1PAAdT9ASFzCiUhqzEMcf714OR0
	 ZWz5QFCa9W0N0whRPezsmNmgk6LlnwDAP4e/9RFqdtdz+cY3fpO4WPFLQPzLjBYpKF
	 ZaNgbYR3z8jaZhvGCPH1ThkeTDqK1GT0osPYEtZ+LEhSs6cDqByf2jZzKbox7U9uxw
	 c/EqHMTuQdcgrLIdJRiTFOOYV58PGUmU6WSfM0xtYXw/Lyxpt4xE9y7d6GNuKz/eCN
	 uFLfBiK/1w7ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17F8F40D18;
	Thu, 24 Dec 2026 06:57:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CF0412A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C123C60BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WAUiDjCzSPlc for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6477F60B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TC3pMjdc
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6477F60B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckvxINqkiOfWgckwx6Ljl; Thu, 24 Dec 2026 07:56:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095414; bh=dmXYoGIxiBjDWfYbmEtTrNuAvopDp3nVjgCcC/23Hgo=;
 h=From:To:Subject:Date:MIME-Version;
 b=TC3pMjdcbyAICvDkTfUniZGZqkAX+nnOU2E56hoMr6XCn8uozhnR2fD0KgfWfjvEQ
 r6t7odzLby1cZsaJFcNXK36cvaV+cBQhdnxsYVfjAKpW3HmRDSl9teUn+8DioihZri
 qw2t0iw3u+vaWM1g5sbnnK+EaRGVuYscrmgkDhig6sqBAUeeo1WXq6a7CCkJ29r75r
 B1n4ibEAOu3XfR9PztMKU2i3r7CtzHgRgxrbLOINQIgsmd3u2yFfIRWCma4yV0UYF9
 AVv0nc6sD1xj9hHTwLWULctpAuZ4N3cbpwcnq5WpwyU1kWhNSxNVqU+wGprYu8VxQv
 Jv3nd/Odmer+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:56:47 +0100
Message-ID: <515bdadbb9fbd4001a36dfd3e4b5745a0953e37f.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHMlTl2PJ5dKlOk7rahrvrHRMMi82sAYc+K1b+R7rCYqygBxYemanl0bnbtry7Br1nmLTfk4PYjcuspo8tmQWlxflxvZpWwOF0TZ3c2VAUmD0X8cuVJL
 Bj/KZeddcrsxP4Ja8jXrF6W7uzqNLj66Wh5ePpcf0g4RBpc0tnLgb4BGGEmvPVm4iTI9X/R+8MxpWfTwfufL0+G3+mNzJfWzNJyX/0d6IEV5vWfNROSThGfP
 MrclqZLR6LUASbLKxaiu1l0SzQ7aChD7SiqpHs3cKhS4lQiRunv2zrCmAnDxN4QzwZEMQMm8CRBuLGc2JZ38SA==
Subject: [Buildroot] [PATCH 07/21] package/mali-bifrost-driver: new package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Arm kbase kernel driver for the Mali Bifrost GPUs, release
g29p1, as found in the Rockchip kernel (branch develop-6.12) and
modified to build as an external module against mainline kernels up
to Linux 7.4, and to support the Allwinner SoCs.

Unlike package/mali-driver (r8p0, user/kernel interface 10.6), it
provides the 11.x job manager interface that recent proprietary Mali
userspace libraries need.

The driver handles the same GPUs as DRM_PANFROST, so that kernel
driver gets disabled.

Tested on:
- Rockchip PX30 EVB (Mali-G31), Rockchip g24p0 library
- Rockchip RK3562 EVB2 (Mali-G52), Rockchip g24p0 library
- Rongpin PRO T507 (Allwinner T507, Mali-G31), Allwinner r20p0 library

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/mali-bifrost-driver/Config.in         | 25 +++++++++++++++++++
 .../mali-bifrost-driver.hash                  |  3 +++
 .../mali-bifrost-driver.mk                    | 23 +++++++++++++++++
 5 files changed, 53 insertions(+)
 create mode 100644 package/mali-bifrost-driver/Config.in
 create mode 100644 package/mali-bifrost-driver/mali-bifrost-driver.hash
 create mode 100644 package/mali-bifrost-driver/mali-bifrost-driver.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index ef1841bc4f..7e1a3d945b 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1359,6 +1359,7 @@ F:	package/libtirpc/
 F:	package/libtraceevent/
 F:	package/libtracefs
 F:	package/linux-tools/linux-tool-rtla.mk.in
+F:	package/mali-bifrost-driver/
 F:	package/mali-driver/
 F:	package/mali-midgard-driver/
 F:	package/mali-utgard-driver/
diff --git a/package/Config.in b/package/Config.in
index b2fdfb643b..4c1b92f242 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -550,6 +550,7 @@ endmenu
 	source "package/lsuio/Config.in"
 	source "package/luksmeta/Config.in"
 	source "package/lvm2/Config.in"
+	source "package/mali-bifrost-driver/Config.in"
 	source "package/mali-driver/Config.in"
 	source "package/mali-midgard-driver/Config.in"
 	source "package/mali-t76x/Config.in"
diff --git a/package/mali-bifrost-driver/Config.in b/package/mali-bifrost-driver/Config.in
new file mode 100644
index 0000000000..ec2aaf10d3
--- /dev/null
+++ b/package/mali-bifrost-driver/Config.in
@@ -0,0 +1,25 @@
+comment "mali-bifrost-driver needs a Linux kernel to be built"
+	depends on BR2_aarch64 || BR2_arm
+	depends on !BR2_LINUX_KERNEL
+
+config BR2_PACKAGE_MALI_BIFROST_DRIVER
+	bool "mali-bifrost-driver"
+	depends on BR2_aarch64 || BR2_arm
+	depends on BR2_LINUX_KERNEL
+	help
+	  This package builds and installs the Arm kbase Linux kernel
+	  driver for the Mali Bifrost GPUs (Mali-G31, G51, G52, G71,
+	  G72, G76), release g29p1, taken from the Rockchip kernel and
+	  modified to build against mainline kernels.
+
+	  It provides the 11.x (job manager) user/kernel interface,
+	  needed by recent proprietary Mali userspace libraries, for
+	  example the g24p0 libraries from rockchip-mali and the
+	  Mali-G31 libraries from sunxi-mali.
+
+	  The DRM_PANFROST driver of the kernel, which handles the
+	  same GPUs, is disabled.
+
+	  mali-bifrost-driver requires a Linux kernel >= 4.9.
+
+	  https://github.com/Benetti-Engineering/mali-bifrost-driver
diff --git a/package/mali-bifrost-driver/mali-bifrost-driver.hash b/package/mali-bifrost-driver/mali-bifrost-driver.hash
new file mode 100644
index 0000000000..aabdd1bfeb
--- /dev/null
+++ b/package/mali-bifrost-driver/mali-bifrost-driver.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  0b0d9851121cd6243271dfae99115dbc554aac2ce370470f91ea07a2f6cfeaf4  mali-bifrost-driver-6900f69f8536afe3153a6ee7a694ab552382b428.tar.gz
+sha256  4603226ad89dbfb61907e8fc2faaf3bc4488856d46182dbe2488e4686d7a7222  LICENSE
diff --git a/package/mali-bifrost-driver/mali-bifrost-driver.mk b/package/mali-bifrost-driver/mali-bifrost-driver.mk
new file mode 100644
index 0000000000..b1b3002ae2
--- /dev/null
+++ b/package/mali-bifrost-driver/mali-bifrost-driver.mk
@@ -0,0 +1,23 @@
+################################################################################
+#
+# mali-bifrost-driver
+#
+################################################################################
+
+MALI_BIFROST_DRIVER_VERSION = 6900f69f8536afe3153a6ee7a694ab552382b428
+MALI_BIFROST_DRIVER_SITE = $(call github,Benetti-Engineering,mali-bifrost-driver,$(MALI_BIFROST_DRIVER_VERSION))
+MALI_BIFROST_DRIVER_LICENSE = GPL-2.0
+MALI_BIFROST_DRIVER_LICENSE_FILES = LICENSE
+MALI_BIFROST_DRIVER_MODULE_SUBDIRS = drivers/gpu/arm/bifrost
+
+define MALI_BIFROST_DRIVER_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_SYNC_FILE)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PM_DEVFREQ)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_THERMAL)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_THERMAL)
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
