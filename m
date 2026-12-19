Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A09F606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=odBHrHAy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fQfXEoml
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BD7D812B4;
	Sat, 19 Dec 2026 12:41:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4NHKv-wDk9Ig; Sat, 19 Dec 2026 12:41:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86E02810F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797684095;
	b=c2WYzN+kRtvrlE/7E3AGAwJzR7urVxrVMRiG5rOFhZIhwCOylhkHJ+ilUFszOQ24N931
	 k2DAYaaAigcAp2LRAF3KTd1exoyRXWP3NL51YmCZ4QKSKxspMVCtCFj+T+jrGM7csEVGc
	 cM74jzjBgy/ShwTN4+eveMAvTxY1yyyZTujmDhWo9yK8yaxJg/8WdmH629ssfnSqfYvTZ
	 8E368QR8RDxl4daYKWkRv0YtU760LzyK6b7tm0x6Y/oOZ15ERZYAT6Yc8Q7qn+hm6gqRV
	 dUDW7KxZ6UvqT4J6JDIhagV3KVUbRtw+/8+v001QE00zzwtDhAyQMEybPHjxQDeL1Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797684095;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fGOBXo1827Fp6CaZgOM9Wc9Twb4Q0isZld1baPz6dy8=;
	b=CIj7EEFyjmcZGVuZDcdv4wOnr9vhbR8qDMPSyaqSqxq/LWLvAeiCr9QSTjthcMnebl0x
	 +jkWG4CPM0PlMsVphm6NeFY4RL0htnkuVJjKu3Om+LoSwk8qDyPcNR8DsjrHMyWPdnJre
	 39MfLhUg0F/DbX00EfQR3puZDLW4Ilz1SZyZ6ijRM1QfHgdaXrKYAV3s9TstuSpWm3cVz
	 mA/9fg6XK+aPjVHZCkeZLEz3vMaStHOg3WTerBHmg4Za7OZvKhke3de5nEAy8JvA2lTao
	 /coQaauVxZuxNAD5cBGaMLs3W68d6Qs/kXB2mjG3CI7efArLS8r8cx9She3+F+CRyTA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797684095;
	bh=fGOBXo1827Fp6CaZgOM9Wc9Twb4Q0isZld1baPz6dy8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=odBHrHAy/lvw8wCAvh21D4QeMFWL4nAm61PLP4WS15WV/fQahFm1Bm0h0wFocgcFV
	 eHsT92mF+IAFIP+8JISvkfELxcLo68ATVFWCwFsBXL8t0rGxoW+/X95E7ao/n2WkTE
	 ECV037z6bRtYXoOKGQisgVWcvJvZYD4fc65LkVDvhGDrmyxy9w/5sDKn3ScvgfG0Is
	 JbmcOXJaUB6dmKBwAusgd8cFfd8huHaNl07N311TFkGVLzgtKsRhdDqVI5uyZgnf57
	 o/p0q8Pa4ELxy+ZtO++jBvZm5T4hvTHrps40Y5QD5PKAgzCbHiwDHXx1KtWli8D42P
	 PioON/0Nk06TA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86E02810F5;
	Sat, 19 Dec 2026 12:41:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F0426D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EDAF940C6B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5FpY8zMw-Op for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:41:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5992840D25
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=fQfXEoml
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5992840D25
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id etkYxtryXW4WdetkaxNSpO; Sat, 19 Dec 2026 13:41:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797684084; bh=I5J1RxmtQGVSuyzsxfyS4VrUvTxuNzPoltjcM9TAH84=;
 h=From:To:Subject:Date:MIME-Version;
 b=fQfXEomlZmr8loPDya6J3iiAGoZm3L//ZPSvsmkDXt4VFyYPjxDuMg7tlLG/4RMJt
 M5a77VNRkC5T6DoEBpndF6GzMuqd6r6oyO4uzA3pojbBK7H13UcSbW3cOjzkYbEiXk
 VrKwW8K0Bar62hDQq4bWAZm/wg7NxC985np1SKXgHanaUVr9plP5FHp9WORJdSVrrB
 lh5tNz04Sa/oxtpwEMpz5vK41rk/n3UXhZzNeK4eXAaZxmibdyAwoPP8Ex/yoOY2/J
 qjmKdo89vOputG7qhdHSJ+OH4nd7ALY40BRfc4ooBfsST0Jx4hX+CI/kB3D2ahL6es
 3p8jPK/1rkDDw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 13:41:19 +0100
Message-ID: <973c647817cc1faa6c8df4d467dd8d7d444a9ec1.1797684039.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
References: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPGr4ukfLX0WIegIllfoIFoHdgCHpPhTc2PAwZA+Etuhl6TkRsicQPF7anR08YHyZGijiTr2CioNP2t1fFVaYfwhtfQ3kKfcaTgIe68MLeCU2vxITUJK
 OQuJpep9jfwhM89QdyqJF+TS4NvJn5/IbizJQ026UlU5UEK9oUs8MLRngQMBMM/SPSpt5wCGzV70UiYfOz6vC85TX2quhcIc9+FBYjVZbPexHjP926V2jT4G
 l6EPUbDjZgZtnCOMRgmxIDiu0cidOATN4axEuxP859O1tqS21smYbECiWTyij6Sc
Subject: [Buildroot] [PATCH v2 3/4] package/sema-linux: enable the MFD core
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

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- no changes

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
