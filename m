Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCBC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bg5HDRSe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GLavIIU6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEC8D40CCD;
	Thu, 24 Dec 2026 06:56:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6hzbIpKzrC0; Thu, 24 Dec 2026 06:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D656A40CD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095417;
	b=RqL/rjxgyaD8imj0b2FS5s2X1AzH/HO02rRV8X+t4jaN4G/cyBRXntwy3O+7+HeEV5J4
	 gaPEwXX/sDaiz/+T35qr5OHqHKuptsdmQ5hx8U9AKYhnwYVRxtq/PO26Ca0U7l+z9duW8
	 aoRk+DdfxVPKItepvtJnsTiBYdouBgRZJORFvp6sbTDouK5MDgEaGuGCYSAWTIP597Grq
	 +qbZjOarpDQgokKasAe0Rdkj+/W0q4SYkeFP0BNe3Qpeec3HhLg9xedxQRP8Kwcxmri4L
	 mJNfvJTORzU2kvkbdX7padkS8k2KTPVDS7La4tEadSc4orWpF5aq0+pONxpC32jJI+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=C/PnZ+l7U2h9y7xuE7rTJP29igJ5QLybfxfpp7Q4wb4=;
	b=j6cfagGwLi9EKCKN19cNiUAUvfGPIdD3Zl2TvcZ1zzKjGyUMNsNrN2PtIRvhGOCsah23
	 vjKKneRLaTCBRu0sqUtSr7L71v0T9Lp63r3ziwnvLCjmoeN6hySnUml1Up/xiTzpSRwH5
	 WYidtNZGKmCY2z1bQW/EcJTFmtn1Sq0KmfFfupHaYGrI2t27w+TjRsNdNs8JtYabo9R2f
	 oVWVM8wfxvhe2JLVZsLMX5SurPRYMovCsCfBNUVrrHIDHj+LgmEmi7EJIy9jH6CN9RTSv
	 DT3Ynb3420KcaAagl7CZWKH/OAddjITrS0CF58ieISHVTDOlgRMuciNhmoafBlh05RQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GLavIIU6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095416;
	bh=C/PnZ+l7U2h9y7xuE7rTJP29igJ5QLybfxfpp7Q4wb4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bg5HDRSek9evKQdCFo0UZzzeJwr3Op3B/R4AVn2374fycys4sukMNUrGxnalwa/QB
	 v92g0eC87DHe5jU/zEd6n4auymevNzUBG30euHNhCpcUIS2+1DIF1QmHDeKtfjSjxQ
	 HlxovAjIfExiEImr09XDbkSFuwfD9YI+GpjnMKVIxpty8UOnfYnM1Wi4+Da4Azh0ON
	 pUfNtmF9s7QM1OVHnUe4BS3tC80sH2iiZZ80XAm8asA1UtnuOdCPwS7ZcL1oSbM4cS
	 t+8vVxzz1Joj0WbwDvoabeE4keM8op/oSskUUvvmuRN1u7oDypMzH45uaHj8nG9xl7
	 Oe2BvT8UiLtvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D656A40CD4;
	Thu, 24 Dec 2026 06:56:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C46322A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B643E40CD4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpnO6xKj_IAO for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 839C940CCD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GLavIIU6
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 839C940CCD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckvxINqkiOfWgckvx6Lii; Thu, 24 Dec 2026 07:56:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095413; bh=n90Zv1oX8PPOga4zYNjWuY5/ZmUH0i1efQ0M/qp/cP8=;
 h=From:To:Subject:Date:MIME-Version;
 b=GLavIIU6jJK2Zrh3/V9QNGDFwh7aAfE0xnoJIZ68b82/m1h9FGViAe3yjGJbOCs1d
 /r172gl6XaR4jfeRbC/Z63sUsBwirDAtqLYN3dwOVRESuzFeHK0WU40u+WY9ndcHbf
 rzG8e/PBRYIYPhsCXF48h7/2LpyKZMamyx3n+n2QZaRt17mo5rxtHlQwkIUK7FLJK/
 NjADkBdXccynEpz9+oFVpVSLAipt77wQMLA/POeKXtxTB241hdhYqM5JMUqCFm5LIP
 btdGVJeSE068Q0l0hHe4rBpGpWOcPkUQh9UykwKIMsxP4u20fGyE/IV0f9fI42QQtL
 3gKtIV4Aw+E4w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:56:45 +0100
Message-ID: <de1a5a9f3a60b9414a8423df76ae6266bf09fab0.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFf0aUalufsCJGBRsg9LMRKH6udqGn7is3gpk8LEbovKxp3oaPFXgTwtEcLu7FOdUOXSSdaMsWqU7R1XA4DD/owwIL4y7iMbrai4rb2SULBaY17PHK4q
 KYz8JifM/f2sphIOSrMlSGYqSegPCDgUsa+GkcQg3CGkYVnaX74hla+y0o1aW7CWOyy7bPtqwwYLiVJE1OAFO1KwOdB4t+UZTb/vDPQdZVSAJ1CGVMTR5Gh6
 Rb8dcHbafEvDeqECFAkBsLYHk+bEpSW2icBvSw1h1jTCW+3J+GlpMye/6gF61ufoVf13QXOidFbdy0fViRG9Nw==
Subject: [Buildroot] [PATCH 05/21] package/mali-utgard-driver: new package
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

Arm Linux kernel driver for the Mali Utgard GPUs (Mali-400 and
Mali-450), release r5p0 with the Rockchip changes, taken from the
Rockchip kernel and modified to build as an external module against
mainline kernels.

It provides the Utgard user/kernel interface version 900, which the
proprietary Utgard r7p0 (Rockchip) and r8p1 (Allwinner) userspace
libraries check for.

The GPU clocks and supply are only enabled by the devfreq code of the
driver, so enable devfreq and its simple_ondemand governor, and disable
the lima driver, which binds to the same device tree node.

Build-tested with Linux 7.3.8 on arm (Mali-400) and Linux 7.3.9 on
arm64 (Mali-450). Not tested on hardware yet.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/mali-utgard-driver/Config.in          | 22 +++++++++++++++++++
 .../mali-utgard-driver.hash                   |  3 +++
 .../mali-utgard-driver/mali-utgard-driver.mk  | 22 +++++++++++++++++++
 5 files changed, 49 insertions(+)
 create mode 100644 package/mali-utgard-driver/Config.in
 create mode 100644 package/mali-utgard-driver/mali-utgard-driver.hash
 create mode 100644 package/mali-utgard-driver/mali-utgard-driver.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 7d5f35abe6..de6f0a3876 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1360,6 +1360,7 @@ F:	package/libtraceevent/
 F:	package/libtracefs
 F:	package/linux-tools/linux-tool-rtla.mk.in
 F:	package/mali-driver/
+F:	package/mali-utgard-driver/
 F:	package/minicom/
 F:	package/mongoose/
 F:	package/mmc-utils/
diff --git a/package/Config.in b/package/Config.in
index 33d1cb66b8..b8849b5ec5 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -552,6 +552,7 @@ endmenu
 	source "package/lvm2/Config.in"
 	source "package/mali-driver/Config.in"
 	source "package/mali-t76x/Config.in"
+	source "package/mali-utgard-driver/Config.in"
 	source "package/mbpfan/Config.in"
 	source "package/mdadm/Config.in"
 	source "package/mdevd/Config.in"
diff --git a/package/mali-utgard-driver/Config.in b/package/mali-utgard-driver/Config.in
new file mode 100644
index 0000000000..502ae7838c
--- /dev/null
+++ b/package/mali-utgard-driver/Config.in
@@ -0,0 +1,22 @@
+comment "mali-utgard-driver needs a Linux kernel to be built"
+	depends on BR2_aarch64 || BR2_arm
+	depends on !BR2_LINUX_KERNEL
+
+config BR2_PACKAGE_MALI_UTGARD_DRIVER
+	bool "mali-utgard-driver"
+	depends on BR2_aarch64 || BR2_arm
+	depends on BR2_LINUX_KERNEL
+	help
+	  This package builds and installs the Arm Linux kernel driver
+	  for the Mali Utgard GPUs (Mali-400 and Mali-450), release
+	  r5p0 with the Rockchip changes, taken from the Rockchip
+	  kernel and modified to build against mainline kernels.
+
+	  It provides the Utgard user/kernel interface version 900,
+	  needed by the Utgard libraries from rockchip-mali (r7p0)
+	  and the Mali-400 libraries from sunxi-mali (r8p1).
+
+	  The DRM_LIMA driver of the kernel, which handles the same
+	  GPUs, is disabled.
+
+	  https://github.com/Benetti-Engineering/mali-utgard-driver
diff --git a/package/mali-utgard-driver/mali-utgard-driver.hash b/package/mali-utgard-driver/mali-utgard-driver.hash
new file mode 100644
index 0000000000..3eded942a9
--- /dev/null
+++ b/package/mali-utgard-driver/mali-utgard-driver.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  5f6b09df47b74b404b5faef5d6d2498e47a5fd8b8a43a69dbd6f7d3fb8321299  mali-utgard-driver-363d98ba3bbd3d5151b7cb2591686345f56ca133.tar.gz
+sha256  4603226ad89dbfb61907e8fc2faaf3bc4488856d46182dbe2488e4686d7a7222  LICENSE
diff --git a/package/mali-utgard-driver/mali-utgard-driver.mk b/package/mali-utgard-driver/mali-utgard-driver.mk
new file mode 100644
index 0000000000..20373ec1d9
--- /dev/null
+++ b/package/mali-utgard-driver/mali-utgard-driver.mk
@@ -0,0 +1,22 @@
+################################################################################
+#
+# mali-utgard-driver
+#
+################################################################################
+
+MALI_UTGARD_DRIVER_VERSION = 363d98ba3bbd3d5151b7cb2591686345f56ca133
+MALI_UTGARD_DRIVER_SITE = $(call github,Benetti-Engineering,mali-utgard-driver,$(MALI_UTGARD_DRIVER_VERSION))
+MALI_UTGARD_DRIVER_LICENSE = GPL-2.0
+MALI_UTGARD_DRIVER_LICENSE_FILES = LICENSE
+MALI_UTGARD_DRIVER_MODULE_SUBDIRS = drivers/gpu/arm/mali400/mali
+
+# The GPU clocks and supply are only enabled by the devfreq code
+define MALI_UTGARD_DRIVER_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_SYNC_FILE)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_PM_DEVFREQ)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND)
+	$(call KCONFIG_DISABLE_OPT,CONFIG_DRM_LIMA)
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
