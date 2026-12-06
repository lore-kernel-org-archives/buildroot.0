Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA10F606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MV9ikXNG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fUbu89tK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4CD0606BF;
	Sun,  6 Dec 2026 15:12:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gXgEuRyClWiy; Sun,  6 Dec 2026 15:12:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CE4FB6067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569976;
	b=VQ/XWLygy9JNjBcpVJm4se4hS2f+FiTy1EcRzDuLDsM3PBdYf/C7IdUeq6cqS0kt+IY+
	 tJuJxLEqbaQz12D2hHbGqw6IqD1RgAcWJm8V7owoW5srXH76SGbccE7DOzqmO4Cz5L+0q
	 aKF2j6yX1Cm/YKaqIEya8PJbD5ZJ69d7yyfJp54otVvCQdvbRSajKQVSy4iB5Fkh1uaiq
	 yYFodJDKMQbbMgRmyqgeHw6lKJHXE198aIjFT36WD/u0Z/hI0Gr2d00AJSG9Wwg+sZdld
	 DRhHwIt6BX9pLVMTceJpD2TM8OTDL/7vsEaw//Fc9Ja6F2x4vSkwKgwP+zbJmMD7XNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Z9PfuRV6H+c6XWbSdWWKpmB5EpeRH6vyF6x4yxejC7E=;
	b=IhIUGFvFIWEbwBynW77C713cl1ZIDteDC+v7HOf0RYliqXhMeXcZzY8WxQtcR/SLWFFY
	 tdZNxWL/U9JHN7u70PumpxzneDN7Mjou8f2Bl7UgET4RsJP5H4x+cVgz2aHXLRTfwJPk0
	 8eB+UkfStC2JfJKWiG3MykzauMDNpsJbirbErls+d6/lLe9a9bGIcexsHiUFJxYVNVyax
	 FGmO68fI7e4VY6Cw/fZGS9rattAhpZCQGu/72djgIML4KP3oAZNlLmnFf3PS1xAn6yqWB
	 4bhe68mLruYZkVG+he2ZCDtZ5ZsAreUZJoDqBxVdNi/rc7nmpGKT/GpKhlvn1LRkwDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fUbu89tK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569976;
	bh=Z9PfuRV6H+c6XWbSdWWKpmB5EpeRH6vyF6x4yxejC7E=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=MV9ikXNG2MnoTr9jx0NXhpNyEknxMkZXt/h3XlUgTMB3ZRpdNHNp+q1yVxlit9LW/
	 V/xcio2DwkOqTD/B2VHmJ3ZN8xMIiCVVolAYVl9DcPRJeleh5g8CrJ/rT22tysOuL1
	 SDWigK8grW/TPguq41NtJv53E54V9IarzKnRt41e8bhtTne7VWBsSnfwVONGukV5B/
	 anFqHAOAMdoOzDCvZZ9zf/4ngYKipdCbnUTrfwWSe1G/ttTsw/PAVXWxqUv45PetkD
	 sJ4WbS72K2BHjFZYL7wlDFXcjx5065mP4nXz2fTi+EHkxLbjzdWomNH+9YEO6ol9Y7
	 n6pNS9wzzwfsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE4FB6067E;
	Sun,  6 Dec 2026 15:12:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C197960
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 72E5E6061C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JJPNY0pfhWqU for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 259D860613
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=fUbu89tK
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 259D860613
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuxx6bvp; Sun, 06 Dec 2026 16:12:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569968; bh=XqUqvU/2chMduM81jXbW51XbsVN69z+xfra5fCGZgj4=;
 h=From:To:Subject:Date:MIME-Version;
 b=fUbu89tKpmTalxjwdggM+8B3ojoKYxGdEOkT2vOkRFualkr9fBV2yQwlj0Umlsp+b
 Q+QeNs/IAZtzc5y3umGDGT7ZTUhE2jrHfLWAXYow/2R1D9NJlgtuH/AQc8zd/ZlqO2
 /bhJQ1BJooyR/P65xT3Rb8A6IiOH61ApNJ96X+96t7qAutQNX8xX0rXUUCrYSdCbLH
 90GRIE9nsGuCInVUcmDnJZVNdyy9N6paXvuGTtTdUAP2NYHXLv2qwywNt0aG/zwICd
 SACl/SXencXf72TAk/KU+Zl24gCyjHFgfIpI4SZL4Y9WKfCvU264nXHBAto/UG3vrj
 gsL9GYVUeuLIg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:34 +0100
Message-ID: <20261206151245.2954955-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNVimwbf/HzWqawB8kVucD21ApXpFfuXbivvZbKTnWJViUSArhodARKl8TYQKejbuabai4zZQHesBw8i5vFpJ1h/kFfYIqzjOdFM3wLnW3YdGKUArl4q
 BzqHP/wC2MejJ1uqzqFmpR9FB+KXTmAnRde7NVciTM9BcO0FBviQ/OulxZ+Zob42G6LGCAX/RrSsJ1wHtNbsGE1xJIT/vdBm4xGGe79lQ2jEwLtxmYj/1oPy
 U4odbz/yASU3tL8ptw9n3qpL/h7R2y3eMaPY2lDN9CfsOgpvTGLwRgh1D+HAK1+d8Ngb/5Ya+EmpH/mKS3izU+SCWE9h6KdJAVMywIjPsWnSeLmMCXAtglF6
 Fy/+ldFVxQ7elowBCABTcxxiXM9vAH2jP/rN8jFqpupEInpHSiYGcMyF3egskMZQ4+xHdq7Ucsay31m+eWOEuaGOjyqQWZZlMYYE4VAdr8/M3KSotUPtekfM
 1wz9d9ORReVsFnn4/DGJPZhGlyI0Z/8/xC4tvvEeINDwSeSwL5ffzFVAK3x4ogl8c9EOoi5wI9WhUZMnLUh3bmIZixhd0Pbl2n6p6/ahyJcdnTwR+cuRYeDY
 aKZDrEgY84lMFjFdrPr8xGkdpNUjnBQiTbrgmrkTxurfe4xMmubW45RE/4k1LR3yHN+X7Hw3UU+CdcINMZFdkYu/dbwpAsA1gCz0Z8aZTrrX/AUt2s0FZrC6
 RJIA8mPSPaUOB6AdHwYhuvftjAcrbPr7thK2UJAXSw2roLeiTO/z5nOMs181U4oRisbkRii/+4MnTiK2PV6sJA6/2Pfdlj6ypjs3UMZfa2zLfY2vTiqR26eQ
 m+n85jJEBJUPrqCXRa/xivAW3zyEhfQWehC9zGtNEtoLn8rnSVDa6Y3i1yUpWZooDceQJqq/tJm00j1Y5ZMfpFyQSB/C785KDpIPMyj52RZHgXInTqUOIJQX
 wAWUiYVzzfEzFnUtpzqEBWrPG6BpG+CkLKLxM6lY77c3cIdWwTEOkKMiVqggzKPUuMmcs+jgLLCxq74Wk3iyjzNSBx/4tevgtmdO59s/p0vKvmiXfV2dyC1+
 BiRrmK7OvanqVQj9rum/SdQk0Fc6zzbut6fyAe0Uaqsdx/ZuoFly73AvjmoTtPrAEoJ9d+wnxlDv8HypQlceInD1uMedGouhYZTSK70IlGsbnAW+M6pbFNO2
Subject: [Buildroot] [PATCH 14/45] board/freescale/common/imx: fix
 genimage.cfg.template_imx8 coding style
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check-package doesn't check this file, since it contains placeholders, but
the same rules apply:

 - indent with tabs
 - add the missing empty line after the node
 - use the IEC units KiB and MiB in comments

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../common/imx/genimage.cfg.template_imx8     | 53 ++++++++++---------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template_imx8 b/board/freescale/common/imx/genimage.cfg.template_imx8
index 5689205083..d6e51a2ebc 100644
--- a/board/freescale/common/imx/genimage.cfg.template_imx8
+++ b/board/freescale/common/imx/genimage.cfg.template_imx8
@@ -1,41 +1,42 @@
 # Minimal SD card image for the Freescale iMX8 boards
 #
 # We mimic the .sdcard Freescale's image format:
-# * the SD card must have 33 kB free space at the beginning,
+# * the SD card must have 33 KiB free space at the beginning,
 # * U-Boot is integrated into imx8-boot-sd.bin and is dumped as is,
-# * a FAT partition at offset 8MB is containing Image and DTB files
+# * a FAT partition at offset 8MiB is containing Image and DTB files
 # * a single root filesystem partition is required (ext2, ext3 or ext4)
 #
 
 image boot.vfat {
-  vfat {
-    label = "boot"
-    files = {
-      %FILES%
-    }
-  }
-  size = 64M
+	vfat {
+		label = "boot"
+		files = {
+			%FILES%
+		}
+	}
+
+	size = 64M
 }
 
 image sdcard.img {
-  hdimage {
-  }
+	hdimage {
+	}
 
-  partition imx-boot {
-    in-partition-table = "no"
-    image = "imx8-boot-sd.bin"
-    offset = %IMXOFFSET%
-  }
+	partition imx-boot {
+		in-partition-table = "no"
+		image = "imx8-boot-sd.bin"
+		offset = %IMXOFFSET%
+	}
 
-  partition boot {
-    partition-type = 0xC
-    bootable = "true"
-    image = "boot.vfat"
-    offset = 8M
-  }
+	partition boot {
+		partition-type = 0xC
+		bootable = "true"
+		image = "boot.vfat"
+		offset = 8M
+	}
 
-  partition rootfs {
-    partition-type = 0x83
-    image = "rootfs.ext2"
-  }
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext2"
+	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
