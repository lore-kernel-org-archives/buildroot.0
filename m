Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747D606A339
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GjGJt8L+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bSC5m1gm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 663F2606EF;
	Thu, 24 Dec 2026 18:01:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jluzb7udiugt; Thu, 24 Dec 2026 18:01:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 587676081B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135276;
	b=aaHUYa6TxACZQHM8y8+A6yRjNukaTJPPGuiMNTaygXppWGnQg3JvtIwkNfVtrMeq3a9P
	 n5Ptkv7M/bIgUiOJ87NwnZIiun9mfLOQ1W/1QGHVdzWjPuqwjsSPUT2SISWzyLiVPzXOO
	 DsF8hu0U02R4vilCOW+qpk1m0ceTyPCAtn88r5DAYmWzEJsZOJk2sjylWXOE9kpTUoR4t
	 GgldHn1DHa5tg/ATKuOwlRnV7AA2bW4NhbL6qLgRJueA4YpCP+dwvuv2qYS5z/30EicYr
	 LibOL6ge4VBoASCermqrJx8d5NclLJcINSK6HUqiPgxJji20Xi/DcXS/ayE8aCQZyDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hdTK2RgqCOB29BQTCMrj6Loyqw6EnC5rG7cheuUUmDc=;
	b=lx8aX0ynn+axDgSLGZIvN76BYAkBb8KVyru+xxtiNe7ft+q32n7yRmJZgJ3lb0RKoO9l
	 lo4M+W/Y14DIO5eF+gtwgrvH07Kh45PMsOvk/2AYAhPFTcvl8Y+NSQsZ0S93vBCB7hRyV
	 qs/C4sLpDGQULxZPr/+qA5nqBU4iaHd6nu7ZnEOqCdrElWYFryMaagJzoepZztuD2cQa+
	 QLnd4G9ZOLesg2i58WBtyqH4F7uaxMTXf0fjXrPvyNgStydj4miw9tFlLn/MhLXJLUkxl
	 zNDMdye3LuYwCqSGnMPlKZxqlqYcIu9ihMu50fHZ87+RD6Gx3/TlfrIUf7gjQhoNa4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bSC5m1gm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135276;
	bh=hdTK2RgqCOB29BQTCMrj6Loyqw6EnC5rG7cheuUUmDc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GjGJt8L+HRRqejpobQ1R+Bede/XkHAITGdFr+/DPQTHQF25FKGiMSlj+K5+TYhqeq
	 gvkq2fe6Ls4A19TlF7Leg5F6inlU7hAqfbz2r57cZM8ZeX/gwD4R0D2j3j6atP8SjJ
	 ZFiNNxmDDDA0GLB+N9Qc2l1DqIVUarMWz0aCRCWYoSxs+5kFJVVxwpv32MGQhm49St
	 tMyHtCbwFRXRuCDZyNcoMWMe2Rb8AA5nMQo+Gr/jXYHTtpHgBxxJ3weLCylT6xomZS
	 T/kMRZyoPFzx6aq0KNCboWFuMhfc15LahHamY/fGbD4UZzr9qT8McqboiTDIerlBhH
	 lYRdlbeXkCZJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 587676081B;
	Thu, 24 Dec 2026 18:01:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC349BEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A48C760909
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wynHhGPtZg5k for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 92C6460718
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bSC5m1gm
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 92C6460718
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7kxRekxFTWRgn7kxBSQ1; Thu, 24 Dec 2026 19:01:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135268; bh=SVCcG1ACUQUz6f+lzWUUdtiGCxkYQeEElA/4HMtgy/U=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=bSC5m1gmxR+ue045Qn1KQBhJsDYD8682NzC3SxTm8E5E35+MzfyWJ1WEciesnMQXI
 eu/AIDrRz2jvwdysee1hDS0KZgZFNQ8Z3iryPkV6P3A/6j+FPzcJ9H79R4bqb+bOqI
 xDEGTVj7juVQQwjcgDI4/hUeEBbOIZY36x53AXzsnwrItlGZ2RSFdNoAM+YbZcvpe/
 gUbyvQ2+XWHDSTjvuLA5i4U8rcq9fnUyYbuByyv3UrfGHOIAoJ1E/fmtEVGc+5tQPX
 r2gRadeWjYP53t2kWo90xM0T3hA4o0jn5eoMrKZ70mUYtBoTem1quKjIBM7d1aMGFw
 GScO4VIZgTfng==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>
Date: Thu, 24 Dec 2026 19:01:08 +0100
Message-ID: <179813526844.2708924.4322343485569607673.br-v2-8@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN3C2geL+rWIGf5IuMS6segNfxvL9+tyVIxj26dn359ixQ/2AyYBy8wMvAqO4FfXtUMgl5TgXk5OdYK3ZYFvRR+Scc0Qyes5h+v+J+NqrvC5/wt2KPR9
 V/Hu5r+NF3ErSLWbGGYb0t3V0nTxWP1Z6QQar+zzpLusgculUFonSCCDw5zgZzIYD/lUZ1YbL8ySA2uDsZjmkwBdD6v4CdH7VJZ3LnrZ1TjCtNWn3QAYzKgF
 2WZMJ/lPMnc5/aiFxetq0SnHRdKCVIYwwwy5MIaPPDCM1A+HBd06d6Iuhpo1SxMymXiVaAOoNDosP4ezGi+LRE69MUSxpUY28I8UpeTIHyA=
Subject: [Buildroot] [PATCH v2 1/2] boot/arm-trusted-firmware: allow
 fetching git submodules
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TF-A v2.16.0 needs contrib/dtc for libfdt. Let boards that need
submodules opt in and give the resulting archive a distinct name.
Existing configurations keep their downloads and hashes, including
those using custom git repositories. Tarballs are unaffected.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Make fetching submodules opt-in and give the archive a new name.
  Existing configurations keep their hashes. This replaces patch
  19/21 of the original series.

https://patchwork.buildroot.org/project/buildroot/patch/1dd6bad1f1aee1578b5358505ab7b31e97728df1.1798074661.git.giulio.benetti@benettiengineering.com/

 boot/arm-trusted-firmware/Config.in               | 8 ++++++++
 boot/arm-trusted-firmware/arm-trusted-firmware.mk | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index 70fdec5c2a..145a834121 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -55,6 +55,14 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE
 	string "ATF version"
 	depends on BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION
 
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES
+	bool "Fetch git submodules"
+	depends on BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION || BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_GIT
+	help
+	  Fetch submodules along with the TF-A sources. Enable this
+	  for versions that use the dtc submodule for libfdt, such
+	  as v2.16.0. This changes the source archive name and hash.
+
 config BR2_TARGET_ARM_TRUSTED_FIRMWARE_VERSION
 	string
 	default "v2.12"		if BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_VERSION
diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index cc4785801c..8dd173f2a4 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -24,6 +24,12 @@ ARM_TRUSTED_FIRMWARE_SITE = https://git.trustedfirmware.org/TF-A/trusted-firmwar
 ARM_TRUSTED_FIRMWARE_SITE_METHOD = git
 endif
 
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES),y)
+ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES = YES
+# Keep archives with submodules distinct from existing downloads.
+ARM_TRUSTED_FIRMWARE_SOURCE = $(ARM_TRUSTED_FIRMWARE_BASENAME_RAW)-submodules$(call pkg_source_ext,ARM_TRUSTED_FIRMWARE)
+endif
+
 ARM_TRUSTED_FIRMWARE_LICENSE = BSD-3-Clause
 ARM_TRUSTED_FIRMWARE_LICENSE_FILES = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_LICENSE_FILES))
 
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
