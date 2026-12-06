Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB73606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sKzFCMOc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G1uQqDdD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56A828102A;
	Sun,  6 Dec 2026 15:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ozWlapO4wMa; Sun,  6 Dec 2026 15:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A3C780FA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569975;
	b=RaFpDvFlFCYvzSeFhu0zEzRdFNGR03gBHf+BAnb+XXUjUgNcSeM9zEHKBxWuhBu+EUB2
	 cKteo//3ig/gqQfriUyIl6j+Kn1/mFHVFwvkEY3dTRy1uNQ6SrERh3BNc71TTuHu15b+P
	 +aJfwXveyhsz/qvEvXE0ICHuvs6B21CYI7RQg8gHGMkSHj4kTOzm2IZD18kdK9kDFL3c1
	 ncbFug/jj1x+abxNIaxMSJB6lb/irqQqrxCIog2/Splcrd0DLL6oEU5Z0jDLAeZ2n4CxC
	 Hdbix1gOc5EN1J8j4Z6A4uFt2yX6uE9FsPBIO+f2aCMYlbCf2N+3TdMRqCRa9G2SJwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zRvPTmaFHvaUWR1l8mXCXXVfvjBQkPIcCa1ivgkQyKM=;
	b=byROhqxWLvkuWYbhyZ095QXTrHGVI8uhmL1V5EkJzdGe9yYbsXOQiT/PaTo9R/y4FhHg
	 bOOJX0eg+AR8WfHn20z5wANIfHuL77kXoskeLFAxGP5VevfELzAaseZv0IXT52sfgqyw8
	 OFygTtRCXhND5SCZ/ZaE1u8VdjWHkeXCl8LhOF4lD1hzaz6ydE8brGRthFOj8nXgnNCPs
	 ai5SadDTe+iO8IW6rrTHKP5/Y1l3GaQ+5qZH4bXf59CvXDbcsw9oveSX1NT+fbJunRQ+c
	 OPsMFBXuvTocZdNuUJZw3IjitTHM9Trr2feKnr63a1Lptej1b4YfnwcCWLHT0JntU1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G1uQqDdD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569975;
	bh=zRvPTmaFHvaUWR1l8mXCXXVfvjBQkPIcCa1ivgkQyKM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=sKzFCMOcw5HLOKdDQ6svn00NZhTosnXfu5y0DjPUrcWtE++pthyhr9a9WUkOWiDdc
	 ntJOblrmC8KCo/96OWZmvopUtYeqaUSQZ2jPA0DIX0iv0tZhmMIhaiPp/0lRjYgXyT
	 PQtIspeMCxQ8Ookknjy7pIbSw7N6SzKGcJr+TwwJij+ISO8VhlbSD60cZZVctkLFq3
	 qgu3b9I2/5yVxZBZAlFTAh3z0IxVwQo0e5Kpp7qSiQYFXVYPop5csbVsaqdUf7Ijc4
	 3J3S1wTjugKHvTbj1to3OEIgKY7310oRKSw5QZfibU2v3wXX61yfOONvf4RLKemMBF
	 LdFmDk9tJMzXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A3C780FA9;
	Sun,  6 Dec 2026 15:12:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AF0336A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7D0CA80FBA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfoNxMGJIkkZ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A9F680FA9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=G1uQqDdD
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A9F680FA9
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuyx6bwN; Sun, 06 Dec 2026 16:12:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569968; bh=N8i9ypFGCeGUghn3zphOsHcsyiv//SIBWhkGyFeEOFM=;
 h=From:To:Subject:Date:MIME-Version;
 b=G1uQqDdDOkWk4mjqsPq6NXSvCYM/TIjrOkau3Na5gHj0Z3VzRAsCjd90KVaY17RIN
 ZOkTkFBg8HQZdl6wkxTYtHltxZduOM3d4oGOfry5zncBzYEROZqdgYMrsi3eD3OlpM
 Fi/4aEN69nmcgj9a6fuym7JJQS9hhvyb7Vs9GKb7pjl1wYp/U/fD3v5TKltAGbrVkN
 5q32XgUb70YM0LfD4W3GOW06Bin1y0EEq0KxgYSww7W2xdnvorUTnsl+KjNIm/29ja
 ezxI4uRWa/gNadNY/FaK2k84nRd6M7fFO2WM7lVGVEB0PXeX6nq3czm9mUEPaI4OfZ
 u6dKKMDgoCQEA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:35 +0100
Message-ID: <20261206151245.2954955-5-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 15/45] board/freescale/common/imx: use IEC units
 in genimage.cfg.template_imx9 comments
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

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/freescale/common/imx/genimage.cfg.template_imx9 | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template_imx9 b/board/freescale/common/imx/genimage.cfg.template_imx9
index 227cc14431..f8c19eb0a8 100644
--- a/board/freescale/common/imx/genimage.cfg.template_imx9
+++ b/board/freescale/common/imx/genimage.cfg.template_imx9
@@ -1,9 +1,9 @@
 # Minimal SD card image for the NXP i.MX9 boards
 #
 # We mimic the .sdcard NXP's image format:
-# * the SD card must have 32 kB free space at the beginning,
+# * the SD card must have 32 KiB free space at the beginning,
 # * U-Boot is integrated into flash.bin and is dumped as is,
-# * a FAT partition at offset 8MB is containing Image and DTB files
+# * a FAT partition at offset 8MiB is containing Image and DTB files
 # * a single root filesystem partition is required (ext2, ext3 or ext4)
 #
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
