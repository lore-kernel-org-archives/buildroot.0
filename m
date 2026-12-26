Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2F7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UlTFb3LQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiJKvDbj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AE06406DB;
	Sat, 26 Dec 2026 18:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e1yHzLwR_BY1; Sat, 26 Dec 2026 18:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8F9EE4070C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309452;
	b=HoTtb/cMSCqbzP09BbYSFceAPQGrZTacXH7DuHDkXkdQ5AFNnVhbbnyiLjB80+B+LjS9
	 hc7Yxzl/rhy4mBs7TfsIosS7WcivnTH5cvW0spCLgqPUHom0i3fY3m6Y2NgeW4s2Iy50O
	 QRVLz6x4NRQCjV+r2TwhZu89ErPjUg2Se0pQt3q0vR07yTPorsePbJzjBcDZk78oSjgh7
	 NOywPS0XiQrAgiGoGARm87utamyCBYS62Tsb9u922U8wRGtjI9+59FkHqdUL/cgnxx/Zp
	 fqeGp6K9ja0USnh913DNvH6HIPXJJ/EStwR3VBxkUu/rci8+oP5WznEm4UKmWMVtbmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7uiBzH+2DBFrsbgpQR4moE2h+hwNOYrFu2AU3H3UzsE=;
	b=H38GFU0PzXi9g8WhYHoktOqYuV0G5yjGL3lq689++pgR+OlT9ogpOT97xjzky87hnwcO
	 1+SB82lK7pKdaULs0scxQIjQLjlAZg4Zo85xN2kA6kTsrZloO1CgsKL2fPoOcoXOAx/TR
	 qIHndB3NBSxxCliKGws33ip4GBZeel0y77aZ91EEtbluR9sMcURSt4K4bGkSgjVgj12zQ
	 5XLgWyM1rKawdT5BbGp6j4Vg6fPeZ1cWI6+98eWVBJ+yHVKkzJHHSZmOXjEhTIFpuQtIE
	 Dmg7q/cwiq0YtmAkNzlY21rMx0dUpIjUmnYvKiF4bWy9digeUBSFAsrRTsDXnQkAKVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiJKvDbj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309452;
	bh=7uiBzH+2DBFrsbgpQR4moE2h+hwNOYrFu2AU3H3UzsE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=UlTFb3LQrb++b48K2x9l5/H42yMNcsO1g1i61jcr6lmbmf5AiBb6fgKHGYJkw/DMg
	 SeBJNRRamp9jN/C3cLrvvnfW75bOlbO3mbxxDaTyxiSCKSfLjhIqu9KcX7uskKfZiT
	 B/sx3Yw9gilwOx1uhtHfeLbIITPa4uj3E9u1Mdf86QQdGoA+pQ564H27xYhv60d2nj
	 Jd1/q2PnnFl+9F6vwVRH9Rb0QJwCF65IQtVDlvZgP49A+vD+hK/M3LsukoV7pEPNMm
	 2ztqq3cxG4gDM4xKdN2f/RYwonTQN+jUgoyBdNGm+gWZi+9XyUlK9gNdn6/y6glzM9
	 urkhBi90Ci0BQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F9EE4070C;
	Sat, 26 Dec 2026 18:24:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 358BA22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BBE540713
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id op_U3GD3sNt7 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F0CAA40674
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wiJKvDbj
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F0CAA40674
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:09 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so37617175e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309448; x=1798914248; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NPNHhNJP+UetOhOAq8Nwirstclxau0rlnXkYlbdqJBg=;
 b=wiJKvDbjg2GCIzwOamANAusI7e83dHlKlEENw1e1+5Y+QxuiinsyU9JKXFZBG46PUE
 2Ns0toXX1dHVIbL4MyhrIQ5ClHauzE3kqBHA4vBMnt7dEav1TEpkrAy4n6F7mimtnFYj
 PdTOqumKW5WtR5B93oJT+GjeACbHiNSxU57mI6AARZK2fM0p0f9dE6yUfqUgH56F8bzy
 fg/OvZYnEhFdKz0t8t98JEnYOpRBNGesALXH40h5hLnKD2eTKzepSL1HOQNZa+T61j0u
 eGI6jw9daSzIUCiHJfC5OKpLbNocMeQ6x87v2b4fEAlm0Dg3WHuZAdNJC/urLhHGtyjS
 JzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309448; x=1798914248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NPNHhNJP+UetOhOAq8Nwirstclxau0rlnXkYlbdqJBg=;
 b=QfC0C2xBl28WNbUcbJfnUaVRQJYvDMHx9NcwvUEAnPXMm2ruBkRP7sG9AUQkj0npks
 Ugu5WoMn/y3ahKLrSHUs/W90x+FiBIn0+UNtXqnB46MZYRVMEmB4YyeX7qY+7xrYGqv1
 uzt7Qxiy63oR68RcwpkXwby56n/uKJdMjxNnhCf9G6ho4SdbSkm71GH1eA1is/J8ywQJ
 93kA8vauliHMCGEuhEfHuiiCdVzveqlU+khOs3SadUIcvjjbVMkV8LakcUVsmC7KBLnu
 NEwzaLInefC3FNm/QZWv4RhCIz2wUXIxb+sNMWNY1lgFg6qk+IVBWKOF8rET/GPgUAbp
 Wqkw==
X-Gm-Message-State: AB4q+uG9C2TWAkwsH67HfZSOYYSnWDCxFokxSsAZ9DsfnZlsc2teK1fe
 0+xCT94BxVQNuHcvXOdGClzP3YqF75JvVC32Whzoi7eaS53ygAMkPWdM/avAaIs8
X-Gm-Gg: AZFdTZdCeiz4Fawa+vQlc9JjWSRy3CnpRvMbia8Br9peZFLokTrMe8BI+dWZ7A3AJ7B
 kletWYKgIpJWQezWjqzvSckIjtv+g7kM4VtBMkAUVEtmcQUgqKTJ8qP0gr/rov7+cZ3Jymr9rRm
 Xv/1a+q3ywI987f61pwOkQUDXmlShM8WbvkDykGhHA5uzuaHzNxOMJUIOR7RNq47E27/0QWr2wA
 qaqDyDglBDN6MCygFXthFDTqFHvX3bCU/dC8C6lG9pIon9JVEYTJXGVs8kOpFBRzff9t99bwUYy
 IbZhWBlYRwhOWJp29u8+M4D52W3bJNcfRWTF+5zpMmJQM8B+g1CgwFacABc92OZnyI0RyNTcG1x
 Xka+Qq5sCvckoxRifw4gE/by9wt2pQ445T5VGfDb4xMOSIF82BRiT3NM6cYybpvbtJLFp1Dl5D9
 DNfyQbtmifq6c1gpbGte0yGoa2Iz2Cl0H6n1YooU7aodheLAT6WfzAY6IWEnnywpR7+OKBYIzm0
 CUJ4rfa1YlQzaS/UnnBFmnURVMQqnCex9frjGZdSFAnvVK2rbYHUE/bPMsY7bFil/mn8kCqZGNY
 u4a8186JfkCinAVye/7aiiZMEtjclwhtMjMP/iE9yGpRf0vZQO+U5HfpAPR2KMpmC4EgUj9G
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id
 5b1f17b1804b1-4bdcf8b637bmr229518495e9.25.1798309447313; 
 Sat, 26 Dec 2026 10:24:07 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:25 +0100
Message-ID: <20261226182332.679010-12-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 12/19] configs/orangepi_zero: use common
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

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-13-angelo.compagnucci@gmail.com/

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
