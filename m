Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECDB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sto4s++F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itJOPD4d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 574CD6066D;
	Sat, 26 Dec 2026 16:39:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wcsbgugea723; Sat, 26 Dec 2026 16:39:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DBACC60658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303151;
	b=W1adD3MA+NH3JfAUdKygb6xe1KCypUKMXdFn7TCwICgOMlaTMttYvcn7EGb9EUkefT/f
	 lGKKUlrYhMKnnZrQwUw6pNZ0ht0Dh06HEv/wsr5UdjdQ0Wi6AiAONqMuhqTkGxsQ/cQ0E
	 IdpIh23UMZbfXGdhjCcbcJSMLLbq71eRJN9KMoOdjJwnj2IqpheRxSLXLDxmsBkzBISa/
	 ZoyaLaVaySwVMWZhcvnVQOfmTOHYCEY+ZbR8WmD7SUAYCaS7zrMzPD2JmyLg4LGW561RO
	 NHrwL20H/ugZfAfJZFd+OCuX6Ag7iMhxQoOeY4gulv/+Iu/Biv1YUaTE42Y4YNx4qlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rQrBAKUGIzNK18ny5NW+XyqfI9IoM8irzTgYbOk4i7w=;
	b=kKNR5loEDkKxOfRnqwtjGGRoDw/U5Um++iL/U8UymofeI+uwqlPpkIuuaTr93FQLsV27
	 o4zTdbGtbsx3mK6fIA6rrCTHSttUWRu7Pxw6uINWSArWPZ3CP0jS1b5d306bK4hXhE5II
	 hrQH9OEBzVjieJb4TiAH6lcYra5tJcPbnQMN6AJ7YjJFJBqdoa1uK9X6beqSlP7Uh7Ym3
	 T2pF+k7f64INcVrqP2Ap580EnVpgsxVXCfpy15iI/VY7OKwJi8nOCiBndTmXv2w+ojFuD
	 UzFVa89Tnwa2GMRsuqX0wfv+B4nkaSM+QXRVlegwMaHIZxOMBvIE/LNe+hhygQzjnkQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303150;
	bh=rQrBAKUGIzNK18ny5NW+XyqfI9IoM8irzTgYbOk4i7w=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=sto4s++F8dVRjHYLdHqawBTQgv+cKE2yVUUeOHq/+QDcFF8/ySSH1Y8k+MspSolNQ
	 bkQX3sBm47YaRk5k1CmKHRIznEmBmgp/QslMVk2glGjNfpy9pLKK2IQRirRrW3L3dV
	 qZhCRIH0j5R57EBRefu3tUIvEHxFuvDlydwdT/a4Por2SXhRChllVXX4ArKRyjwne/
	 c8UNZiPrTGfAy6CGkOwF3nYlMXR5NY5YklnK2ObAdvJ0RaKD+z/XMJ6Zos22vALvfW
	 lZ2iW4xGLpIL/CV7pg85Er82eHuDru0CxoQQmUXG5BBWLBG9pWd4W61upd7Pvpiulu
	 p328N5HiaP1HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBACC60658;
	Sat, 26 Dec 2026 16:39:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E4AA622B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E1FA24043A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MjHMHRnE0fbv for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C895640354
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=itJOPD4d
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C895640354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:07 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so29069955e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303145; x=1798907945; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JGG5LbxH3utZJJrF1MnTb53rqtqMvJVCvUFiTyFgX30=;
 b=itJOPD4dN3fAavxfRvpZcV7r8OTUJmK9EHqiHbhVGMf4WlpvOuX9ToLIgAsq/8SOqy
 WJurVxZolck1MeuROxGWp4RZTV53iDm+xQeXubgqfmzfradZ44XpLWjAKa5vp1yOreCG
 pDND5trXQOvrSkzsC5uJxFmyzRuNjzM9ItuYjRAO+YJyRuMDgE4JPPUhBrWRgbWhI89X
 0BLB5Wd8yOp6h+ON7/rqdm+nesfCGctK2tDC0fb2uzhk3ElvU9Mf8dX/ukkX/qo8d/F5
 pgi07T7Y4TZyA/rrD+m3RWoLuC93RlE4HwZfyGiosD2EFaCNmyy/PjEy0sVaadxRFy5C
 mw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303145; x=1798907945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JGG5LbxH3utZJJrF1MnTb53rqtqMvJVCvUFiTyFgX30=;
 b=KuhLDhDA7uqsXST/9kcjDNsOvD0UU98uQ9/I+c78gAHVKJcRZZGNWY5SA/dctRwPSj
 11RYVQnH90mbRmYmXimfkkv5s/L1D9oBp5UW4XcjaHZc9YpcvMMBJMFCNi8Ce0mtgkXO
 NaLJwGaJqI8CobiQH6iQJ4EIed3XF2gvjSkf3yZ+u14oSoy/FTyoAfwGud2Hx0VRmvNS
 9FV6CsLEiqK4+znIDvTjhEcKb4ZGALlrcuERk8VQfZAp2SQrbe2tbxwNNromqYYZL3wB
 FWMY5Af2DmMTFhdUuNM3HSiDtebVmAgVcrHIIc+6fCmzITBlLaKg4yPuvlYWu0ujR4wV
 4yWA==
X-Gm-Message-State: AB4q+uHDm3/Q0SKfm0t1uhXmtd+82efZTL2zz6NzF3lB7eTu9dPCuJSa
 NIz7YAtPrD7oqAqo65Cte2gXhkL13tCaF1qhzMIdfRDC+QqGtao5/whd6uHoMMOG
X-Gm-Gg: AZFdTZeNfGmA0oB1Lh6lxGMzQwN+TXoOToH8zPWQ0LVHKuDZqoWTlytFh7zX7oBF3A3
 9ey/l5iJHpQVYWOU+gHjzf1PqXulR2g5kEB0MvlYqmNP7a+IROjpZes7LMraMfW5dCflC8jDOOz
 rxNKcgCR9u5faJYfYkIWAsIRBKtmtWGmUJ6vsbfsLVimf/K6u31x0PA21AyqCwpAAyXxloObW1P
 4WYCqz2yAwVF2PnJ8SCulhYxX1t6Uv+xu8n1puBX6i5OTSVEh8c15skIJYdSi7SHIUIkY7AjffY
 ziyBPlprnqY9BXszYb/y5Y1zjHqPTuy3SiGU+a5qM4pfha82+o/3bGh9ncvZVW4AsZvyOIlAyJ7
 K/XxN0liHhu5lD+3YHsZq8adF/4QVqWrjcTjqu+3VHYAc+fUMaELgbnWGvfstpq5j3obGIpbmx7
 uUOXJ0PNogHrel0owvYoaGDmR6G+BrpMN1Ib/u3Xy7EOuaud1F/lv3cRz/59rxl7M0iBinU4PMY
 V//Jt+DXKK3ALEDpstd1N0VYpn1JHTjrh6Dxlm8YZI340k22hn/OMby13Z3wGA74DBSjKaQevSf
 gElOs646AFedlzzpYfjciZmrC8X+st/qooexANVEhkbA6quIcV4ydGb0drr7i42zOfJ2y/dtrz8
 6GilZhgaVOFvxoK64ng==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id
 5b1f17b1804b1-4bdcf8e36d6mr223248485e9.31.1798303145370; 
 Sat, 26 Dec 2026 08:39:05 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:32 +0100
Message-ID: <20261226163840.397707-12-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 11/19] configs/orangepi_pc_plus: use common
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
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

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
