Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D0606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gKIIJAh4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W3sEn+LA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12AFD6067B;
	Sun,  6 Dec 2026 15:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d0ySZ6QC43zs; Sun,  6 Dec 2026 15:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3ACA26061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569972;
	b=FRWSiKzg9C1IgqYKjlMDVjltfQwxUBxSLMUWpasm8BFGB6n/6CCHHDgblZFKTnVWwq+5
	 QZ1qTg0AWADO6GjYQ+E6/lNoAhQv+1TzivP+uNjF/bwE4SRI+ozJCwjlI8CiMrxDZbVBf
	 fXriFJRJa9BOPacRSpes7rtfanAiJG5FfOCgVtc7x0UngBAB9ybKFO6BvuYEENhT4Dnhh
	 J5aqnF7FHb8aa9u1t4b9XlXgKWszasGE1jonHcJOWl+5YrUaraoPixL3hnBkwZazK/TH+
	 yn98NHVSzpbTIUh0hKDpVrbxWG2R2uV4gM/aODKs0Zszaq5w8ciaSt3j8rkfqFACIIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569972;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mNdABnYGFBd4kDbfnSBaCtVpwyYFE3zP9WWFj5AnmMs=;
	b=GO6S2b3uLd+THlBPO/R06kUm77w/g2RqD93PstR01Y+LQMIGoG3H/MrFmrlucDn4yWl+
	 rqHanZavZTSbOef8St0WtXVtzctmLuCw8R/zS4811ugHPcAVA67Jvl9W6j9YRFushGiJm
	 InGIJmw+6LqX2loocFljxMceGOa3uxjmlEn6rxg3jTu/hF1RRSM4aPJ4/4F6GnCE58nG4
	 j7huVesMngA/Xhh0omQHnTeJ70yyFvOLlkHOe32lm1q2zXRXbP8Nc5tZFZipFAs3MUiE9
	 8X14WXASLuwY3VH3+ITUZlkFpUX6LXSiPp8cb528bQqyvvnbk3UeMr8veRrawyRG5rA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W3sEn+LA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569972;
	bh=mNdABnYGFBd4kDbfnSBaCtVpwyYFE3zP9WWFj5AnmMs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gKIIJAh4rD9bVnu2ijz3XCBW7+4Anj1/j1ynW6IhGwS3E1+I+xIpyHQv+sqYwZYoe
	 rQk2n5e1QLUwstRM4H4JIf3mJDjNkZrd1nFeez+mXGNiXghGxrkLZYpQSKoBvrqHTR
	 NwB5USAF7f/SvmOS6ZJ8e8rYAnwKIB2aAqnZ+eJsyE54rLJA8ghPLavGG9Z16s6J44
	 wnLdHK1Ctc+sIAR3i4loStAghyo+xy+DJIsi5BMRVijJkClg86E+Hw5/mvpVA1z9nn
	 INQTj0Ghuz1NBoD0gcQyinU57bQ4+KvcW7+KkhsUDpDliuR/0R5ubD+zRY1o0nMT3m
	 qnwQmufRPNWtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3ACA26061C;
	Sun,  6 Dec 2026 15:12:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A48F36A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 505FC6064A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dcCDwuJGnM35 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6F8FE6061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=W3sEn+LA
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6F8FE6061C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuvx6bu6; Sun, 06 Dec 2026 16:12:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569966; bh=UQDU737YBcbokiwr9xZrpvWlYFiG1Z8dy+qqT5MJijA=;
 h=From:To:Subject:Date:MIME-Version;
 b=W3sEn+LAaWlSu+GXwXu2gig4eMn0eO7ZmtHclQ22UZLwk5wIqQXMgDw2k4HIWmsyf
 rxzAG3ZjFzfUBQfhbI60UObLjQ4dWFaNoJvmJxU6+eeIcgy/+U3unc5TUa4Dc55evf
 DiqsIfNgrGQS9gIhYJiNX1UYAqYkK7D1SRRPp4g/+Ka8RfCMvx0T7GPlBe+wLCQvRr
 ZlhiAk45SWoAFXEvowaGOs+gKlFr9INzwvsNTZcJFYwwfJv9UzahK0XS9xA4+hMDgo
 RAlpuH8jEO9/PhNDpHTY+s982jhh0tAN/pJuRSDhatVfqekDNSaRRQ7nlTo5+dSPTI
 XixoPBaRV1VTA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:31 +0100
Message-ID: <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGZ3KUeerGUdXN2sHyP/w2CPnuT9TSoiYtSDtGERfLy+nFHpz4KzRD6c9USfVTeZymcO2UNnIpBp3u5h/ioMxazSxYUcRNZgsQhzBfW9wWAsP4P1PV5U
 lpzf9Wrc6vJzQxZ6CuTOfybXJKv47L/3pvTsQ8wDsjjjlPTvLRB3bLcP4MJRnUPKtBZoNt6QZHtY2qsRsI2ades8E+wEEtUbTYHaY1wQKRy9MSNrcDNq7EoR
 hi9XSvAfeTskE8C05mXs8WhUXulQeG8c6d1heZywITHY/orBsf4cW9MBv4NCs/3j1cBHEnbWntZHMRXuZFivZkJRHAvjieRcilVtdV5EUW/R3Vbq6zrltMd2
 Fi+5cQJ/I2cq0RLQye//4po7ZvBTHTUaPaqHbJsOL1xWEtuR1yUhUTtGUjEjZOVNp5/TfWLU//YHAK06lut88Gk/uu85/5nduHObw/rQZzyCq9QXE40iVWXT
 AGgQGaAFJ7n7LopGUNl8+guFY0mPM5tD5ywM/nuyBvFYe4c/1ppdKvNsTJioyQLbjWW+rkkFowuDt9MVSJ/FUWm3bb6RrYQKncQCB/8haQ3Q2MuJyfF475mj
 rxjUTZYx3faA/6P4k1dfwNokQTbCp3unU/0g2QeGqv7ktVGfN9dUbi+v40bYUJ3WgXpYEMgwbjcIsS249CLbACO1jke0Jnk+SlZ0C4oOTAjlYbX42Fh+s5RG
 BremOnstRT1zcjbkVZlNguJ8qkwgw96wNv5xXgqPW4fTDtuKqM0ZTM1fOB1Qz4g14vhDea+ou+o6qAW5FH2pvkBoii0DwUnjtMRu5er1fA+bWjRrivHY96nj
 N9q1JEXmMcOh7gr0FC8KKjOmBn47dzupNmRx+SsGGPSsBJb01H+PpydIFxJZpQbcQ/YdunP7Ny/jMSWkXB+97t+qLXtohz1fOcfGn8pkKkRDYjrotBSCJgGl
 WLcb7n0nH8u9miOHCQ2SnAfqjlr302FM3NQwTmK4l7uw02UTGwKHHCSplmfXh+XVPhvwA18sGghQ6EKknmvDqlBahywVCIiV1xPfWabVX7mV1deTj2XLNGfX
 G33C9U1OUaLvobABPSFBlJH1h2bx8vaojCuFd2yRt5sX74Q0uerWmOpRZq/3SOmbPnkzyC02U8l0EpD2MHTgmA8drDf+gYjBAE+tJOj9F0Faw5OtMMEtHgpg
Subject: [Buildroot] [PATCH 11/45] board/cubietech/cubieboard1: use IEC
 units in genimage.cfg comments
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

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/cubietech/cubieboard1/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/cubietech/cubieboard1/genimage.cfg b/board/cubietech/cubieboard1/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/cubietech/cubieboard1/genimage.cfg
+++ b/board/cubietech/cubieboard1/genimage.cfg
@@ -6,7 +6,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1016K # 1MB - 8KB
+		size = 1016K # 1MiB - 8KiB
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
