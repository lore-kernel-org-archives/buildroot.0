Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20801606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N6h7uknr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YX62Rt5j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDE7E6166F;
	Wed,  9 Dec 2026 18:49:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sv2__MOn4dg8; Wed,  9 Dec 2026 18:49:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40DED6FB0D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842138;
	b=XC6hjiIdJmn3Geh4fzLZqkrSIEdJMGg5vLYJL/E89Q9i5MhsTyXUgaXia4D30Wox2WMA
	 z7vUQyJM0Zme8q15A90gwhaM7uykRevZO/mcAbJb83/fpvyJout7cytquv5cjgLFKl5Yc
	 Ffbh/SbGASCHzqTR18nPNGi1HArXRNz7H78GuYFSNOQgQ/pvt/T/p25sXt7FpXfBXTDly
	 ZjRbrh11wkRqsvG4JLu6zcZhOw3N2dPe+gyaGEQyT8aQ2YA7Xm+1sVNr1vAZTOFyYOoE6
	 ML/2XItzxk1CNfoWtY2hWLYaMmPUl0C2GeGMYi7gt6TFZ/mZm8Kba7STZpWMLTC0b+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2dXuHqc+VZ5BJ3U/cvZloEiVoS2rheBx9MxOguzwt+M=;
	b=S+g28ZnGRpbl5u+6Pw6dy3dsYBmbKGQNttDiBkK+NvViuGv6jpVqq4Gh/2KqZTqEWTPF
	 TX7BLXMUYTx5FwATKlrD6Hil639ikfAA0yv+qtQZuZo5QZ+mG//hq3MA8auBUOJez6fgF
	 h3xVbhLeGH0TFnusGXxCfbTwQ2DxIbgHUWBRzcPl1PhzD7w2uiZ1GYCopZHy4D4DwbHFG
	 QDXtHBfbI3XRwYf2sj3BEK6bb3AvFoUvxMUaLBLyIxMRLmETgBlvSxLo4yoSB2GmJpM1w
	 0aUYjFxVbL7jY3si/Mw/U5p4zGlvDGgxAfOxq5rXaBcAwHr1gO1zITmBm5NfUUrk94Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842138;
	bh=2dXuHqc+VZ5BJ3U/cvZloEiVoS2rheBx9MxOguzwt+M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=N6h7uknrZ3vrxyrQZRTSo8OwfTGjrjpvo4MzajWUwd7fN7CKPe3ZtAHQocQdv9F0P
	 XNhj7BXmEMcffUdvaC2CtdP0wshIby2+d35z9XYHJM1ZHR0onIuX58x24Qx4KpX5ov
	 MClDOvnaHj0AwmAUQ4AUSU/Cqaix0QFJw02jCKnvyxWmjjbP0m1Bcx2C8G/LwbzASn
	 mPaaB31bQ68RtmXDLLnfjSVMgQO2xKZotSgXpqz6DjthvRBcqn9QeEWOti9FFkcG+/
	 jVC+9ACFRIfo+ZYR7RQ/+LOaoQ00r4JNi1AYSckUhsaux0DCQKpydFYheEnpK3vMvM
	 R2f9k7OZh8ucQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40DED6FB0D;
	Wed,  9 Dec 2026 18:48:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 77AF61BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:48:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5D5A740DE9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:48:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yiflO0PhXSd0 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:48:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 275ED40C72
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=YX62Rt5j
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 275ED40C72
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:31 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhMxK8JWtleFbMhMx0XVw; Wed, 09 Dec 2026 19:47:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842048; bh=+1t5s5nP3yPgYc43aXhWPQZ2tD9hM7z6WAJxOrb7p1U=;
 h=From:To:Subject:Date:MIME-Version;
 b=YX62Rt5jCgpvwszg1w6SswHN/VW4FvX9rUXch1w6E7omFQirAdY4C9WacsAz37QrS
 S+gMKyKxUZL31hIyEYpPhYvhin/XQFotRVNtWXJeEJZ2pj2wPBiCYcZPPYhSv5120T
 ayb19w+A2E276LosYzLo1y55rpk2SE47mEbAyncfdw4T299GZrUvgDsH3sVjciA9M/
 SC/LJR0Xo8BQ661zCiPb9EPoTzypYXCa9k5aCCeloZ5J67Ww0CKRuCfE5ETkOZWj8H
 u/H4HQqVAM17RIz/kCeUK1142G1cDE0t6TiyCDPGyeFczD1eFaU/4It4rpogUEMWa+
 5xL18Y7sYG9Iw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Mike Frampton <mikeframpo@gmail.com>
Date: Wed,  9 Dec 2026 19:47:26 +0100
Message-ID: <20261209184728.16110-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHSsWvLr6nNFUn1+JgGW8RaeS+ZGdangTCB8hcqfsqbgZyuEKRdCFmpc1PkXMoKC+WUr8tE14rsXHNLiNaZaE8XcPUQoAvRnUGBUPXCKntfLZTWnRxHz
 D6r/mQHx4Sxf8DW6RxXu9yBrKPJMr8lqTcIwmNWgGL8ceuHUOnSEfhSUJTHEKyppttuQnS3XlSV11qeBRkvTReb2ybDcL2CMfCjvIk+DfOLCVjpTljDC/m0M
 oq+Tv/I/GQ6hKwdi3Oyr9Mqib0psVmyZDjkxvJn0fVc2YGuSoPMDC3d7F7YPt/r8Kee1yCPFqQJt5Anqyq62wQ==
Subject: [Buildroot] [PATCH 1/2] package/qcom-db410c-firmware: switch to the
 Linaro backup site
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,URI_HEX,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

releases.linaro.org has been shut down: every URL now redirects to
https://www.linaro.org/contact/, so the download returns an HTML page
and the hash check fails.

Linaro keeps a backup of the 96boards releases on
artifacts.codelinaro.org, which is also what meta-qcom now uses [0].
The r1034.2.1 archive there matches the existing hash.

Fixes:
https://autobuild.buildroot.org/results/1f9/1f900dccdf508c6a5c0280da1ad8afe6253b2324

[0]: https://github.com/qualcomm-linux/meta-qcom/blob/master/dynamic-layers/arm-toolchain/recipes-bsp/firmware-boot/firmware-qcom-boot-dragonboard410c_1036.1.bb

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/qcom-db410c-firmware/Config.in               | 2 +-
 package/qcom-db410c-firmware/qcom-db410c-firmware.mk | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/qcom-db410c-firmware/Config.in b/package/qcom-db410c-firmware/Config.in
index 9f68857490..0bda1265ff 100644
--- a/package/qcom-db410c-firmware/Config.in
+++ b/package/qcom-db410c-firmware/Config.in
@@ -4,4 +4,4 @@ config BR2_PACKAGE_QCOM_DB410C_FIRMWARE
 	help
 	  Wifi/BT firmware for Qualcomm Dragonboard 410c SBC.
 
-	  https://releases.linaro.org/96boards/dragonboard410c/qualcomm/firmware/
+	  https://artifacts.codelinaro.org/artifactory/clo-549-96boards-backup/96boards/dragonboard410c/qualcomm/firmware
diff --git a/package/qcom-db410c-firmware/qcom-db410c-firmware.mk b/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
index cf4b59b72e..50fc761b27 100644
--- a/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
+++ b/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
@@ -7,7 +7,7 @@
 QCOM_DB410C_FIRMWARE_VERSION = 1034.2.1
 QCOM_DB410C_FIRMWARE_BASE = linux-board-support-package-r$(QCOM_DB410C_FIRMWARE_VERSION)
 QCOM_DB410C_FIRMWARE_SOURCE = $(QCOM_DB410C_FIRMWARE_BASE).zip
-QCOM_DB410C_FIRMWARE_SITE = https://releases.linaro.org/96boards/dragonboard410c/qualcomm/firmware
+QCOM_DB410C_FIRMWARE_SITE = https://artifacts.codelinaro.org/artifactory/clo-549-96boards-backup/96boards/dragonboard410c/qualcomm/firmware
 QCOM_DB410C_FIRMWARE_LICENSE = Qualcomm firmware license
 QCOM_DB410C_FIRMWARE_LICENSE_FILES = LICENSE
 QCOM_DB410C_FIRMWARE_DEPENDENCIES = host-mtools
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
