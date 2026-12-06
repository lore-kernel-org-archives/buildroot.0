Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE498606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GYNCxpYX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HbhU1wqc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B31E18108F;
	Sun,  6 Dec 2026 15:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nnopx2ygp4_m; Sun,  6 Dec 2026 15:15:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E3EDD8105C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570130;
	b=qSKzOjQ8n1mdEiZfddjiMKvCXxVfgfLQx+nbzO9O126Ts7y+4L0U759JoyciLuebHgDe
	 rOERmZlvKxgE1u4dpAi20wcjHxpME0iBM+NxgITlXiNwB4ccZx7YJjsuV8aPXLIfo79sQ
	 wZs0HMceuIl4UL6gZQsb0zu/JKul7VPthE6BcvbWNKpJvoBO665OEb3bVhe3yrTmdmSDz
	 PI+TxTcgZk39v/0IowRazm7Vi3aZYWvfQjJRw3vjIPL948g4AILTuo+0mV0eo1Z/QASwU
	 Y7dHcD5PnCcrPXZ1jEarlUGmQujsU62fdTHxEiZEHtM/XAQiQjrgEsYURDTzRY2SMzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zFGiyVwIeFwjdgYbXyCLFozCEdT1E0ItxRf7y0ehDNs=;
	b=aeIzBE2ny3y2Vv2N3O30Wpl9medfmoqzqCMDQcptVFNxa+v2ZP4J+3lEbLRg6Q3IOcjb
	 hZPWLslngpQCjnmMiCrfoDwVuLdVaPkHUB79fKaESsSDNZdpELLaLabWnL3q7gdE9szQE
	 FtnQPn9v5+lhsGJeSqxcUM+3I5MwdINQw0sAfwgzHaPvX+QeOUAbExzOwj6KyiOSllHW9
	 VNu1pRbnM4eQA7TMooyqvE2mevdXBIx4Tg5R5GXL8aGnWYhX0Aq2ZNnV+Eb51tiJcj08p
	 2dKOc5b7qiTkEAoOqBB+WugCTrB2IZRZlBZTDgPsRWlu14+zwgo00zb14PyUdYLrc4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570130;
	bh=zFGiyVwIeFwjdgYbXyCLFozCEdT1E0ItxRf7y0ehDNs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=GYNCxpYX2mVzDrayajj4zFUZRIYIptHxD4Pjxrm3Rjbar2db5L3rLEdoVsndmbohC
	 m9bXofFo/+zJ9oq+kzUKyl6mSq0XH+NLGex5HyFB38xx9bFBnib2J9LEBzQys8z3kY
	 /WgQKJCcA2wWOeoUu96JxfeGMsDSvFrxojCMLfdy8hVQyTXBkRz/mpHDo3FA5skVGP
	 L6uhV0pRBe4Pe9QzeDPYfx9c09iSpFhQP9L0XS0x3EJKEHUNRUt/CXRXGCauEOchlJ
	 fgUt1j65QMsx6fuk4JgKNpHwn5si1aMe0854shnDFMhv+uJnzygPUhDWF3SBxK4E2Q
	 qh2mbh3fW+s+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3EDD8105C;
	Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AA332C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 108484006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5j-Nphf4nAVY for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F72540024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HbhU1wqc
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F72540024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:27 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxXx2tACW41baDxXx6ccJ; Sun, 06 Dec 2026 16:15:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570127; bh=S+GLRgXZY6h7KGp2mqecIvMwI5gzGnKAnRTEmeaQG8Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=HbhU1wqcqgHkxYFPS8vCGvsSelUbHonXcAPyzJEYXjHu6go7ExLgdwyq0auPe/0N2
 LMZF2MdtubNxY+L5FxU5bP5/Ihgefa/zEh0WHX8nqUb5S2Z6Vueaw9QAQg2/NsH3Is
 xfW8dZHCD7XmREjmvhgF2w/Y3oe+LPYvoqyH+3GRKglngIB2YiT/A633jmbiH+H2mT
 jmfYwJ3pa8+bEAzCNWibrerNIxD2aCJgbVF8re8AYkjZv1d7rQMKMVn2glZ1uYKSCe
 IAsoIxPOFqoddHvxCrtjoA+DGpYKqi2kZA+HoTlBP3iRFpZOoZbv699PFefz8xJTr7
 OpZWy8dY4TUyA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:23 +0100
Message-ID: <20261206151527.3125829-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKBE4HUF5AiyP0x2ddulfIDS/tjGhJWELI2naenmv/MRgowrcb4SUlA6ehp4AVpkNIToY72+DXhCUpXbEIATzeyWzWOKa35BsGkHaQjBpqyftCn6hH+U
 Vyj1r4Njr2qL53KxHOYMjtiOc/T+gbenNlMoHFLCC9yBa1pjao2CZzDvhA7dbriOOzSVLz5quQHteVxMfOg+3UNbnuFJ6eUqVD3kRs9HMJqyxm+eJLhnWvst
 OL+ZRWMYIJ1H3HEp73lWb+ds55Z4mmh7i2EPHEME63qO1ZiaSkiKDQo4A+CF7z+C4qgOKy1rVv70h+e0b7Lzbwy5DKRoio2sGRnnOrc+1BJ6qcHZdvrjRxzh
 dQeP3Q2XeBZ8R099mNsUnydq3uNRkb8a6sa3YnI3JfTu8+UPAbgt2KoHIXOSrX1G09c9fYI2M+zyP3CZ9a9W4IAncXfpLEaWziKp6tgyGRQ7IXMAm1oCju1m
 xsqglmk/S9co9CYpUqZgEO4AX62yYJ2u7j5rnnswgkHFl/KOJADXa9jCO6WOxP9xvqwcN+Ebx4HeSfpBMhfhBSMbY7vI7gm7d/cPLjyNhXWHJMDByyKZBBTu
 uPT4+Op1W0sGp6dFSnAE+BqUzTnyizTeT/R0ZdQ7qnMMwCJSU5HcHQSnacqsIhNI4/3sRjf1GqwbQmC0hRuqiK2ucDMCnkxqyTIcQCVT7nZSvZBXewWaTWp3
 l9X5Hx3s6CluXN42SsSBYxLCXyCUdPOYgUSiqRiVpnB6UpGBiypxcrW/YTlA4VL7H4cGOTrwx2uoFkkwcte6uQ93y9fs1rs9ZiyvboSSSVOffEebac8Vpt9X
 H8SnsV7X9QebEMFrIYbODXmc6XiqjnA5KJX2A6Y6VUN/F/wOr2PCse/wVEMvgtLw/Z8jeUK0s56i4kn+kmYYRyZP90V/14y60U3s7Lul6nvV0812i3XdaT0B
 fFoKqRAst5QviMQUkbw8BOlffvsbOxVkWqDPdEj7YFU5hcrRJGCdUQxPQDIF4B30di3SRuTwEPBRiIKoZBwGZS5PT4bA6eIG94qcFpE1jyMHUNWN+a1ez2W0
 A5atgCnzL1AyyK0NKcBz0UiTx1QcUR1GY25Y48Gkf1/JeupYFh4S0xwT8aHYEt3bJFoJx+csINKSj8975HIBr4KNP+nHyddNKhlsZgkQm2RPQv5cnSM1ieIo
Subject: [Buildroot] [PATCH 22/45] board/freescale/imx8mp-evk: set
 partition-type-uuid in genimage.cfg.in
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

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to linux, which is what
genimage uses by default.

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/freescale/imx8mp-evk/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/freescale/imx8mp-evk/genimage.cfg.in b/board/freescale/imx8mp-evk/genimage.cfg.in
index 10c52548cd..d76d154006 100644
--- a/board/freescale/imx8mp-evk/genimage.cfg.in
+++ b/board/freescale/imx8mp-evk/genimage.cfg.in
@@ -12,6 +12,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 8M
 		image = "rootfs.ext4"
+		partition-type-uuid = linux
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
