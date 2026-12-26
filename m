Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37102606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HzhR5XXz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYGfW2UD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1032860684;
	Sat, 26 Dec 2026 18:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZ8D3Wen85jG; Sat, 26 Dec 2026 18:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BF9A460617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309455;
	b=bfA4YLLOSBWSPUD2okCS71ubpD7Gt16s2hfCWxEOKIsFj1YHTjiI4E/F1t6LoxUAA4qd
	 9RGhXwjqjrkvHBwzZEcY4HN4O2xDzwEWfagY7ayTwqi/DNSglda+NbJX6tdY22aCedZOV
	 M++YIzc9oeOZdYxaQa76qw8HyPs1VG6jrx3FbhsAEbCCq/eSO3dJXORBEgL6OO/bzmLMC
	 JjNSUBpl3xJ8tyY7vYMRJU/LHP2AMNG8Alm2oah58W8Vj5cMMPmYggLFboJmmvO+/P84M
	 PnK6QUGFf71YVGSZUyaNVgVGwXkZqqQkm1SQPwDbbt86FTFoq/ncO5zVWOvA5iTRXRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CEF77essm1YENMtBB5yA7TYi91Q9jUEX+LwlDZi8VoA=;
	b=CbpqgqD2y3xk2JWmSdd2i/JzfaXsBx1q6SL4RAdmzVy7rGppDLMGa1eUZqLXqrnzHjZL
	 ggA0B70COn3cPK8bG1XimS9FOxe5bDTIwO9kKypRPUnXBAgEhaC7oy5WUjqot45CHcFfQ
	 /U4VyhqLtkt7iyBVsPpxhxrfdGEqp4P564zLpEhqABNZhBeCGnarLefoYWW4QtF/6E4CM
	 eObLZU3EKHZ8w9LkxD8vvC1PT6ifPHJMn8AldEb0UFsmFogBPF65wa8pkVOP1HMLq6+gk
	 lvO4knyTmCAB2dfmXOhtpIOQm0naA8E2LUNTvjncY9fnI0lfkrfvlfGndUSl7QdiiUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYGfW2UD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309455;
	bh=CEF77essm1YENMtBB5yA7TYi91Q9jUEX+LwlDZi8VoA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HzhR5XXzn52zDcif18GHjbdDGmNNc6zJhahJeRchKuTaw77h1ddWPe4tZToLfa58j
	 SUxihzQr0UNegHnEoiA8+s2ArBmmKiJJhNsgNg0mTGxPWGYaUhmpPBBStN8dwkAImk
	 d5krcdl9fzCrbpiGBw+GONOOHO6fM1Annj2iTnfSVWeku2mvkGhrbX8TQnnl+EbiR1
	 GivzlJyMqZd/smbvgvuutsNoEW9jiAE5E0a2X7TXqxVtXuAaT3QlMYOvCA1TlOv/Zx
	 Dpyrk7OKYY0E39RCYoMzk1f2hXsbRIecATDVklTz5kJn6h3k8zWtIxsSOeTOBpOj+U
	 kZgPBRxg6gD8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF9A460617;
	Sat, 26 Dec 2026 18:24:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DFE892F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D190560617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNw7ArHSUt2H for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A6FCE60653
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RYGfW2UD
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6FCE60653
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:12 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso2574591f8f.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309450; x=1798914250; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=othq2MjOPLGjZ+4l/B8Ql+EYwAZLfn4W/C7uxXqszxU=;
 b=RYGfW2UD509EQ/oefPTe+RObb41JpYT3L0iyXvu9VO75PbE2NDCjjCx67KlPnnYDWD
 c5gqv5+xQZ7Hmi+gVJ9xRhtAGMDA0spDZOfENTMIa1oyTTtryFsjjJiBoeSCOx2d3AuI
 IM1FLXCrAz+hK6pYjNBCpzUYnwrhVGeDsleTbuo79ngPKm9wpzEHo4WLfDf/oPupjYEB
 HLZ1dZbJI7uQJEQ1gaebJH3HcPttvrVz6jTuCeRrwaquF67m9amr5oy8xOtq0w4s4LKu
 34WEcB4RRgz5UM0FBRdiEHRhIBMqO155fB8DuHXjwPeUDqMN/viXjHuDwY9WOINPrhkv
 nFJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309450; x=1798914250;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=othq2MjOPLGjZ+4l/B8Ql+EYwAZLfn4W/C7uxXqszxU=;
 b=c0ah5OodoeZMfL1HYXu6uFsjtDZ1sJuqkhd/CfTAbipMFoIV2Synf6Cxu0TDMZ3+fV
 +RW29BmpGC2NepAZTKzFs85qdcdeA791Bk1sdlBrARKEwAbCKTvR6ww0cJslZ9mQquit
 9n0rl31Mq1lgWpirRHe6dojKaU4VWAB3ZnI4xim6DZ9BY8MBJ33byW8hIoTMskvryI6a
 /Pd2OGBa7ccb7EdxWzObNAIy4SYiS52hW1qn4GSbOKsFGAJ2bE17ol1tqLA4xJjheM4o
 zYF3dOAsFiZ7AKzmrhmvS/QmmgI54muFM9BC7VTUhADszSlxJD/67yk6XzvUfLwkN88s
 l97g==
X-Gm-Message-State: AB4q+uEQrQSq8UahpBEj6ysJq2W+gNXIyEUcdy8+Lf8wjM29w2CP/1kW
 XKY3/UELJFdL47ZkGN/ANVOunzNArbaaRFCsyiFZukZ+ztSPtxtoWDWw3NOklAy4
X-Gm-Gg: AZFdTZdT6Wo1ewxiaqSlTR4nsUFn4e+psukdB6IHw4t+lBne0zfYhjLFuRu+AjhtfsD
 052J/UNGK3uxZU5KvSOtyJ0YXeaKw68jnS9clmohfzPXan2QbQLIC6drkN7w1yvLNq2+YW36WPw
 TzzKWp2FRaKruw7ky/ymdwpjbfZYkO4pBhEz+ho30tRBsI3ytzm4tApCW7UjPylkk5XvTXbfWHc
 gn8onWF6C80u+hQgS3rwSqDng4tQyvQrEaEceHFeyWFqZsFmZPBB/jzrzWvwmWqamqCYwB45LF+
 Xi7EdJUq7ABN0QEYognjofaA1Dn1BDqM9MuHRmSeXA41llsCDQ59dOxIt8Us9akGR2RJ0pJqsa/
 kY5oc5pkm22+bJeSh3txZR1tCm/DRJycNYCEBYhEyjV+vYGOTC2uAvJhNJJlPp0w3JxvywbRdOe
 WEPlTUM+pwGfgr132jUvRPR2zx2nGLeKNu5ry6wC+rR/9/n4Ja8/9ONmtnTlpmwGRNy8K9xlti3
 FDbmacsTNnaM9P8G0UPicguXNc17rP2Gzy/REjPV6rCMjBcOW1TW6yJ4fOaBzqkFOMP6PCZ3+gF
 SxxKhYERtRyPp0LvWXX9J3pVZlOyq2/aHAXt9b6vpmtFZ3ty5zblfLH+SwabxkarYijyfCtRFfq
 QEP4PlhCSFp05WByhqg==
X-Received: by 2002:a05:6000:2c11:b0:4f1:5339:6e7e with SMTP id
 ffacd0b85a97d-4f15339708fmr11072166f8f.52.1798309450535; 
 Sat, 26 Dec 2026 10:24:10 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:26 +0100
Message-ID: <20261226182332.679010-13-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 13/19] configs/orangepi_zero_plus2: use
 common Wi-Fi setup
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

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-14-angelo.compagnucci@gmail.com/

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
