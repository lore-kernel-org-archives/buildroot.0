Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D09606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qHtxVcva;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ETxMgh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC20460612;
	Sat, 26 Dec 2026 18:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G2AcS_Jq_HNb; Sat, 26 Dec 2026 18:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DCE6E606C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309451;
	b=m5hW9ZkwANkZttIRwOejQYdBHQLBWuP4GjFeykvjUpNkTN++83KNYDwcBxkZYgY7oaeR
	 ULCSki7bZavaXGR6wIhEi2JO1K63irxfGNQunIrxj/QZ2chhTjlDxT6ppBJeEOZpvoN7O
	 JjYv0hpMVs0QJMxn+0Xyon9LU8cdbENjso+c+g7Kufoo3Bx38PFQov+jbksMWwfwxqt3M
	 2uXCP/Dio3SmKXeFg+FP5OOzcIqYyo11DPWpILqlQuOmJYcFNtScIwVARUrSmjTjCyXIT
	 zYedke0S1MflHWK7KxX2QUu81jcPoaNstViKtz6UT5//HrU7FfJMnGmNbc3AI83EBiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jiXKouAk/qgZtLkRZCsvvJzT4hUUbdmdP/az956QcSg=;
	b=bnLwbC7FT9ZPy/jKD9CxCsxjEtM+3JpNM/cqgNtejjxDb04wo42P73D/eCWpptxwMTWD
	 UFhzWtNM3oDKbnuSJgpL2lnPHdCxj1P2x1Q/YQXHjLiVsSPqulqzxWg8g1hsfJM6Luw3W
	 STNNItQUTpKTOMrcBQEmaS2yorEhwUW8lQQkjgm8fLH9AChFWR5htXcw9P16TXA4Wl+Ks
	 HC/gnWYJ9t8iTw3xPGsberXht9mpgtvsHSm66CkojLkVM0NbNmNMcL6GPGBLrIke2q7Tw
	 MsWGtidXwcagt3nRIqOb8SjNQ0F4DYP98GcDNUVfJGG6yi81zbNR32ZuYe4VofqqCaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ETxMgh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309451;
	bh=jiXKouAk/qgZtLkRZCsvvJzT4hUUbdmdP/az956QcSg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qHtxVcva23EeGjZ+dZHmgiI5maa3nMaMMZABSPzuIf/w09T85c1xfegKmE2n4N2gZ
	 q2x4wvDIUqjrlacreDiliuzOXKxxm+xeJ469qN5x5xPWV3agJ+XCvNExrtH8lcd8qh
	 7sbkTIWyDdwbqGD6+5Uf6x3F0S2C35errtbyAZxmnD8hSIDQCDPcLppkVyMfi/cADW
	 tCCJzTd8MsFqkLuquWOIkk6X9ycbw7AL/2DXQ32+L2bwY0JI1jQeM8IeafiTuAtVuk
	 Mqahq9g7aTd/wbt+MmcNuIsIrurcWsXFf5JojaXkGdcfbCbpxyxHXVu4hS2T/+Zse4
	 qY3DgHFwNtjfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCE6E606C5;
	Sat, 26 Dec 2026 18:24:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EB48822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0C8960600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q5v3-YtV1TSA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 970BA60617
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=B1ETxMgh
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 970BA60617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:05 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso3124803f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309444; x=1798914244; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RXhyNDvdkcf6wolpGWwXiE58wzZEhCrltdPVc23Tg0I=;
 b=B1ETxMgh/mZdsVQxdfvR4hjHe61NbbVi+qSKZziA4Aq4BJeru2Myta7jPniB2LYVP3
 OrSrVisOLRxpi04R4KwtUqFVtwHyl5TR60uQs2IeN9jikao2SBEW9mpDlZJQoO3iDlrX
 ky1543cVvEAN144M7VCdpwBa07CG2wseWDd0Pdx5DnH2WYAxzDE0J+LSmM4PCf5TnTRI
 roceSZwNcUjD1lH49SLQ8jec1k7+kgALEgWEEUZl0Croe7vA07hrQkC0W/HBQqG+JTzU
 DJY5rZwuil4aqkJBhUMQwLft2m0p4ZMj55EBRwI9SS1VdwYJmTPH9jMQ+umpZ/wm4r+/
 d6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309444; x=1798914244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RXhyNDvdkcf6wolpGWwXiE58wzZEhCrltdPVc23Tg0I=;
 b=SfHGHsn6iL/Z/uD627+6fjWnLzB8V/khxtSIohCXlGrioMkLen5Vd7SbOPKXAYlAqH
 pejIP0n+89yjtxChwGFDcGo/0S0bKBrvg1i/693YaZKli3alKfjKwbr/ri0U4VCMidum
 VpMzyK60RWxfJ0cTZrVbqJAqX+RaPHOSw3inUWXB440NrzkQ05ssRlJPConq1OtiljZR
 US0GgefaCsjlB6ZbxzMajIEtwzUYM6w56EhWmZcTxUXe+mrn/QMCBCmF9pt8vgcZbyoD
 ATOeRekhsSCZfOb97xnsa81tOeApHkdWE5b+fjmSqekFViq5fTT1JEfQPr+Y1kxeK6cG
 Hmfg==
X-Gm-Message-State: AB4q+uFgMjag3j4pPOBZdq8qQT0b4f4ntWd7zhj32Guc+PhRZ74rBiGF
 Axm9J+siA129nK6G3H4EkJkz++kXfW24hyHhWmdO4ANXMImEsVOOsvIvrXCF0lqv
X-Gm-Gg: AZFdTZfnMeenhi2ehzviCW71RWdHbxOdaObRq0nuo1oJQBswZh4TYjrty37GBB7U+mO
 ffGgaD9v+A3z5ElSVIGIyA1t6Q3qmAVI30dcIRmentS89CA291HZe4axSgt+khbKn/M3i0kve9K
 fQsrBjvwYTkJuyQ8jxMgJ8qd5rFX2cSaXh1ZjGW0VoeE9NUUACFsNwMvl9DUOff8ObJl4rXxozn
 Zdaz23o8d1dQShsqu23DOGkHwbGdfQB/zWOGkQdVYHqPy5cp73ZhTSWl4lBudKQbc24knmLf7Zj
 /Tl9IA44uMUkUcokyfO8ka7ftRraCQIB+HHdnUPubUTNJ/OiTkyJIp1qvYHjG6x15BlIE+8F89k
 i/PkoXFOPRUu3HjtH3W97aXQ0N9ZYR1XO8NN4tH81NA2p5oaZ9nBPyXTzvFGN+ra1Gha2oKbZXH
 qHdT5QjaqNGA3y/yDPjaPFZmmjx1jjyIm1YCLPAu/ySFf33S/v0lG0eFilZsPFA+Mw3aU0EFb6G
 zYnaiCWvinvKWUIk8FTYiT3NKUmxGLJW/JUB4PqEG6MnCehWxFXoWfVI7ueZhIHniG9+c4M7Dqp
 HPmq7fDGtIM2hj/kRpNbVVrP0GTdXGXQSJvlHKB/XcYwj52qz8x9HxwHzAV6ykmPDvWjzHpqAA=
 =
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id
 5b1f17b1804b1-4bdcf8e35ffmr240688735e9.28.1798309444092; 
 Sat, 26 Dec 2026 10:24:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:24 +0100
Message-ID: <20261226182332.679010-11-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 11/19] configs/orangepi_pc_plus: use common
 Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-12-angelo.compagnucci@gmail.com/

 board/orangepi/orangepi-pc-plus/readme.txt | 8 ++++++++
 configs/orangepi_pc_plus_defconfig         | 1 +
 2 files changed, 9 insertions(+)

diff --git a/board/orangepi/orangepi-pc-plus/readme.txt b/board/orangepi/orangepi-pc-plus/readme.txt
index 49206949c8..a7077604d7 100644
--- a/board/orangepi/orangepi-pc-plus/readme.txt
+++ b/board/orangepi/orangepi-pc-plus/readme.txt
@@ -27,3 +27,11 @@ in the output/images/ directory.
 Copy the bootable "sdcard.img" onto an SD card with "dd":
 
   $ sudo dd if=output/images/sdcard.img of=/dev/sdX
+
+Wi-Fi
+=====
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
diff --git a/configs/orangepi_pc_plus_defconfig b/configs/orangepi_pc_plus_defconfig
index ee11ac3243..24a41f4841 100644
--- a/configs/orangepi_pc_plus_defconfig
+++ b/configs/orangepi_pc_plus_defconfig
@@ -10,6 +10,7 @@ BR2_TARGET_GENERIC_HOSTNAME="OrangePi_PC_Plus"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Orange Pi PC Plus"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_SYSTEM_DHCP="eth0"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
