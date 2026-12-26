Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7609606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SYiiVC/5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7+AdiNy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85C5480D0B;
	Sat, 26 Dec 2026 16:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77oD2ECl2LL9; Sat, 26 Dec 2026 16:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7371480CC5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303149;
	b=one2ClMzH8rbwz4IIxJKKF7w+fNt51oVLoG91GAo24EyavtaFyOApkS/KS/45rWsmysl
	 07ji3Ni56sC2d842GG3ylUBKLIYGf5TtfT3NOhtxoBsqGfgrIt2/terxKukyaX3elJk6p
	 HJ7EsFxXNnLEECKKyKWoDeVynf92/ED0YVYsJ36GvZld37cti/XjACRP4HI1309Y6MBOW
	 9ueZXcD9A6M33656rsSFDf/lppFCSq7WzZQZbCb0un8m91knMKFp+jbjga+F3+J1CKjkq
	 tY5/wqbXARmx6ukPvhvc3bqTPlCc5z9lzsox3PW4zcL6sEdE2HYXFegVTCLE+CaR2SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303149;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tj9C5aDPXs3miXaWI+Ij+HKj9LvvKf+YLcHnm++CMJs=;
	b=sLmWJkbk8DXu7YLGd2YE+AsoLgm7MsfF2bgQDvEwH79RMLiS/7myOdG93EzqkHkWFjmG
	 Wi1hdhRApiIFTbMlL646GvhMPfC34xW8r2qfi6A6GVla8Pams3aTAA2uak3KVeaKNV41k
	 2qX53D+PmwQGEqxiuygjyujXhpNfkR/Xx+q78dO+MFSx/ngewEMa3XJwxkLPnmpxePnwj
	 u9FSGO8zKwKhd9g10PJvPfd372t9OtA8uFjnmS06Dz96boHBWlJbcoK/9Jd7dsVaVSeQf
	 Us36Xxxo0pjGKvk/v3mLyL+ZUTSfyNWQaok5qO6A5OpVDMsSCjHXpNbJrephkMA5RKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303149;
	bh=tj9C5aDPXs3miXaWI+Ij+HKj9LvvKf+YLcHnm++CMJs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=SYiiVC/5yH0Ge3LaN87OzYxnleIQ08KPyageR5rdm1jkov0YvfsS6i2kcpOKv2Bzh
	 JxK1QYqS1oKkWePDo9DbCzrsLUTQw0mDDzdjznPKHlKtLtcaQI1tzZ2T5XjYGsqcmx
	 j/sK/rl8jZKnqPOEXvYaZNsZFI9TWaKKcgmvp4jCOxiqR2mWuT/4r1w+jNBE4KxfXv
	 dZGM23uVmWhj1TGh1+xZIdBXfYY8zDm1B5uGJT0tyEb/TMu1wZ18mrPR9fDniOB43p
	 YH51iQjwr+dwc7OZCP+AhrM2XwjKw8Y3b7aJM9nhdz2dUdSlLf8U2Bf5iNmC6QGRu9
	 zeCcb9j2SQFmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7371480CC5;
	Sat, 26 Dec 2026 16:39:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C5D16266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B78F840354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GKECJSFEqEKb for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 94E0E4043A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=e7+AdiNy
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 94E0E4043A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:05 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1635260f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303143; x=1798907943; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l+8dXg0pP3zL4ovbn4MV0jtMcxgehHOm4dzacRdWEow=;
 b=e7+AdiNy2M/V+70B9UsvFK5pj2yLR9Rq1oGlFTB9oqA2EsC6HsiIf5hxGKPssdvtYu
 It+Q1NarC2YUO+b8Rq0fqBXk6+ZHvVJ2Ed3NHawjOETAINJYtWb2HC+fyCiKtPr8bcAq
 TiYfmip9c91dSo6ofx5ji3M9yXv+VByGJ9Us0TTEfJSVzWd52xB4ae4aZsTwVY0ABIUZ
 aysczOfDiVTH1HjK/DSuPktgldR7DeVS1xt8q7vV5IHke3x2U9qxuj7cDlilmzG6WyWR
 n73IS4z4RYi99zZinDjnaWhl3/9/l5YMH79ozZfXck7BTjsuIW6Urwfv8SGQDe4F4liy
 la5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303143; x=1798907943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l+8dXg0pP3zL4ovbn4MV0jtMcxgehHOm4dzacRdWEow=;
 b=dwZd/CtWz8nfJs2qFisxn8eBqod0iPRG092GHMqGAUBrmHvS08UkGJbtZzTQ5xFpOo
 woqOkDwiYTxYxmS186Hrcyo7H/0kLs7S6I4S0+jY4UElB3FLu9R/CFpgwPVsDdvl8Y4o
 Fw0HBxxr021EprX8+HRd3BaINOaU84YJkKk8f/Q8WfTP+j51d/j7UQFiiDkbidB26MlN
 39XEkJYJl0LzlAEYy8lgudTS+HCtHqhA3F9QFovMQcB/uJltgLuB66YXg+RWyzwAx38c
 LAo8vAAclnu6XwO/SfSomlLkSwTz43GWY7oSsJnuqqZm/RSqwtgW1HZIyRecGmvNv77S
 pqvQ==
X-Gm-Message-State: AB4q+uE9Ew1lrQ2WkB6LmXhHVaFWcqnHUh7pmWQuxIWnB+/vzTCcyrjm
 lynU9+tyBlwrYvmq0B9cKoegCfr7mq+REbtGW9j9YDh2IZC3bY4oqVNRLUOjYO1c
X-Gm-Gg: AZFdTZck2EFO+2MDVqVshwrYGGcVVUQq1QhmDlj86g3HJu6MoBUvZXUfN11TkKdN2A+
 KdluqUOW+Ebs8k8Favdjo3Cd6A3xK78wUwpShp+9skmAxzjq+tUkRq6zKVJtV6d+fCcl6iutCdd
 7gaGDLaJlUrHm0jAemChMxjPYUkZr3Kjp/wloMcG5RLy30kgCusjIChqrGCRNNZUmAfbbMgc3/W
 FZ3msOnLOqc3PY5yfhJTDPFAsBmP+BXtxcxUZ8Eg8iB72QubiUiIfN7BPMbUhuDFvDaPk2jrZf+
 JWhvSYB2nOBLnzQwTit4jGUUOLjvHR04zGh6yOqNNIENXWo/pWEUemLGqk1xBTx2hW3OSdf5Vrn
 bPvHNe2Hxz7tvTdj8LFxZVzFI69jSjO8tjRnkpkxOH7gu91V+fziS73cpbty84QutR9kkljdQP1
 vVuIX6zu/bWANsF0Oimc5HFOqTcyAEep45q2LhTF+W/HOPET2lMiJLMlCsXlafzifc3dHzdupES
 2H7J15fQnMzuNRZ2v7chTtDzcHY5iD8/BJx3721OnSaobgDDPzbfG6ncecH0suMf3zMi7gXqMiL
 CoArT+Ao1+NCMdzTSJkQIjOl48TD190okDoSRvGZ7mfj99F39CKl0H8Du7y3Q9paY/pnJobM
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id
 5b1f17b1804b1-4bdcf8e49b7mr246207785e9.28.1798303143560; 
 Sat, 26 Dec 2026 08:39:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:31 +0100
Message-ID: <20261226163840.397707-11-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 10/19] configs/orangepi_lite: use common Wi-Fi
 setup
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Use mdev, so that the Wi-Fi driver is loaded at boot.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/orangepi/orangepi-lite/readme.txt | 8 ++++++++
 configs/orangepi_lite_defconfig         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/board/orangepi/orangepi-lite/readme.txt b/board/orangepi/orangepi-lite/readme.txt
index 5f402bf207..430d352d9d 100644
--- a/board/orangepi/orangepi-lite/readme.txt
+++ b/board/orangepi/orangepi-lite/readme.txt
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
diff --git a/configs/orangepi_lite_defconfig b/configs/orangepi_lite_defconfig
index f1c63f9b1d..10795d43c0 100644
--- a/configs/orangepi_lite_defconfig
+++ b/configs/orangepi_lite_defconfig
@@ -6,6 +6,8 @@ BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-lite/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="OrangePi_Lite"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Orange Pi Lite"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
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
