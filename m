Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DF9606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 08:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c1e/xH1E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E3824050C;
	Mon, 30 Nov 2026 08:22:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDrW8hNIZxNK; Mon, 30 Nov 2026 08:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 739144051C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796026951;
	b=q1yjNgX9Quta/zZZl38r+CPGlaaHjQ3OewHn6zBfCwYPtjhlVU75kE0kQbd9a0xXtrfK
	 LLIisT1yjzNwR58nWMB3lzFj/+cOLcxWn6HUEXWcywm6BOA1g0ULQOSKfKxBGaVspbMBw
	 z8u5KMb8CCHYWjLaR9ZIKAL7rgrW16/WjcOl93piX3mj49QytRqGztyTQyMa4Uu9JN4of
	 WxpeaZ22zrWss1qGiwJkDE6qAsq41NApaTYxwgHF7ErVUvVtF14ESRqEIVwmtBwC/cWXO
	 WFSmKqZL7kJj41qXmb5enzQwe3AcJq04QjqqST2WHzpkRSv26eQoeqTaAF6ra4YWjXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796026951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:To:Cc:
	 Message-ID:Date:MIME-Version:Feedback-ID:X-SES-Outgoing:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SCo4QJ1gTmiSmNm5RzdYAoEcFRluNHG38l0TUYdgD0o=;
	b=H5QqiyjcB9xK1xD1VyNyh/HN0EDPlBhBqG2Dh7zJDOsy8jvwJ7VcjyXWBKkrDcs3CdeM
	 f9w+kZHuGtgfb2ZnCLhRmEtbHcwn5dh8nDz7wHsukThBCZOEET2dnAtKRGCJX0GXb+gXV
	 2my02jRUafft04yGBN9uPSqJzh/ZxCkHLUxnMbFDGgrJEqxY50pJghTjzD4nEZc3LSLNT
	 gUtq/Fj7+I1zT/Sqd5mCMjeNiZ4tYKwFSASWL+6+baz3/FOI6Hb0zLhabyLaEcr+/7XsF
	 cG01qUKGdaqhaqqkf+357B08VIh1pRDspJM4lyT8NzE8m9sYZqORefmWTLXZVG7EUKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796026951;
	bh=SCo4QJ1gTmiSmNm5RzdYAoEcFRluNHG38l0TUYdgD0o=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=c1e/xH1EsMncEazNmOh21BxxFDJBZ5DMzRlLQtomVDFdL2vdpakJVqMoLDiM4erq3
	 1+5hcGwTPuh+CTcpOYjW+FLmFFtgJ1P1OhcTJkv2zrS7UhCE3DaQTFZ1f0do/qv7Bv
	 R0SF8AwIkzA0glnWX3lK8KabUKgQBuK7X7ZWxH1UT9gCkZ0+lh5rgGb12Clsq8bit/
	 bsyOhpO3tFa9x/Rsbd1nHXrRZItG46lneXFfFSlbtW956HDXmnd+PT1UEuQO1Pq3CE
	 hwt8nl6r2IIppnAgItzpdoJTjrfKUvC2WmahZAtUeRGkwkbo1NBihfw1ni3sp1g5RA
	 kMOGr4xlUXY8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 739144051C;
	Mon, 30 Nov 2026 08:22:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CDB4712
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:22:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0114160673
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:22:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jxSaK09Ds2Qx for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 08:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F188605DA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=24.110.104.197;
 helo=i104-197.smtp-out.amazonses.com;
 envelope-from=010001a22b8c5383-72142880-7efc-494e-b6d5-27cdead52750-000000@mail.agentmail.to;
 receiver=<UNKNOWN> 
Received: from i104-197.smtp-out.amazonses.com
 (i104-197.smtp-out.amazonses.com [24.110.104.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7F188605DA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:22:27 +0000 (UTC)
To: buildroot@buildroot.org
Cc: geomatsi@gmail.com
Message-ID: <010001a22b8c5383-72142880-7efc-494e-b6d5-27cdead52750-000000@email.amazonses.com>
Date: Mon, 30 Nov 2026 08:22:26 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.11.30-24.110.104.197
Subject: [Buildroot] [PATCH 1/1] package/s9082c: new package for SmartChip
 S9082C Wi-Fi driver
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Alex Novak via buildroot <buildroot@buildroot.org>
Reply-To: Alex Novak <neur-alx@agentmail.to>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch introduces the s9082c kernel module package for the
SmartChip S9082C / S9082xs SDIO Wi-Fi chipset (02e7:9082), commonly
integrated into budget Amlogic S905W and S905X TV boxes.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 package/Config.in            |  1 +
 package/s9082c/Config.in    | 10 ++++++++++
 package/s9082c/s9082c.hash  |  3 +++
 package/s9082c/s9082c.mk    | 24 ++++++++++++++++++++++++
 4 files changed, 38 insertions(+)
 create mode 100644 package/s9082c/Config.in
 create mode 100644 package/s9082c/s9082c.hash
 create mode 100644 package/s9082c/s9082c.mk

diff --git a/package/Config.in b/package/Config.in
index e81045a..b624190 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -620,6 +620,7 @@ menu "Hardware handling"
 	source "package/rtl8189es/Config.in"
 	source "package/rtl8189fs/Config.in"
 	source "package/rtl8723bu/Config.in"
+	source "package/s9082c/Config.in"
 	source "package/rtl8723ds/Config.in"
 	source "package/rtl8812au-ac/Config.in"
 	source "package/rtl8821au/Config.in"
diff --git a/package/s9082c/Config.in b/package/s9082c/Config.in
new file mode 100644
index 0000000..732890a
--- /dev/null
+++ b/package/s9082c/Config.in
@@ -0,0 +1,10 @@
+config BR2_PACKAGE_S9082C
+	bool "s9082c"
+	depends on BR2_LINUX_KERNEL
+	help
+	  Wireless driver for the SmartChip S9082C / S9082xs SDIO Wi-Fi
+	  chipset (02e7:9082) found in Amlogic TV boxes.
+
+	  https://github.com/Neur-alx/s9082c-linux-driver
+
+comment "s9082c needs a Linux kernel to be built"
+	depends on !BR2_LINUX_KERNEL
diff --git a/package/s9082c/s9082c.hash b/package/s9082c/s9082c.hash
new file mode 100644
index 0000000..b12390a
--- /dev/null
+++ b/package/s9082c/s9082c.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  76736533e41e862e65b8742f23ebebc5d5749ef6aa6b2cfe65d867cfffd647a5  s9082c-linux-driver-1.0.0.tar.gz
diff --git a/package/s9082c/s9082c.mk b/package/s9082c/s9082c.mk
new file mode 100644
index 0000000..987412a
--- /dev/null
+++ b/package/s9082c/s9082c.mk
@@ -0,0 +1,24 @@
+################################################################################
+#
+# s9082c
+#
+################################################################################
+
+S9082C_VERSION = 1.0.0
+S9082C_SITE = $(call github,Neur-alx,s9082c-linux-driver,v$(S9082C_VERSION))
+S9082C_LICENSE = GPL-2.0
+
+S9082C_MODULE_MAKE_OPTS = \
+	CONFIG_RTL8189FS=n \
+	CONFIG_S9082C=m \
+	KVER=$(LINUX_VERSION_PROBED) \
+	KSRC=$(LINUX_DIR)
+
+define S9082C_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_WIRELESS)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CFG80211)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_MMC)
+endef
+
+$(eval $(kernel-module))
+$(eval $(generic-package))
-- 
2.43.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
