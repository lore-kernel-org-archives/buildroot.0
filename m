Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28157606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gOFIPWWt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+U+O7Ae
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0631F80D13;
	Sat, 26 Dec 2026 10:15:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ELUNrXLE46Bw; Sat, 26 Dec 2026 10:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CC18980D50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280157;
	b=E2NACIbP2uZDAoCPaMp+bxg+IK28mpUh7U7RDYwjM50/pO5p/wJc90YONHye3kbMskuv
	 U+VKYnYRlNcvr953neubcHPBh4a8ENeeVZ76OylaKu7n5F6ObSPh7ybMOYOOjGaDjMPMQ
	 3/T3om1CEYE6LPjMII9fI5L2oifyEGBvrRl6dY32O7D0qYxVoPmG9S2vvfNHfZxfrjwDS
	 dhtp7uGQ1HcruJ/VJVBSJXE6+TBSNq0pKbOPoHN9qMw3LUKSzvSQw/c9hIoh6eAWNaphg
	 ntuL7XWKqF0U8op7n3M8T8kr3OuIZelag2K2guzaYrMtMmUTZ6T2TWbdoMekd9pLiaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Jd0yqFZtN3DZZHdvtRg6lYJ/nvXG2aqQa+DiqMeo31A=;
	b=pMsEvZS5k+wu27pOe+kXndFU7chjMvxkrzim4IHNMsPEqM2Pm1aOMMAwYH0YP3OxGUAd
	 qmcw8lL5EmM2NJDfC+tTbLc6NUBcBK2gGoRYGVrqA7lVpFHjFw52EaODOYtLjC6qCHEXE
	 M1MZRrzs/tv9TCh9iQH7gZ6jHGd5ZqMPKDEFRHD2F+eQ/MSVzoDJxAVJP9g3u94ekoY1b
	 umKKM4tC8roS+USYg5MN5bgO8uVOBXF+EkqHrAlWvJWMtRfVNOKhFZnXLO2l1C1nCQunq
	 GkWM/2dfd1FVspzItCFgI1lr/2ImOOCedVoZBk/JM2KWfn6BRSK6OhwaABIgu1/1JOQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280157;
	bh=Jd0yqFZtN3DZZHdvtRg6lYJ/nvXG2aqQa+DiqMeo31A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gOFIPWWtt+XWCOk9TfC3lNwIefUdkQseFIqACMIFGFWtGTtf4J9E3Wu9yWn2e+Rq3
	 +xnEZXXOGTkqgUd8t2KxevIEFLbWtCaiCbDidJvSKF69r+IxL2tTjWRY5oGAV0HWkg
	 dQN7vnL1Ql7ZRWuSxVKsHfkMW7dHVcxTc3u8o5m7/jUpT4ztdLSYP1DzzARXfx1vQz
	 i762KYk617Xj4qJAhP1kPWuBEAo0wvWA7YAoYIFzn39C+qpnBDbSel/soiT7plGX5p
	 7s4394emib8IOYk4FgqHBAgc46RcpI6xxLF8sOt6+n5n3ZoU+irEe2G5ZaCmSd7ZN0
	 va1yAi7IOLXHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC18980D50;
	Sat, 26 Dec 2026 10:15:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AA9B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B77560632
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xXXqsV5J3pqh for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:15:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D309F60616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=i+U+O7Ae
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D309F60616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:53 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so28830445e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798280151; x=1798884951; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=463QB3xh1/dS93T4OAtIvIPe4F1xDj9tKbHai2fzoak=;
 b=i+U+O7Ae8Vrin4LG+3AhZWtMTiFPeetEqtjChJ4gquG7ZPcbsmjp5ouigKO/ArcF3R
 vaLVEwysmGqCEoizQUj1bKbZjsvplW/vHcuJQ7I+TrUH+sUhH7C3jpXOyooN3DmDnoi3
 Km5scqnOKB1HRvqstID10aZJKDVlniL0vSLpLEN2ClJuj9NKV1pWd7jtdLVMv1maKooV
 LA9Yn572dnhZBVOr/QZwhKHFCF95cVOwiVikICP7AYAVKO4U7yQhJvLSYptFAsoyx/6G
 3nsZAJIsLuaoF8eLBJjeOAKLQrRz3KwUhsE5zXWtg4LB5ixTxyP2tcALsyfo8LwdZAVB
 /nGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798280151; x=1798884951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=463QB3xh1/dS93T4OAtIvIPe4F1xDj9tKbHai2fzoak=;
 b=mMZqlpIU5C4vozCVZRMkD71dPrZ1ksJXNb3Lvv2EyR21TQVajHCbbTFqpcqH9vpbXl
 W9xVjVDISJkpCtQDEPYhFcS81NSolGccTDxdS8eeSScaRTmA7hoPhHU3opKhcdUZaKjo
 YD2gZywH6w7juGriMiEYLsOV2JGBrACG4RbNqacwIoXFrhlzO+yONxP/SSdJ+pqu59Ej
 RQjzshFm22Cydz5/vmKQEu699mKhRtspA2V3w3il98IeO2SflCIpHXKTFuNCGyzi9ENf
 YjqHg3OS3iv/tObqtBBCD9c9lUelTc9dxlAQ1hixoxBd3gflpeGBeyZ0d9GG/OkxYQ57
 CgNg==
X-Gm-Message-State: AB4q+uH5VKrTdbdQwVKv1er9fpbthEkgaL7O5wGfsnY5SFwxKdQ7iqTm
 MVrcb2TC66/0GaTsMJ3HfPeDB77Pva7zY9L6dddRafZxyL5zuNiGGw6mOzM515+F
X-Gm-Gg: AZFdTZe5LEL3UTVHPjpCBBTmUFSziCZzZp6wTkuuLAHCtyPCG3Y7FmpyRCRZMoe3+31
 pb/VDl3z13ufQhGzExR+RZKlVr0ywtgcPjIdNzhFDbTOOnDbv3qm07zdwIC+LTITaD1IIzMxzZ+
 XzZPL5ZrufXbnorYZlEjSUDwwwJ1NjIPTcUcyIXzRVpR+4OqgbgywM4rRjg1dxHpx+fN/CKBejX
 9+KWQFhmMo9Sm14LA/TLq2PU/DOCMUw94UR8FXv+9/tE/7vi+PfhVovjGtDmdeg/QNn5MCMu6GX
 bOJPvhOf2V2ZqM3JOzBXEjwtixC28IPPMrr1BkrPgZfYymTQggRdZghmrrQKlvnHLtMstfc49Ep
 a0nIU4dhfjSPVKGWlEpUl6QOgdIUpoHNMhUZMwT/hMYSFiO7/dpBHsVWxz7wTWMqDfzU6sqo+jB
 pKEaxFk823FdBFR0CncsWMzvQV2SIBhO80GiXOXKR8J3SUhOSic+XhDdYEb3ots7xOSOowXoCLQ
 C6ji8/mjvH3jIPeDuQ/Vpz9HCkbRi2uqLSL7TwGkpIWXwhl3JLJPa+XHmXpXRz1B0/+PyPg/GD5
 SRerChsqnh/GiWkISGwQ6S+UYIZXp5yoHLsciJ0+wD3zjNkJd70t7b23bNE4yeymyNfFkZmG
X-Received: by 2002:a05:600c:a46:b0:4bd:8d60:42e7 with SMTP id
 5b1f17b1804b1-4bdcf895fa8mr224538025e9.10.1798280151137; 
 Sat, 26 Dec 2026 02:15:51 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm417583555e9.2.2026.12.26.02.15.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:15:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Edgar Bonet <bonet@grenoble.cnrs.fr>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 11:15:45 +0100
Message-ID: <20261226101546.1825605-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
References: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 4/4] configs/acmesystems_arietta_g25_{128mb,
 256mb}_defconfig: re-add defconfigs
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arietta G25 defconfigs were removed by commit c8bf258e5b
("configs/acmesystems_arietta_g25_{128mb, 256mb}_defconfig: remove
defconfig") because they still used the unmaintained Linux 4.19.

Re-add them with current components and the same boot flow as before:
AT91Bootstrap loads the kernel (zImage) and its device tree from the
FAT partition of the microSD card and starts Linux with the root
filesystem on the second partition, without U-Boot:
- Linux 6.18.63 (LTS), at91_dt defconfig and the in-tree
  microchip/at91-ariettag25 device tree;
- AT91Bootstrap 3.10.4, the latest 3.x release: AT91Bootstrap 4 no
  longer supports the SAM9X5 devices;
- the Bootlin armv5-eabi glibc stable toolchain;
- hashes for Linux, its license files and AT91Bootstrap
  (BR2_DOWNLOAD_FORCE_CHECK_HASHES).

Also add myself to DEVELOPERS for the Acme Systems boards.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - keep the version pinned in the defconfigs, with the Git repository
    [Thomas Petazzoni]
  - add the hash of AT91Bootstrap
  - readme.txt: show the progress of dd

Changes v2 -> v3:
  - none

Changes v1 -> v2:
  - none

 DEVELOPERS                                    |  2 +
 board/acmesystems/arietta-g25/genimage.cfg    | 36 +++++++++++++
 .../at91bootstrap3/at91bootstrap3.hash        |  2 +
 .../arietta-g25/patches/linux/linux.hash      |  7 +++
 board/acmesystems/arietta-g25/readme.txt      | 54 +++++++++++++++++++
 .../acmesystems_arietta_g25_128mb_defconfig   | 29 ++++++++++
 .../acmesystems_arietta_g25_256mb_defconfig   | 29 ++++++++++
 7 files changed, 159 insertions(+)
 create mode 100644 board/acmesystems/arietta-g25/genimage.cfg
 create mode 100644 board/acmesystems/arietta-g25/patches/at91bootstrap3/at91bootstrap3.hash
 create mode 100644 board/acmesystems/arietta-g25/patches/linux/linux.hash
 create mode 100644 board/acmesystems/arietta-g25/readme.txt
 create mode 100644 configs/acmesystems_arietta_g25_128mb_defconfig
 create mode 100644 configs/acmesystems_arietta_g25_256mb_defconfig

diff --git a/DEVELOPERS b/DEVELOPERS
index 01880d8b29..7e77b1ea21 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -222,9 +222,11 @@ N:	Andrey Yurovsky <yurovsky@gmail.com>
 F:	package/rauc/
 
 N:	Angelo Compagnucci <angelo.compagnucci@gmail.com>
+F:	board/acmesystems/
 F:	board/friendlyarm/nanopi-neo-air/
 F:	board/sipeed/lichee_rv/
 F:	board/sipeed/lichee_rv_dock/
+F:	configs/acmesystems_*
 F:	configs/friendlyarm_nanopi_neo_air_defconfig
 F:	configs/sipeed_lichee_rv*
 F:	docs/website/
diff --git a/board/acmesystems/arietta-g25/genimage.cfg b/board/acmesystems/arietta-g25/genimage.cfg
new file mode 100644
index 0000000000..e49e35dec5
--- /dev/null
+++ b/board/acmesystems/arietta-g25/genimage.cfg
@@ -0,0 +1,36 @@
+# Minimal SD card image for the Acmesystems Arietta G25
+
+image boot.vfat {
+	vfat {
+		file zImage {
+			image = "zImage"
+		}
+
+		file acme-arietta.dtb {
+			image = "at91-ariettag25.dtb"
+		}
+
+		file boot.bin {
+			image = "at91sam9x5_arietta-sdcardboot-linux-zimage-dt-3.10.4.bin"
+		}
+	}
+
+	size = 16M
+}
+
+image sdcard.img {
+	hdimage {
+	}
+
+	partition boot {
+		partition-type = 0xC
+		bootable = "true"
+		image = "boot.vfat"
+	}
+
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext4"
+		size = 512M
+	}
+}
diff --git a/board/acmesystems/arietta-g25/patches/at91bootstrap3/at91bootstrap3.hash b/board/acmesystems/arietta-g25/patches/at91bootstrap3/at91bootstrap3.hash
new file mode 100644
index 0000000000..66cf9fd29c
--- /dev/null
+++ b/board/acmesystems/arietta-g25/patches/at91bootstrap3/at91bootstrap3.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  18d8dedc0f27ec6506044b26260f08cb406c621e90b50acbcf847db8563582a5  at91bootstrap3-v3.10.4-git4.tar.gz
diff --git a/board/acmesystems/arietta-g25/patches/linux/linux.hash b/board/acmesystems/arietta-g25/patches/linux/linux.hash
new file mode 100644
index 0000000000..6acf301c54
--- /dev/null
+++ b/board/acmesystems/arietta-g25/patches/linux/linux.hash
@@ -0,0 +1,7 @@
+# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
+sha256  81764a545072d160748beff4d9de2e7d95aa9f16e8261110288f067a2cc61d71  linux-6.18.63.tar.xz
+
+# Locally calculated
+sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
+sha256  8780e78a1a737e127f25a65f6d95269bffd36158dc261114de7859b490bfc5aa  LICENSES/preferred/GPL-2.0
+sha256  8e378ab93586eb55135d3bc119cce787f7324f48394777d00c34fa3d0be3303f  LICENSES/exceptions/Linux-syscall-note
diff --git a/board/acmesystems/arietta-g25/readme.txt b/board/acmesystems/arietta-g25/readme.txt
new file mode 100644
index 0000000000..1c2b9896e7
--- /dev/null
+++ b/board/acmesystems/arietta-g25/readme.txt
@@ -0,0 +1,54 @@
+Acme Systems Arietta G25
+
+Intro
+=====
+
+This default configuration will allow you to start experimenting with the
+buildroot environment for the Arietta G25. With the current configuration
+it will bring-up the board, and allow access through the serial console.
+
+AT91Bootstrap loads the kernel (zImage) and its device tree
+(acme-arietta.dtb) from the first partition of the microSD card and starts
+Linux with the root filesystem on the second partition; there is no
+U-Boot.
+
+You can find additional information, tutorials and a very comprehensive
+documentation on https://www.acmesystems.it/arietta.
+
+Build instructions
+==================
+
+To build an image for the Arietta G25 choose the configuration
+corresponding to the Arietta variant.
+
+For 128MB RAM variant type:
+
+$ make acmesystems_arietta_g25_128mb_defconfig
+
+else for 256MB RAM variant type:
+
+$ make acmesystems_arietta_g25_256mb_defconfig
+
+To customize the configuration chosen type:
+
+$ make menuconfig
+
+When you are ready to start building Buildroot type:
+
+$ make
+
+How to write the microSD card
+=============================
+
+Once the build process is finished you will have an image called "sdcard.img"
+in the output/images/ directory.
+
+Copy the bootable "sdcard.img" onto an SD card with "dd":
+
+  $ sudo dd if=output/images/sdcard.img of=/dev/sdX status=progress
+
+Insert the microSD card into the Arietta slot and power it.
+
+The image just built is fairly basic and the only output you will get is
+on the serial console (115200 8N1, on the debug UART pins), please consider
+using a DPI cable (https://www.acmesystems.it/DPI).
diff --git a/configs/acmesystems_arietta_g25_128mb_defconfig b/configs/acmesystems_arietta_g25_128mb_defconfig
new file mode 100644
index 0000000000..a09e77660d
--- /dev/null
+++ b/configs/acmesystems_arietta_g25_128mb_defconfig
@@ -0,0 +1,29 @@
+BR2_arm=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV5_EABI_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/acmesystems/arietta-g25/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="arietta"
+BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Arietta G25"
+BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
+BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/acmesystems/arietta-g25/genimage.cfg"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.63"
+BR2_LINUX_KERNEL_DEFCONFIG="at91_dt"
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="microchip/at91-ariettag25"
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+# BR2_TARGET_ROOTFS_TAR is not set
+BR2_TARGET_AT91BOOTSTRAP3=y
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
+BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
+BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="arietta-128m"
+BR2_PACKAGE_HOST_DOSFSTOOLS=y
+BR2_PACKAGE_HOST_GENIMAGE=y
+BR2_PACKAGE_HOST_MTOOLS=y
diff --git a/configs/acmesystems_arietta_g25_256mb_defconfig b/configs/acmesystems_arietta_g25_256mb_defconfig
new file mode 100644
index 0000000000..06328d2272
--- /dev/null
+++ b/configs/acmesystems_arietta_g25_256mb_defconfig
@@ -0,0 +1,29 @@
+BR2_arm=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV5_EABI_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/acmesystems/arietta-g25/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="arietta"
+BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the Arietta G25"
+BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
+BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/acmesystems/arietta-g25/genimage.cfg"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.63"
+BR2_LINUX_KERNEL_DEFCONFIG="at91_dt"
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="microchip/at91-ariettag25"
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+# BR2_TARGET_ROOTFS_TAR is not set
+BR2_TARGET_AT91BOOTSTRAP3=y
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
+BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.4"
+BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
+BR2_TARGET_AT91BOOTSTRAP3_DEFCONFIG="arietta-256m"
+BR2_PACKAGE_HOST_DOSFSTOOLS=y
+BR2_PACKAGE_HOST_GENIMAGE=y
+BR2_PACKAGE_HOST_MTOOLS=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
