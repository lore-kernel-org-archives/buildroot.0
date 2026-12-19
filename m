Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4044C606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h/isfMSW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EfAfUevX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D763411EE;
	Sat, 19 Dec 2026 10:28:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GOlRAoZgXH6A; Sat, 19 Dec 2026 10:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E45F741048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676115;
	b=O3nJI+RT181TSRQOvMeBGqS6er6PR60TlSUk92fy4Emd8Y4Y+y2WqYXtN/AaxebIaBvP
	 8Am+iQhlwy+Gj+u+jZ2KAP8TpZmZ3KOAa7msnmyUSIGn0SAzPpIj0iFK4fGb0GVtk0i7F
	 1SRlPUpl8L0NsZNA2uTysRzLL9vAWltMOBFIGxKazLLPCOM8C9frz5nX/hqGP/1HOHgrb
	 1ssiB0Q4w8zI/z3QhKJFewzPHOQxgJ5rL4nG7kHlU7vAq98NvaKAdt7aLC3cdYlI7gBRQ
	 dqFMjmwFIedyCX8rTuIVDYpxfUGY9JalUz+7JTdg5QXE8G5BhVqpX06h7id6BzPzR3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AhGs7d73MZjmL+ifsImQI5adJDEFQwJ4/cuiSznO5Pw=;
	b=d1epThKA3VkW0L5Sc6oQNjsOIev4Z0s2XXHI3M7PKyi2fcpKwZNRZBXCc4QBc9BpiLny
	 ZHpkRGG3KvWCQcjHH5tWVdOHbs9vNedqsOg17t9fS5ph+aH/qyrbbT8NrKn63XPowTrRb
	 mslI3fOCJAGpGimRxl6C88EP17lNQGE6d6lQs3SRYuN6V2Ji+nUrX4QLqWRzTyCKjUfAf
	 6ZDGFWfyzJgoAiCXUwZrc8tXiv71f5Mlt3bBsaq/K0liO5MLeKQM7g+Oxn2H35I/v4vPK
	 c9nHXuv0aaiWqimBm5R9TVp79TeA0usabAOwpWczN6K0tV55jkSkJuaZ6us76uqrIjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676115;
	bh=AhGs7d73MZjmL+ifsImQI5adJDEFQwJ4/cuiSznO5Pw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h/isfMSWm7EgRz7fswS1kCM9vsI/7HpJn4etO95mLXQ0S+T4NDJplcYRTlhZrD+um
	 cZgKGeeFjfTMPkOc3dCmPoKZ0nnmNtRTyIA+xuyNhYlxrqubPwMVvZ4iWzJsS0Uhio
	 yyG5lGjLulSzFQiG8J3R1pXAI04SG9nYnEHPao5zCz3zkiTs/HNLY12oThP65MD2WT
	 NaYLNsWb5PEBKKo8+UkTyhu1Fl9zO/yvo705kkhgpCs1GFKCQW7qNcw4v96bwQm3ta
	 XgwDtNkyDmOdK1FVVibF9XcqjzpcOZIjDvv9nNNXJ5MmmD7ADtsSp9F+9RTWqpWLPw
	 yiZ5ZGxxnUMfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E45F741048;
	Sat, 19 Dec 2026 10:28:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24E961A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 172136065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGb_sqv1MwC4 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD95C6066B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EfAfUevX
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD95C6066B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderflxMseM; Sat, 19 Dec 2026 11:28:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676097; bh=huGhHX8TzrNOdfxvf5/M8XbqGa5ds7xcKDv6Txt/s7c=;
 h=From:To:Subject:Date:MIME-Version;
 b=EfAfUevXx2bsGt4mOwM4j+bN5RZqlwQJaHtmQfFK5g9dvmNbSEQdbXIm2EChUH85S
 NY1VyvGSIxnkB4A7qmXGFt4+ICGxjpbOLrxxBzvJmXMsBeLRYpbfvYjd6g1W2DMqnJ
 mEUGjaoPN0YhF/BtZU8x6tFWRBUwxcfmY8Dw+GY4VZh1hSqoxYr2EtFm6Th2eTZcmR
 J/+U3ilOM8YVaDUhWZXaZGwF+Qr89GlH7lKEaF6qyXRbYOMtDcegD7wjBrwwYDPzCr
 2qOxaXeKJhQQl2n1D6D2S+8ElmyoMaarhpTkysiL5TqbWi/PSLX6WLRxM3l/qoBHkt
 0iGkN5BGDDMpg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 11:28:02 +0100
Message-ID: <0e6c9120b3262947544becd728e31815dfd18572.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAUg32Nh/AJouPe/ODX10k032YVA4FwS2DAHPCwaPtHL6XVbgA4sHOMZfDfyOcJBQceBfBbasCHWkNLh47p8czNkD/3nb4YqugtSLo0EG47bLe9k/rwY
 ae8xzzdP5H589o4/ipEq4FQ49/lJhq5HlN2IDoc3/3XowieP1eGNmPEFEAJ7hBZYuLexCJg+oaX7b7dPVilcy8Et7GO2KF+/f/KzRBZ86FaukBNd/3AXxoI2
 IMbvQkEAMLDOgGsrezcJbjk6baoqA5Fq6d3tuVZFUv770HKP4wHMFL5llkbod9WE
Subject: [Buildroot] [PATCH 12/15] package/sema-linux: enable the MFD core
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sema-linux/sema-linux.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/sema-linux/sema-linux.mk b/package/sema-linux/sema-linux.mk
index 1fd2e37167..d315ace555 100644
--- a/package/sema-linux/sema-linux.mk
+++ b/package/sema-linux/sema-linux.mk
@@ -18,6 +18,8 @@ define SEMA_LINUX_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) DESTDIR=$(TARGET_DIR) -C $(@D) app_install
 endef
 
+# CONFIG_MFD_CORE is needed but has no prompt, so enable an option that
+# selects it and only depends on CONFIG_I2C.
 define SEMA_LINUX_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_BACKLIGHT_CLASS_DEVICE)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_GPIO_SYSFS)
@@ -25,6 +27,7 @@ define SEMA_LINUX_LINUX_CONFIG_FIXUPS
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
