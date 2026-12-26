Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54D0606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qoVJl7og;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJKZOF9m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 984BF40631;
	Sat, 26 Dec 2026 18:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lJPvxOndbNe; Sat, 26 Dec 2026 18:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA7424063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309436;
	b=T+2pjkaZ6/MvU5MI5uAkMKphCnh5AMpCvP3Szk7G6o6pYkONxJeZ5bgo6rGi8KPgaEIz
	 nBfAbm9pWHwEl3TRom6wNdU72o/91g/hIOS+pXCEm+hdMnUEe0HcxAEhLoSn6CHYMLD6v
	 tuOdE/whC6DgfgPe4Nd6s1bb7wIUxbV1bXygIGh9UJvvqTSr7NZmD23cA4BOCoLxA4G1s
	 V1QJOvwY3+5rJsi9tXGAGYq19i9FoO+sKNQqjyI8V6gK0Nqlh3nDcar7vfhKdES6t1cxL
	 4jm6fM6ShviXsuMICopW6sF9NuR6rV/v9BDBS5J1ZgXXV9ATWvIYfgy3mV8YnsGnTjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309436;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kLVcYt6Js+sbVAAVFazJ5X1xSj9+6q/VfM29p/Mezzs=;
	b=c0BXbPdEADmf+qfdFJcyDvMifBQpPSexVw8Go0cT0SVZOU+vdSZieJUaD96Lxp24isD5
	 i8Z6jvCNbKA4URS/qMhXGX4M2Z4+ewMQ+EsFpPMxbJIhok340bo2p2eMoH2lltDreNv0Q
	 Pr1C/r9V5eUNnUSNFi/A/wNo0+tChYGVrFg0S/sGhAXGDjaYq1NP7jpDYliCCUMgr2uCo
	 nYPFdv5zMk7opq8TKtiaVjBbLzOvZ1nT7rq4WvpzAIt51V4sxYCargc12nPAkNE23mXp0
	 r3peWl1rhiHAfkFIpT6fXwMNHJrmIqGI/Yi+bmIVOy8yNB8j3+YfCpRBdIGrt28YQYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309436;
	bh=kLVcYt6Js+sbVAAVFazJ5X1xSj9+6q/VfM29p/Mezzs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qoVJl7og1jhWCld49Vpqh0WpY5g5PC77/OIsNHLW/rRv5BD4J7JXyYbsjfwPjC5QB
	 C2DfZiReqjWTqSxCqDSGvFHRHn4AWEu2qhn0CNrX+cpgRQ04eCQOmMDAe1ztCl+/CL
	 Co2h46DmoqcGH/3sfmZIsu7R18JKyzVeoV8oB/NI1Woq1rLvb66wKjud+aSrhE1IGh
	 6qDh6EDYbU3QRzxcnPpp5RciLp4Z53RCZGM6fVfZaYQkWSeHoRIpt5jp/bfzvxIcQg
	 tp5FbmvR8dAfjx2pc0iYRUc+kfRdOJDh848CZfSijJLe4gkj9Ox0WAx11RaHpwt1fA
	 DuCY3q6jbU0Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA7424063E;
	Sat, 26 Dec 2026 18:23:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC65C49D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD4DA40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZO1tbLQ1mw7 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B0F2F40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JJKZOF9m
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B0F2F40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:52 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so3450953f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309431; x=1798914231; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZYXp3S7AXiCIPSqVtmmjgDD3NZeWuiNRbtJsYM9jCKo=;
 b=JJKZOF9mBG4NkeNfHE39fL8QEDMeWQ0COxYFnIuiDx3ItHb7STKs1YKecMCuLggzBs
 WYv2ODPFl9xkc1nu8WRhsl6vvryLJcnYtrDILuOrv9SkHhktzsDBeISYzQ31RGP8rjOQ
 jZlCBLdc+GglxCsfOwwPfIaIcxoeUag9vuGZELrgC4xs6pOREHMxywkohyjNctLxCkQC
 98xIC0taCqpHOVuS/vSDu7Z+tP2I63CEXX4TYOxcrURiauoUxPZz2fSu8IJoXY981vey
 BFjZOwwMRLac9NBVJPGYqj0jam+8Dv37IGHcAsQMvIDO9uBgX11PDxGKt85MmlltUhGJ
 b9vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309431; x=1798914231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZYXp3S7AXiCIPSqVtmmjgDD3NZeWuiNRbtJsYM9jCKo=;
 b=0Aul68fS0Yilsek3qyOSBNNnbHY8TCqLWT7bThHZEygQh/ntBbmzpxJhqBNqdrZXHD
 fhJMMQoKa4p4a/UkjF9Fvy/5cFmH7ZWGgvOWi5B2Lla7tKkmN7XuaBpM9QQ34Vjdaq1S
 AFrjVezcyqdB196GN2P2XomhKnn8a4UiULydrjEXJC64Npb09vj3ev53fHW+dphVTGw/
 0cQQhFUpPvgo3tafVQdqQB3qlcAPU7NrkEW8YhMPJz9B/LlyoASeuizYiQmntOX0BMzg
 /i1Kcz2Cxawi6HieJg782pQo4NfzGGYNRtUAj7grjPYKocxnD4fiRK+vDwzux/kDSNpR
 DG/A==
X-Gm-Message-State: AB4q+uGjFkOZFeD8g7y4f4Rqo1RJRp/mvuRXwK21G2HC71thMDz8JLVS
 o3jnQaW0HSWPwWwmd8YERJL60Fz0wvD8PgOmAUyBK8tO+LPff9vdhWGSj7OgMpuv
X-Gm-Gg: AZFdTZe694M6n6k/2xwk2yKgkzvq58WXYbsG7xdYe5CdbdGZ1ZT5Ez1qEAIyKJK8adh
 VytKlqXd9+MZTWOC2g+ZPHGWM9ku9Vp4D0RL2DpQPJpl21kg0FlmCJUt7K+oVxnTico67IGzcbf
 cRs9JrwJZ3QDQmMCyeAZ+PaP36SoRDbdd6XSK7WPaXAWoeVCdgn7YJdM9SGevoxCcrQDLZYFH2V
 BqHtyZVk8fcxR9hZHqdWgnh9ULX70XCEPMTqzqnidQZA210Kzt/cm01lYfdEOtBP4hB4zvfDObX
 jxtHWZXenDuLv2yGwtEo87HMkfkWyANYADRfT1lsS5/QI5GLcYT0vqQwnI2UFf0NQO2BjNLYcec
 oHhKERxRl42vn0orE+OTnywJ7DmEIM87bUvHKJg9xgp8AV2gu/tVKewsbYlYzJwBV1wN+28PpJC
 spSVjh4ekC9OQcSKxqzwpXu1J+i5FxqUae52tjJ5VjPZhvezQ3TfoHIeSgnBqQIXzGqWmGtoAct
 wP4PBHyACzt45St8t+9cwfpivgTRiBQgYeWXYvmTRpCDjxXIsLInmIHq3QJdbY6qBcZN13Z+1M3
 RCkbRw22l+biPIncZeLKXI20kYdnleaWMvJHcPskJHRSen09TrZNOTKNCqY5tMtjoeHpiOAS
X-Received: by 2002:a05:6000:2b94:b0:4f1:4ddf:696f with SMTP id
 ffacd0b85a97d-4f14ddf6b13mr8482233f8f.28.1798309431188; 
 Sat, 26 Dec 2026 10:23:51 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:19 +0100
Message-ID: <20261226182332.679010-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 06/19] configs/phyxbe_tess: use common Wi-Fi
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual. The network is now
added on the board with wpa_cli, there is no file to edit before the
build.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-7-angelo.compagnucci@gmail.com/

 board/phyxbe/tess/readme.txt                             | 7 +++----
 board/phyxbe/tess/rootfs_overlay/etc/network/interfaces  | 7 -------
 board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf | 8 --------
 configs/phyxbe_tess_defconfig                            | 1 +
 4 files changed, 4 insertions(+), 19 deletions(-)
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf

diff --git a/board/phyxbe/tess/readme.txt b/board/phyxbe/tess/readme.txt
index 0bc12867a3..f45ca612ed 100644
--- a/board/phyxbe/tess/readme.txt
+++ b/board/phyxbe/tess/readme.txt
@@ -67,10 +67,9 @@ must already run the network_adapter firmware of esp-hosted-linux
 from the same commit as the esp-hosted package, as the driver refuses a
 firmware of another version.
 
-Edit board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf, or
-/etc/wpa_supplicant.conf once on the board:
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
 
-* Replace YOURSSID with your AP ssid
-* Replace YOURPASSWD with your AP password
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 The MIPI DSI display is not enabled in this configuration.
diff --git a/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces b/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
deleted file mode 100644
index ef4b2be584..0000000000
--- a/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
+++ /dev/null
@@ -1,7 +0,0 @@
-auto lo
-iface lo inet loopback
-
-auto wlan0
-iface wlan0 inet dhcp
-wait-delay 15
-wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf b/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf
deleted file mode 100644
index b43292b0a7..0000000000
--- a/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf
+++ /dev/null
@@ -1,8 +0,0 @@
-ap_scan=1
-
-network={
-        ssid="YOURSSID"
-        scan_ssid=1
-        key_mgmt=WPA-PSK
-        psk="YOURPASSWD"
-}
diff --git a/configs/phyxbe_tess_defconfig b/configs/phyxbe_tess_defconfig
index ce436dbb8c..b58e8ee752 100644
--- a/configs/phyxbe_tess_defconfig
+++ b/configs/phyxbe_tess_defconfig
@@ -10,6 +10,7 @@ BR2_TARGET_GENERIC_HOSTNAME="tess"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Tess"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttyS3"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/phyxbe/tess/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/phyxbe/tess/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
