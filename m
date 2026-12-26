Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3110606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=saqY8qnh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNH42nQ3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A02280E07;
	Sat, 26 Dec 2026 16:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wiRKtNecXNNM; Sat, 26 Dec 2026 16:39:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B758580C10
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303155;
	b=teZhFAPPPENKsX3bT18AfS0IYt2UZcpD0KvAz4aKI9ej6PZeiTjbjCoI48fWObe8W6Zp
	 v/Za5VVdG6UfGeq4/Wfk6Jgp254MU2OqI2LYP2EgmuerE/P00Nhpoq/AnPH8bKsHKesgu
	 APCOFhzoKxeHlDfyrVuiJ/ZlPQDXqPUWZyQDgiJAfRT4+9gcJwUvGVL296yQO4mvZ+5NM
	 N0SyN9qzk2Ph3txd1qiLb9kkspcZsNeA6HMOgihZA1fLD6bYS4QoMo3UVNtngmaYgSS0S
	 SL5lDUxYEL2iM1GJxrJcCc85YMZC8w87QvyW61h5WeWj8Gt6i5mTrxA8STLZtIGIWag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fMq552r2CSBWv6m8wNgcx25M3e9+L13+rfoSVJTlS5k=;
	b=djFqu8Vm1xcAffNkqXfVESLAgcwB2pELAM2OAIIx8r2B0LP6yMdnD52TZ++LdNuJxpKo
	 0bBVJ5tP3Htf0v+wLfWwozG5MuYR4pBjUSKK3mkoU7kW4QYmm5XSXuE+6csSHAQaE2/xL
	 6TT6rwLyfyDgm/z13QoSp4zeCqny+3GWe1yPEwRooIqkBeFogcuu47CYkfeyjIHwxDYag
	 jiDAnxG0WzP9AG0/cfoGyjq1YzhVyLxi0HhblnEYKnpG/X//rkye0Uq8mprYwhD3Af4/Y
	 1qgX6LWGpoerW5ICkTnmTaOtyjH5+a0M1lQOgghj7/3O4+rcwbh9k5N7rArwM+pjb0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNH42nQ3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303155;
	bh=fMq552r2CSBWv6m8wNgcx25M3e9+L13+rfoSVJTlS5k=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=saqY8qnhSXC7bmtyLZ99Z8SgeTlg5KQOfZ8PMo1eGPc/EMNRlUV/RJyyatjN/B2ie
	 jfA2b0ZrIz3SiwjPugtleDGNUyOTd74cMw+w8diqcWsxRarm42f8OsGvdDXdqdY3GL
	 DFSpHxWoGdaBL/I+8qBmm/c3FC/BDZExnh9P7i5si+kUx2RJSe0LEwkVHkls2huzsG
	 bghFv+YQidfvqhvRYERxZ7jM7AL9C1jPQF1NVPokKoW/Vgg0pKx+84YaFQ4BXCyUoo
	 QWXwfaoL5MsmNTMWq95rCuL0XS2BP4R6hMHj7yATpCeCJqlrsWsUUoBHY0xAo0lhAe
	 fqLnOYfq54zzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B758580C10;
	Sat, 26 Dec 2026 16:39:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E83DC266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5E8280BFF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BrrJQT91RUyb for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D277580DCE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kNH42nQ3
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D277580DCE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:11 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso37541885e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303150; x=1798907950; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vAW1kEkkEyykX90Zt8Hf+yE8EyfJIpAlpGWQinJVrWs=;
 b=kNH42nQ3rI2IuiHJVK8RZ0tIeyPaKzU9eYSnWUULpgiySSrw/JaFbPbnQ1LWlWtCqm
 QC116FejF2Vg+Sd4Mm0i3xMzPjiFDXdLIdSmt9OrC4milto1WgHhNLlylMW3zQW0z7ev
 2s5m3vnfTBU5pMsy4YIRDCZRQSotdmlDXYPXEKJXwuzgo1oL/xzNl7Dp7OoeqEyihglA
 kLtyCKJFbgdAxvVfUVtzXfwobCR9PqiULFcHLXs6k4tg5g3jRlECWtekOd+MPMFJUcWy
 nKj4TFP7u/RjvzxYMa2YJlSe2XxlbdHzNep95laXSPi4hkM7KEip9vzrOgT7XQXQMRCo
 4mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303150; x=1798907950;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vAW1kEkkEyykX90Zt8Hf+yE8EyfJIpAlpGWQinJVrWs=;
 b=PF1qx0nptacfGCY6QHi9OcvL4xLbQ3xI547ZSveoFWAH65ypJuKXJdQTxvVx6BFWPi
 T0ZR4PelpLbOQ1Hn68O4WTHt1as+081FlFTm0GDxa4nKhPGxjDHx5g7/Ie1UX39tqxAV
 dHP1OKaL2iWhBMdqAcNsWRPNbkfPxZvKruuETviG9R7TFCOPwhvDLdUx3pujoffks8ID
 8kx+4BhE1yY3RjfB44cO51bdxh2vD4E3SJsJgaLvKWc7nDMV7LerPnXvCCZtU9UZhun8
 E7uMfBUFZ3+fwYaAoOp+bmoi4YKuER9lkGJNOjWRx1DAOy2FMKGZyxRVhlAVTAtBUsVQ
 jwnw==
X-Gm-Message-State: AB4q+uE1e+5FVs8lufDdqfc2RVQus4eTp2KT+I01SvuzWb4k/60sdEM/
 KGLexJsOjbUI22OdzTKp3XIN/dlGeNPwbuDEJOPnBfSt2dKTtGalH3x72DdSEEAT
X-Gm-Gg: AZFdTZedMln5OS4zNshNCrvEUUvwSnK/DsrE/2qbvBlMjL32a+MUlKBX8QkyD4sfQhQ
 zdEjxCrLef4KUhDmBohpOt6im1VnKqKF6NW1J+bCx+tLolWfG3zxSgngVkzC67Oea7iznAeV773
 htWnDSjmdZiJkQrtQkJwEffDHmTLy0q9yE17QfPDIz2XQHIUwz84jxAwQgzjQakunQvY4R5alJ5
 PXJx5O6YzgPwQDRTReYQu4QAok99Uo+WMscjHem3zYFhVzFmLAXaErRfZc7nWt4N5HtuN0aIHQz
 ahjHdCRT0XZcMcKFjA7c5wM/qnxq4spACpkTtIa1jEcXa9iRR0vSiBZAtmr0et46EqCHjxFLbEz
 LFCLnlPqXedOHoaAbjpD6X6S6941qdnh5wuBEUlJxTcuYSo2YLLn5RibpYUJTSfK9T4i9Dm2Ewm
 qYrv860tZi9RsI0fw8F1NtZNwfnlcgK8yB+hpqb+f9lzAoz+FsZEISes1XBHke1oLsz8fhj/VQW
 7GaCDzjMeGvmR8EObkweudK/B9Si7EkukW8Aojlv4g6nA+QPhbZ1IyEYuzbRcl/0U4L8bnYuV5G
 D/3oK0U3eEmlyEOxyBsVpYOUOz1uj4Qb2QMoT2Lit36Xs3Pn/RXmpLPTSHJGP5EEwJEldqehhy3
 oaOkLXpcQmxU01PkP5Q==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id
 5b1f17b1804b1-4bdcf8f01b0mr228173065e9.33.1798303149843; 
 Sat, 26 Dec 2026 08:39:09 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:34 +0100
Message-ID: <20261226163840.397707-14-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 13/19] configs/orangepi_zero_plus2: use common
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/orangepi/orangepi-zero-plus2/readme.txt | 8 ++++++++
 configs/orangepi_zero_plus2_defconfig         | 1 +
 2 files changed, 9 insertions(+)

diff --git a/board/orangepi/orangepi-zero-plus2/readme.txt b/board/orangepi/orangepi-zero-plus2/readme.txt
index 2df6dd9b11..9522cab4af 100644
--- a/board/orangepi/orangepi-zero-plus2/readme.txt
+++ b/board/orangepi/orangepi-zero-plus2/readme.txt
@@ -35,3 +35,11 @@ Copy the bootable "sdcard.img" onto an SD card with "dd":
 
 Insert the micro SDcard in your Orangepi Zero Plus2 and power it up. The console
 is on the serial line, 115200 8N1.
+
+Wi-Fi
+=====
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
diff --git a/configs/orangepi_zero_plus2_defconfig b/configs/orangepi_zero_plus2_defconfig
index 9c06a7b3d3..cc4e73ea84 100644
--- a/configs/orangepi_zero_plus2_defconfig
+++ b/configs/orangepi_zero_plus2_defconfig
@@ -6,6 +6,7 @@ BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-zero-plus2/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero Plus2"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/orangepi/orangepi-zero-plus2/rootfs_overlay"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
