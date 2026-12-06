Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219A8606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IRbKD/8U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MWNe2vBp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7E036069E;
	Sun,  6 Dec 2026 15:15:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 46xJumfYyW6J; Sun,  6 Dec 2026 15:15:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B98F606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570117;
	b=ANQexVJEZsknU9lMcMNNrPT+7R6hbnVLiDLQ4SPD3JEOjK0Ew29wj3bPcxUqfYR1SQQW
	 bDNJf1OslgLhoDLm2IUfhwe1Dk5OpLlIJ9mD1EVQP6YabbLJBkSv5ukF5o/89UgCN9TpV
	 CRTXIeVq9jBuhf7WZEvoMToeesApMiqNQQT4KN5up05g8o4utgbc5y1FxNZjnwc/ut5Iy
	 uGC+NLi2P6g4z3KII5818aCTKrtGVLIXghTbGhE5k/ihNpvQkm5muO2DkBzMTl5LnHcD/
	 WW1IFGfpcgysFjzJESLGQOxZSPJ8CMZr8RY+PsKhDSWVJSTsTD8OADGXloxZpkz71Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1IDFTdz7XDE6iZSidq9eDYHKzT0ZWx83JPjJxnOEd/o=;
	b=E5zF6fqECKkcIK7cjLpKHfPOVaDDpycAndFdFngYrGKTPhuSzhLLjRB1tsN8IDC4x8R5
	 qn0HsLV7HAK/9YHEIX6qsO2AojbMBEOO1QLhPDyo5clrSPwlwd1qJ/yhTQDJjfvE+umfH
	 3vprm3lAw0ZhNb0+FeLdOmfvAlVRzCVRv3/SijChKSwEm7B8/Obekzlswsp8ef7ORalwv
	 W6qiSFAJRDtY6z5DZxEyu/pgCemSwYA+qvPu1QI2ndGeHTKyKlNZ8CqhUiuLHl1Vo5sdF
	 LDflQmdEX+7a7lc1uMIoaehaDiBAIw5DxCDt2g1NazuN1jzKtktYf1iMEFCuxfco4zQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570116;
	bh=1IDFTdz7XDE6iZSidq9eDYHKzT0ZWx83JPjJxnOEd/o=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=IRbKD/8UXlTdGN6N/fuRw5ZNp+gmFUuiX/4ae7h6KGjaqTPoipL/x+1QoWtpKKMeO
	 LIfwQF9/+5yIyEdxCeMeelMiPLT8DpHMj3dn/5SeO2wuRkq/7UawXHU7A8Ko1glwF+
	 7vOZLFi5xEekGXtIjzjwiufnL6J1gNICZfchT9sAyr7YP+xkiaT5KCaP/uQ2zqux/f
	 ulWNvAamx0JRC2D1tzkDBr/5iMOaPH+Ojwu2i3b7k/xcH4PMuKBSHwVfBzoOV5bASg
	 TNRALxezSnHBR0Qxq7EPq1HK104FqmrH9NPXjZs9IHT+L7/0ZHe1EmO927bItiowau
	 kOJa28LTFyhNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B98F606E5;
	Sun,  6 Dec 2026 15:15:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D80CD76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BE1CA8102A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9njcrRO8gn2W for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD8FB8102F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MWNe2vBp
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CD8FB8102F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxAx2suhW41baDxCx6cXR; Sun, 06 Dec 2026 16:15:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570106; bh=eTROx3DmdPE2fupIpRArAdUAeDzI8cqV2enYJFpqlUs=;
 h=From:To:Subject:Date:MIME-Version;
 b=MWNe2vBp2h8imBwKip/S0L2d0rss1s6EYj+jmdKAVzydA0w3vH5w2sSZ7UI8xHlra
 H3hcNMFfKsTt3M4GMxZGSxKfLRejiKLiu1rYEwuDVIuRkr6hzWDZ63TNQTLV4prWVg
 XUhwnvZsXhJ9sD5EB/4HGVKJrJkpDswEr9f57iFTYQYvldN8zkQLvvhMZKXvBXYAsI
 PQHywZMb035qzwF6qj8Qq/FVyDphUGm6jLEPhdD57kCu1k4GA72WuPBuLGdhrTrc1f
 aMGAUs9ZGEEzmMEHaH+ihhKfEMGX3vy4mdXaValcM4eoI3Q8fW7sg7H77nfCUH4cny
 Ni2ygN3YLBwsA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:04 +0100
Message-ID: <20261206151504.3109499-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151504.3109499-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151504.3109499-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPSL9QWWUepdWDBKSsBLtWfLDUhJOYX+9asK0+dp+OPJQxvP/Gaum9ClsTKuareao2vwGiolDIOZZ0OgNXbTSruVzUqQ+WrFeTfkuN6ojiYpK90Cd27N
 VdF7p949GK4Efoic3ImF7B3hxaa4Ace3VtldnIqBtKm43JFsFuZ7Gwx0fzNmP42AU86J0iX/Mw47Ov2CrLRXrqHgvzAMnub+jRWu2apC4SXcmxtMuCK0hXhf
 vZHFH5JR0J4QQW4WzysuFT+64x1PIK1EF1KvFdORWfA0zIGI4FtDYY64WAYEXDAOjZ8VP0HZkGbBB++u3Uw2UA5zTkSC7PRVwJMaMlWI1ymLKRvh0pV3+9mM
 6EH1ZVFs0sfQ0YP+wJa3JoMZdXMa1mxs2hMj5MSzFIM0gDuDo+3/EyFEon0I9IbJlSU16n779nH5hJTrov1JpleKWsGkc2156uCWLw8NSw2EsJ/UUMkYICqV
 jw5tMOY5ZBjmPeL2iP1xOQ1U82vghNgTyK71v1INJtQkfTHFAfTDd4kySFxLl3C5/wIAFo3ffS7kT6BV0/TTSAvxtDtkiQQDFk3XgxOowT812KoBmACvvd9x
 BRA0oQ6GU69R/1OyJfazQxX9/H0Y8H2N3h0XTbThSS4JSkXAzuFZrgmz7r0dV6z6KAKDmhq3MGtM6EGVAKrqUkQuqTCoplGG6pBsbRhOgUo1Ga0/nzsiW8Al
 vqRfOemgqne2XcZD7pAj/88LULcUV2DMbOXnWWVRrHBpgXzTNERtWPVmv3CrRAk6TYU0TyNaOh+2CXMsWQ6aKYYEHxUm88DQZ/ZDIGLGLaWmKpzDPtl+NRXL
 f5NAsurkvjHe5KFPS5mHR5KJV2JLn4GbUkAo9uDIYo4VuTxYfvWTXWJRBZC5d4la28+iil89SZiy0IVjZkiUeso958HsH5IAFnJTpFAD+3mYGp4EX2cx27/q
 3Py77TsDFHFCUQV7PGH8IQkmESc/GBx4JJO4c4zueLmOpB06HWo5uRkwFFG7wy/ZxxW5D+/yokO+OgUgopaTuom1cocRSURXav1u8auwbb/V5oldjBH6niYd
 mc/5XKwiMIA3QOqtsvzm99DmM8av6J8glwg0fh6/t+/g2HPra/EejntduM5PvUFOZq9jUrXJxjgY3XTPQgSGmV0txQNwtUAbxZRwCjUoYkr5HmknCPHwLJik
Subject: [Buildroot] [PATCH 21/45] board/freescale/imx8mn-evk: set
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
 board/freescale/imx8mn-evk/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/freescale/imx8mn-evk/genimage.cfg.in b/board/freescale/imx8mn-evk/genimage.cfg.in
index 10c52548cd..d76d154006 100644
--- a/board/freescale/imx8mn-evk/genimage.cfg.in
+++ b/board/freescale/imx8mn-evk/genimage.cfg.in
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
