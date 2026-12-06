Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50324606A326
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=of6/7vDn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ieOiKCmA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 293748102F;
	Sun,  6 Dec 2026 15:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gz5WRqWKuOiQ; Sun,  6 Dec 2026 15:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34E7A8103B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570113;
	b=LK/Ohl157Jaj4uGYWMFNOSi69WRVZ82pvqIhF3uD7QyqfiCOigVM1VxaPvrFigWdmpJq
	 05YBPOzUopeJdiGl4KKbtqLOs37gPTJZezB/femT3+B2/nATP0OYoweKAHzWd0HPfltwx
	 200nZ0CdVCvykhaSccnjsVcCn3LsN1kJi8QlrRxZsp7LEXYOdDneTXRUF5UFdQ3D28yUz
	 RHxI/wcui+HH3I7kohGyQXxtqfSBNKEtz7usOaPtBPJm6TNjuOE5FZLPABdZXaoYCwMhJ
	 L9C5VcRHgR5Ui6yyHRPimmgSEtXsRVXrkNSXEHJ3etBI51Mynwf2RR/KmjfjPxQpxjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=21/l/KoEjuGQX1xcR0YPH9MR/53GX2Tz0JuDekK2SC8=;
	b=eWwU8QlpN8VruyGIetAb8bxWM0KEukXiKvIm5G8VoTvKm6O97OwBS4/hid1ZHxiMNDG5
	 tNJcfjYGO+gMv8C6Mffgcwsy/Rwcu8y7F+KDwx9OQEhIpeD9WCCdExcHiAZ3tVJk5dEoH
	 fdJQq7Y2Sl/FY+uinAI65p19N57fxzQIOIHSdjwTYfOjPjUcyb0eizNKLn5FhyqEwcUeF
	 PaNwNiSunO3bMKkBl/lWnwLo20WK8NN7iuCSKoD6X5OhWD5Bn7rAXb9KK1WlvNIj+EBiU
	 Gpd0CEPt0sIQ8GAbG318Kn2x6OjWePgTDTAWORtTAZ4AevY8hFzvRjvlsIVPEbqE/ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570113;
	bh=21/l/KoEjuGQX1xcR0YPH9MR/53GX2Tz0JuDekK2SC8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=of6/7vDn+KIMiPiWQ/GdaJHtKWQYS6gDLy+voL5QFr0vUUNL06tsK+evPI3YwW5dj
	 1h9HvlSCBsP8l9PTUhd64TMtlNGuedT/1hw+8BISV0+s75QJsj2dRbzGY8ul5iBcU6
	 +kk+HnHrf3u88FNJJrl8fagTMgu7IH0T/ExBCWcwEbCR/VxIDs8gNon3j/QwiNBP6F
	 hest10porjyJlJX65ywhUJvEtt9jNyLHDUzr3uP+Njpmi3Sn9H+4tixeT4apcQmeg6
	 cZLUf0ED0opucGf1ijKuEWJ8+RdGS4CLotMJPJuHA76XtZTEdu+bVcK8kD9zWV4Zlo
	 xRIaVbc8d5hwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34E7A8103B;
	Sun,  6 Dec 2026 15:15:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CF1076B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3AAF840116
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uaBJcBePV9V4 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D988040024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ieOiKCmA
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D988040024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:07 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxAx2suhW41baDxBx6cWP; Sun, 06 Dec 2026 16:15:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570105; bh=NPrryXTbA7ZczxbZt8juQ50Vn0mpOWYf5vI0DjQRpG8=;
 h=From:To:Subject:Date:MIME-Version;
 b=ieOiKCmAKgJmKb0xMaRUR4joE46hqFwn6cZ1H2qya4urTBJ/CdbHGRzLNT6o9DouL
 jWXbddvizf9bPjrC+Op1/hn4SEw6VxDB9cf1xwhBmwaP8grz4GOCa8jSEl8f7EMm+D
 N42k0ZTsdONxTVGt7Bjzzn02Yx1bt1t+KgSRl9WDNVKWgayWm41g7xKsjsnREA2MSz
 X0iKTRMvlkiUFwMgeez+9pBFvVmcgT1hstwkkSy42u7UtHUy3ONDiXJbkJBHNupZBi
 NB4Ia7t9dHEh+gqEqP9i6F3v2YLN429C1ApWMqQ4ZxFnAue5ii5h7bYOaSt9ed+CDH
 iIexSHS2aqDuw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:02 +0100
Message-ID: <20261206151504.3109499-3-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 19/45] board/freescale/common/mxs: fix
 genimage.cfg.template coding style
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

 - add the missing empty line after the node
 - use the IEC units KiB and MiB in comments

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/freescale/common/mxs/genimage.cfg.template | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/board/freescale/common/mxs/genimage.cfg.template b/board/freescale/common/mxs/genimage.cfg.template
index c9da452821..087994e593 100644
--- a/board/freescale/common/mxs/genimage.cfg.template
+++ b/board/freescale/common/mxs/genimage.cfg.template
@@ -1,8 +1,8 @@
 # Minimal SD card image for the Freescale MX23/MX28 Template
 #
 # We mimic the .sdcard Freescale's MX23/MX28 image format:
-# * u-boot.sb is placed at offset 1M,
-# * a FAT partition at offset 16 MB is containing zImage/uImage and DTB files
+# * u-boot.sb is placed at offset 1MiB,
+# * a FAT partition at offset 16 MiB is containing zImage/uImage and DTB files
 # * a single root filesystem partition is required (ext2, ext3 or ext4)
 #
 
@@ -13,6 +13,7 @@ image boot.vfat {
 			%FILES%
 		}
 	}
+
 	size = 16M
 }
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
