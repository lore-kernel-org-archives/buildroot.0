Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F9C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Foak10V+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPNx2shH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97EB460638;
	Sat, 26 Dec 2026 16:39:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNPEMzMKcw_6; Sat, 26 Dec 2026 16:39:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0606560664
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303153;
	b=kgDb8D8c+i/8dUNGnlxW/gR8VNxBadx8cZ2xRSdWras6CuR7Jv9S0xqzL86vYFKzEGe9
	 TiDwYHHuGyxakSgtJiC6pxadnjoVXQpsuIUeuE8sXQfVyqSlAkOd9IHpHr13ODh2cslqQ
	 +b7evQEqAJtDCSGF4vbPf5ZP0b42smv38ttIU8ZTYa9tVJOTw5lcEDLa1v92UUhKdxPbC
	 Ia4SWyoN3lDs9lxrTNIJgniy0BXbXZ3SADNwt3MxMyT75N0JUTUcnbSAqFjFD+Es/rYXo
	 RZCs8IQsZDjq2crLI+oxPAAouGw/s2mokwpcFFfq4De0obH71YluiKHBbcrRG6EYBPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vR/Qhgmis/9DwDZU6M+/pWT63hddeu9uogaEKqSg91E=;
	b=mT6cmwc2qzaBYj0mc/EaCrygRBUwKaUE7DG482f04O07JahP4e0/VWfumUgg4XbAguCY
	 SITR3hE797Yc1hrvjMmUfZre+xIeMiIlBF2Bnl5AzBKoNwpuRQuEsTnmG840VzFXkG9im
	 deoSnVhVRUwKIlbM8ftzNuvu4L37w1H3NyKQz4JVWieSvRZUy0WmqGjmpPj8TfB1z4GRE
	 6+cKqO2T+H2hvSk+aCkvt29C83+nMOFdIcnZno6R+U5S9KKEoJv5UzPDToNrmUDbSVibm
	 83+ix7zyzd7Bzpp5Dvl6xY+FRH2UJxLw3f9hQ92vUy3oXUaWzKOuMW1Ww2nIk3V9uCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303153;
	bh=vR/Qhgmis/9DwDZU6M+/pWT63hddeu9uogaEKqSg91E=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Foak10V+7YUbo17rcQRzcTANNVMQJ+1Fb++Hwy9TbU7L1oF67Kc15jicbOKfCcaS3
	 nNpVm3PenMvjBCwu74Qvc3Qwn41hpxpN+ryIy4q2WSjc5/LViHRbhI9BqG91gGlfvd
	 xG8c4ezANMmHhanRndoqAqtFqCmP/uTHBRtthdvd+IivbiYspX96Eos/m/9MlqIOb5
	 uptsY3cT4TLVucNyFSSRXbrcX4nxBURExx0a10rEKzymbLsWrH+Gl1GnYRRPCSzdfd
	 VJagKPD2pSM0BDkr5BrTCXwBK/vV8L+L65oP/HS+tshCO8WzUH/RfS8bJdJ3T6bzvw
	 PPHXyU2eriynA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0606560664;
	Sat, 26 Dec 2026 16:39:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C9CD266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 729E54063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2tIoaYxNsiv for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 503BB40354
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pPNx2shH
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 503BB40354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:09 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so28848005e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303148; x=1798907948; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e6E5hV8hzdebvYY2bR4O7CUUgqio0WTjAxx8WQWInaQ=;
 b=pPNx2shHMGitYmRzDVAhJb86wCLpSFzxUkI+rk3t/3n+wvk3Z+K39uVnZov9Tb55oy
 FJLsV7fsQ1dO13mS8A8j9AVGNstySINfG9tdlj7Rz9ZQcGtdWLXkiSMxkBa+1Mh27Rc/
 z35SDYmWlPs5gMBPj9DR4CuejcUD64gETUfrXi55W2r/dxoC6x2wMHZ8trrhvS/U3NFl
 rVi5XwQC+e87Ae+Iv4SPjsSW713kgc4KZpx4CkxtEEh/si6uj6ik9BpfMG52yZfJMjKQ
 oRVKimk/e2AIRk0QGhkQoxKblzhCFY/OuyTP4XEkDSiLMx5V6d4VFTmOtRbBFtDcv3Ql
 DI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303148; x=1798907948;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e6E5hV8hzdebvYY2bR4O7CUUgqio0WTjAxx8WQWInaQ=;
 b=T+mqjqZ8BpcZEUjmZ305ylgpAOqqDE2X86sUNdDqWpBCY+ruijR14uA8B9Hw1hUSok
 ya6EZMN3gwPR26ptnMSVN7bSf5WPLB3H+473oHgXynDORCefydmzxpQil6awSrL2iXay
 +CIt6Gm1UOGepX50JcgYWHsRT0nAde16TYA9hFWU7y3grT+lAd8oJ1CeAWijdZXz7l4J
 M0gOUO1t9XtNNMssrrQmedCV15a+kku5h8lNT4BA8F8fZuI83Xy3ONNiyc7qjBVS/vkY
 LbiXne6lo0Ozko3R6wLJ4gdmzsJXCkEiRr5XyyRXtlNFHZnrIXakQbRA06lY4yjfPaVM
 azlw==
X-Gm-Message-State: AB4q+uGwmLZQqIBISl0XsQa1myF9bwzeKKIE6N5fxGHuRXaj1sJSNVuT
 Eo7lt+wJfvhldlmomswHsi+jm/olfud7wu356NWznw8PpED/foyDjNEoNJGvgC6F
X-Gm-Gg: AZFdTZe87+2svxV5fzXF2cBj5NnPIL9VA5xo+ldMULdoCmjOgpTSeMo8Gn43aHJEuyd
 X+sEr2m2AFqIkSLWLjbHoqdwbWqIqwPzTTuTDm7FCvFkYhnVlAcgnbwh3172nVpjN0ktiZG5+sg
 T4OB/dfo5bciVQh1AV1D4PA02dm5lT2TTaPIXJmXl4ZceT74IK+6eHf5NLx1bA9ZyuVPvEwr50h
 6y6dZlJQy71dLc65N3i487NSHpgnrGpBfmo4EYvNm/Py0eTagndZczXwWgtNneUHiVsfZvtEj97
 L9awKTzFw1obpnqktTArcZo5MvjVY3fD8l+ntYkKUMVNgz6xx1JX+GRWvA8QchFq668owJCry2f
 cXOqe8bdIAPNJq0PLcrix4gz6BEmfnNp0WvpafEiGOj888fozWePFGhK2+86urKAICEygje+3ua
 lNtX9i77dun6RJnsbuIg84ivfQ+DvYLY+mFQvBfyqdijTQM2vvrr+JzOES8YBZ9IiUGS8/jgu97
 CDw4Y67G/9qHFcjn40SKgvrGFLrj9Ctthp+MeaHIQiM7QU904EiXZUn28wagc2+OXB2gQKEXbGv
 Ru5ga/MZBvVusXWzMrTTtlKluN6dKyDlQio7Enzh58ZdBVo+Jjk4gvOhhXuYu6LOyQtLPeyamzy
 vNR55eiGJVTCuNcdbdg==
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bdcf8d7c60mr238204515e9.25.1798303148062; 
 Sat, 26 Dec 2026 08:39:08 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:33 +0100
Message-ID: <20261226163840.397707-13-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 12/19] configs/orangepi_zero: use common Wi-Fi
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

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/orangepi/orangepi-zero/readme.txt | 8 ++++++++
 configs/orangepi_zero_defconfig         | 1 +
 2 files changed, 9 insertions(+)

diff --git a/board/orangepi/orangepi-zero/readme.txt b/board/orangepi/orangepi-zero/readme.txt
index 1afdbb7847..bca6b615f8 100644
--- a/board/orangepi/orangepi-zero/readme.txt
+++ b/board/orangepi/orangepi-zero/readme.txt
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
diff --git a/configs/orangepi_zero_defconfig b/configs/orangepi_zero_defconfig
index 3beacda7df..2660dba824 100644
--- a/configs/orangepi_zero_defconfig
+++ b/configs/orangepi_zero_defconfig
@@ -10,6 +10,7 @@ BR2_TARGET_GENERIC_HOSTNAME="OrangePi_Zero"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Orange Pi Zero"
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
