Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7C9606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BUatOyFE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W7mdENno
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB9616067B;
	Sun,  6 Dec 2026 15:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CMNvoMu712Fm; Sun,  6 Dec 2026 15:15:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 79BB060699
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570110;
	b=syL5XCJcxixvsL11jKQ4pomL8BmiDZoRnqtlt2Px556pG2GGT4YN5ta1DpRcwSg1+Y49
	 oD63jYIlj+oJdMZggXCD4UyV1v5703rnbyTnST2LUFgoa9muvp/8FesZzzWAKUZXeuafU
	 lu5MaX2mLsTd5H3TkW9V4eS6BRtVSA2/eddb3P9Ae7rBmjswSizCfMwv4peHx9SPPjvkC
	 pAqC7LeLfi+avyYJhnDBO/a5ecmEOlJPWgx3E0alZf5Yxtv2D1rJaM0qwd67oYuJEc1An
	 NVBZsf9KoxeTwTR8mGsURkfroeak+0+gLO4Dj1my1zOBnxA6EXcO+mK0lUJJQYbUC/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mSYrVMZTBVO3evKvfZSnYY2ooUaBqpZvZCXrqQXpx00=;
	b=bAnCVwODHhJIRCGoSC/tl39mMqUjS/wRBj0Me78hOh/+V4r0TSAgetIUh/Uu5kk4DdqJ
	 kgZbq3QKMb5UnJppK1egGxfbKKvLmysiZ6FxBkhZd4+FembzLL6oNW7GBbS8GDBRMThtf
	 Rq23YmBehITQa2gJC1ezrFnmo8TVF7KJRGGyKMVQAPl0Bua8x0j3hmKD1gB+iQ90F63kf
	 dPmzrtjmkkn63/n2PcgzGJzPmWKJ7dgIxjVpAWi4vTBgN2gzcAO6GIJ26tGsUH3tXzpO6
	 GmbIQPm8ZSYhdlhOGrEmzYqacC97PBYsopj9RS0phpyqC1SpXUgQJosQffyTTrclEhA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W7mdENno;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570110;
	bh=mSYrVMZTBVO3evKvfZSnYY2ooUaBqpZvZCXrqQXpx00=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=BUatOyFEjO0lPaW+HdmMWEzHrWBqoSaZF3w3mDNrAeTegm13abqIaAqjY6h6ykX1E
	 aynkeaI4uCWYF/FQzkgVB0XXwAbJzC/Qb4WksIhfDKhuSl0+RQqeVDJI8DOBj7lixE
	 EdbIQWA3dRG8WemQHxUkqRYTQUvMkYY727UgWI7ZvBG3pL2/XspViuTcqk/lkSI4Qk
	 4+ye2Oi2QZR+pzSVPmqs2fdTC5Nv0ero4s1GmUFUaVIHbKNV0y6b+W8L903ILdbtBc
	 oW8lROfeRSd2fKy57BJIiYlpAwTo60PQQ9BNFti50VPci6EWL7OMRUhyJQjK1ToidP
	 t9Q6mrr5xPK1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79BB060699;
	Sun,  6 Dec 2026 15:15:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E5BD2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8FA676064A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0LxvoPOya3EF for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9EC866061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=W7mdENno
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9EC866061C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:07 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxAx2suhW41baDxAx6cVr; Sun, 06 Dec 2026 16:15:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570105; bh=8lBAzc4etbECxLHzd+jZm7tM/RAYMd0cMIWyyXhLW9g=;
 h=From:To:Subject:Date:MIME-Version;
 b=W7mdENnoiUvqqc9hkBh3vyFmaF4FBGA6gucypOHMUs4EP4066QGDCz47rI7xaX7IU
 0WBqNdYV4fgG13fVJgr0Y2TfTOaV4UYH8c64RGz2HyixYVEkIXlThOxSIo8N6aF/7o
 EvO4gIcvHZVH4GdH0fO+inOCn29xZviBJHmX+rOaoS/i3I14MlYOYh1Ma1RLWQ9Ali
 Rg6qm6dBnazqN4OQs6u803djUKgTLfyeGL+VEatAyod+DxfDXH9Xk1uig1dhWJtzXr
 i7aMm5zplNSS5YMS/xcYxw2Vg+dznj5DEx3u+kftMBQ+HLb6SehD9hKNK8ukWJoKa3
 os0445K7FJcag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:01 +0100
Message-ID: <20261206151504.3109499-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151504.3109499-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151504.3109499-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH9TSxczXYcmIl2X+T4jdsJydEFaafqJNZetc3NLbIEdci9z+tBJev16CT7Ke76HhdUPNTMlnSU6v4zU/cjqXQsOoK8sl548tiCaRpQuJxG49fgLqvEI
 A8cbXo1LYVW1kODDNREQ6dy9NtGAYYq0vy+2vv3/+8my//Aj+Kn3bZ10YPrGkCVv7/5NqXLjSm5JB8f/LPFqFfIjeQFhdvQsS9Vii/+DzFIQtbqvVQamY/Ph
 VHb7MZ/kLaXfFOnsbwyLgF65plEsgp5/jfcyjtqbf3hrj1jw0JYohwqyJ6O5FgrgMkZGncIRx6fyVY77sR8SWNcOK5FP/we72iT0hprA+B+m2xHulBj4y7qj
 NG5DQWuF8mEHGcB+6kP/+zL0gLHZq6WHs0Z+a+zi6Q8CguYQZ/PQXNUCZK5jpc/giLv4sX1TrFt8mYfaCJtMFu6hkUv3pUid8QXmQxsktJtoopq4Xt9FRjuF
 22VqnajtPEpikEvJfHqHaycKfO6l7+MC/CWm0WXrJf1Es7sk+Q7Il+0HzPctag7FEZH5DlXZApRDHkOGHV/6RQbr/ZQlYl2GoJKmryC8Axn2TXYyksK3pSns
 o77uXEActZJ0m+XHBL4k/Muuss9JUj57w7YG697n9nGT0PcYmF2rpv/KWJDVjx2PfFXlWNinnEunwPeIad3dakYg5WWvdeYZ74qf6A+btfaQn/7sOVUn7CvN
 YEVltXJEbmiWyndQxicgDdFvUO+O/V2uHB+YI/qP9V/7ao3flBzlbwOgk+dhsVWCyalVR34p0SZBVl0MFcyt3v9v5+nNzXPS+Hs96rYhPIsTWJqT9nbzcwJH
 DRQ/5cQwVhQTNBWLsn+XpoiGZACdPERuzSqy0l6LWiK/ibum5u4EfZXKVf3cMW1c8Re5N2x6uH2JE1kTToyD4yWwjiQ23IlFK00p2vaDyckWGXCIQi/pifJg
 Zn+aykriiiEQJy7vaoXXDj/Cl1mC5dk3qB5EehxlDMcEpzNDQOCpc43cGd6jCJ2SH50TDGI0clGNdVrOSmxKDFchFyIdMI3gC6IgCiZbg7nQuo5pIjuZa6PA
 aSG4NfRL4gni4G1uvNY2sNFU24tb00Ofz05rreW8scLqp95Ig5rk0aDTk1Am0+dyEpS3CENBw7IoYnFdsrUb6IffgtLQE+HZYbBiDrp7bugievSm03BOkE+/
Subject: [Buildroot] [PATCH 18/45] board/freescale/common/imx: fix
 genimage.cfg.template_spl coding style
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check-package doesn't check this file, since it contains placeholders, but
the same rules apply:

 - indent with tabs
 - add the missing empty line after the node
 - use 1K instead of 1024
 - use the IEC units KiB and MiB in comments

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../common/imx/genimage.cfg.template_spl      | 63 ++++++++++---------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template_spl b/board/freescale/common/imx/genimage.cfg.template_spl
index 3b0667c383..a95b30cbdb 100644
--- a/board/freescale/common/imx/genimage.cfg.template_spl
+++ b/board/freescale/common/imx/genimage.cfg.template_spl
@@ -1,47 +1,48 @@
 # Minimal SD card image for the Freescale boards Template for SPL Boot
 #
 # We mimic the .sdcard Freescale's image format:
-# * the SD card must have 1 kB free space at the beginning,
+# * the SD card must have 1 KiB free space at the beginning,
 # * U-Boot is dumped as is,
-# * a FAT partition at offset 8MB is containing zImage/uImage and DTB files
+# * a FAT partition at offset 8MiB is containing zImage/uImage and DTB files
 # * a single root filesystem partition is required (ext2, ext3 or ext4)
 #
 
 image boot.vfat {
-  vfat {
-    label = "boot"
-    files = {
-      %FILES%
-    }
-  }
-  size = 16M
+	vfat {
+		label = "boot"
+		files = {
+			%FILES%
+		}
+	}
+
+	size = 16M
 }
 
 image sdcard.img {
-  hdimage {
-  }
+	hdimage {
+	}
 
-  partition spl {
-    in-partition-table = "no"
-    image = "SPL"
-    offset = 1024
-  }
+	partition spl {
+		in-partition-table = "no"
+		image = "SPL"
+		offset = 1K
+	}
 
-  partition u-boot {
-    in-partition-table = "no"
-    image = "%UBOOTBIN%"
-    offset = 69K
-  }
+	partition u-boot {
+		in-partition-table = "no"
+		image = "%UBOOTBIN%"
+		offset = 69K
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
