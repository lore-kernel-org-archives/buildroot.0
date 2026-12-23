Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC96606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TNqVdSis;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AJ7zJA8i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D10060B1A;
	Wed, 23 Dec 2026 11:18:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kBBJV5gDGySc; Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 324BE60B30
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024702;
	b=TdYj9mLjLKNWFX5M3XmRoxMOSpfvJRDgeRhM63qn2m2eSO+bAypa6BFXJwj94aZ+KNEK
	 HzbE4xkFIF+40PizQ4YCeeDa82n3w6L5hoCwVFyBirQc00Ppa5tr+s8kn/vMYOR2jBhBn
	 p8vS0BNQjrt3Ek4Cugu4lPGFwAlfREdxWxIeOg6AGQJ1F3lnewLL+eVsHWGDRwRPZolVx
	 hUwcGA4/NIKZ3IEy+OilQbFilgT7HOFM+99cWkArriZm2go4MGuF6U5oSTWkJ5jTMwGQB
	 7L96Y2W4YBbyIG/5Z/fcGKrYPRkXKy3qtTeUUN7FPFnYx6+8kcpIPXoRFcyMJHR0PSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lwytDfRPwmL6zDRNRFXJPE1WaIsijqEbvcre+Q50K9I=;
	b=AwSdAGR0+MAgYCTraC4H58DjOJGwS9Y/2yJOqCN8uSpU79NhuRxaF2xohhPMPkuZwLV1
	 tDADJGIlR+txwCjlu1kHwqtqJM3iuTIg8aVe2g7ZVhoeFPrSYKwgqHoj90GF7ONPMshrQ
	 k7nUBmmAOPJcLPMUMNJCGoklZpJqXtUdqm+ve+vFcq/M7U4o6eUFJCjn/BTSA+TDxZJsr
	 qTzkzAN9xs+dbYyVs7Mo0POSPg/4lTLWe2Bgm4wi6ta7RZUFz9eNhGbVzxnAJnlhcnAlp
	 zkTwzI50WX1Yd+pk1EAiLSZjAYGIYtRga0PS0YNfL9qNuU3kxiiVhAsB9xxFtma2bMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024702;
	bh=lwytDfRPwmL6zDRNRFXJPE1WaIsijqEbvcre+Q50K9I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TNqVdSis0Wikab502QrwKY4HEJyhQplirKNvDZaRcF3iqnNxxWsLjCL0aqN3tgl2/
	 mvV6v9hAJMIqcvuAsMKSHO4hhMMSFQP2X2g3GvXzNRO3sts8ee++jaG/02QAsveICR
	 1bYu808ez94G+EDZ7G+kb0K+kzqrk6zT9NLEZh86+97+ZqEdnZpVAS2tMBASbhw/o0
	 ZIxq0isccEmZ4o0KkNLgJxoHxlKhg6wE0PIX3V/OmIGsp6PKUkgvlX+DDPvmrVNwzl
	 7CebSPnsqVNQfjFe7h8CHAOfZKnkrQXi4GQvGes6FQB5OmaEyz7j6LkcyL4GZZFhZ6
	 pBWdFQthWElwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 324BE60B30;
	Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D0B32A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4231780B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9FdA3KJKVI8 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3891F80AFE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AJ7zJA8i
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3891F80AFE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKMMxTfGiV5J9gKMMxEh1I; Wed, 23 Dec 2026 12:18:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024698; bh=xS2I1Vs8QoifZltdxfU3M7jT++T7fHCYgK8Hkehk0I0=;
 h=From:To:Subject:Date:MIME-Version;
 b=AJ7zJA8i0fK+k50ytIY6y0VA2TNeDocQEPk6FcocMwN5vtRnfdCILNKUNzE3IQp8G
 MkAcnENviVGECs/UEVaXZe+dXCE6gEe/ApT/ErNS2aU3Y31bjgtjcNnfumxmwnaXF9
 EI8w7ETINgp1jKeYNJIOFmiccdkoq7bfE/ZH57IBLjpvN5biBEk6wGf4khAaD/vbbo
 h3vmjV6TUh3fBdosbGTDIwULNVpiiI508MzrCsxaZd+x2aySzxsAAhEXqWQzMHsNuP
 5fvm/wih1lBi6Tke1zSJ0PbyOkCn0p9JC6NQuS7ixpDhzgQ4d7d8ZtMea/yCwKGBZ9
 N1IGiIb3IihJA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Wed, 23 Dec 2026 12:18:09 +0100
Message-ID: <f3fd0f6a5b006e02e53b16b3cf4f7ecd2866e6c5.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP49q2/t9x1LYHV5YdOi0KLWjRQt3sh3IAK3/shtE53GZSnxPaS8H9baoTmMkFWe2+EogZqUKzWcDvuulz4bGMurHDorWG0tlG7uOX1Gl3DNpY2Gjyhr
 PPZIF2ZOMAIKA356MJEjmikiQVsnab5XabA2Fy5Wtr1Wq6Yet+1FAwuxL22u/SqOrOWVKUmdrMErUhixHeCwZ2qGuhXMwI9dCYl1QmYBO7GhvvQ5Q56wfC9V
 Y+3E7xIKRWG9n4DFOj3nVEbueZm5nedE7jPhYK04dxT4O/ROrojnhFfZ5BHlW+IO
Subject: [Buildroot] [PATCH v2 6/9] package/sema-linux: enable the MFD core
 in the kernel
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

The driver needs CONFIG_MFD_CORE, otherwise the build fails:

ERROR: modpost: "mfd_add_devices" [driver/adl-bmc.ko] undefined!
ERROR: modpost: "mfd_remove_devices" [driver/adl-bmc.ko] undefined!

This option has no prompt, so it can only be enabled through another one
that selects it. Use CONFIG_MFD_SI476X_CORE, because it's available on
all architectures and only depends on CONFIG_I2C, which is already
enabled.

Fixes:
https://autobuild.buildroot.org/results/39a/39ab5eb337540a0616a8ff9b254d520c6bb26355/
https://autobuild.buildroot.org/results/31b/31b500c9bae5c38ea73f2030417d4ce3fe02019d/

Fixes: 562171bf8560 ("package/sema-linux: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 package/sema-linux/sema-linux.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/sema-linux/sema-linux.mk b/package/sema-linux/sema-linux.mk
index f9082c491c..e63e40a3e2 100644
--- a/package/sema-linux/sema-linux.mk
+++ b/package/sema-linux/sema-linux.mk
@@ -25,6 +25,8 @@ define SEMA_LINUX_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) DESTDIR=$(TARGET_DIR) -C $(@D) app_install
 endef
 
+# CONFIG_MFD_CORE is needed but has no prompt, so enable an option that
+# selects it and only depends on CONFIG_I2C.
 define SEMA_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_BACKLIGHT_CLASS_DEVICE)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_GPIO_SYSFS)
@@ -32,6 +34,7 @@ define SEMA_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_HWMON)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_I2C)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_I2C_BOARDINFO)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_MFD_SI476X_CORE)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NVMEM)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_WATCHDOG)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_WATCHDOG_CORE)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
