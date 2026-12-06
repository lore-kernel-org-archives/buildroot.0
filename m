Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF88606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=azEb9VPa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lN3+v595
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 551BA6067E;
	Sun,  6 Dec 2026 15:15:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWI_GMqh2zbX; Sun,  6 Dec 2026 15:15:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 877EB606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570114;
	b=KhIuHHWjmhcvkiHeUyioZU622DP4d83qyur+Z1WaKyx3ia157Te0SBSaS75rHVkAN7uX
	 FlY3DdGcN+XxTKufD5KoCXeUVzbIJ0lspgyjp/068FMZ+LQ3L0TbMk2B/w9LHJlFuJHCz
	 93YkqN3n1mi6VnluiDNLA464/amP+17HzJd7Rym6t6/ehfqu0DUHrozvOHbUXZFQGRYtP
	 0nqYKg43D4YWbtVh5j7adX2A6b1JE/4ZO29HQjvB8SvbLULeSQVez54nwXeFYnj8z3dPS
	 C+31MwMUggZ9pu5bFdVSTHju2BiKfHaLJYLMFf3b8QZP7fsduj7VHfN6LsUlpnM3z0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xFHCoJQ8unoKYx3+3GNJCAA0TiYMU/iAmEuHhATCZZI=;
	b=Smn8pECUZAmTCW9EC/MGbi1+kfAaWf4UuSIuJn5iHXoBWhqE3VII3Po1lTZl9oEXWbuT
	 iuMqraCgg7PuRalsXtSMOgsvmTCMfiNjARbS0ByMZjUsp0a4YR6IQcVGyRrg9nFQ4/MbZ
	 WZM15IX6cAaOj0foc0XAUvzPqkAbIbv0OgESteBbU0U0Qn5X6x+sbR/T6al0GaCk/cl2J
	 Ok+kyzqZCN4wCcZfouE9aftsMqQTj5+1NFpsKYxuAkYpn9+Gps8J3piu28Xi/JpTJblb4
	 dQHvjNKYxltzr2jQz/kVVD24iDpStdZAcd14n1J5WyYSaCQqKavZysLs9JWnyAuK+kg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570114;
	bh=xFHCoJQ8unoKYx3+3GNJCAA0TiYMU/iAmEuHhATCZZI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=azEb9VPamHwsqXzirUeRQLlsGqiRfJM7TrCNfS8UkCFMgcwQUSVqE8CUDxw5iCHwh
	 DnZGvIhJRcweGdllrcck4OvFQvQvJCf84TYaB/x3X+wHjM86o9psMhs+jIesVYKMwx
	 xM9a3JPOxqI6GYH0soeEQpTeEQxbgSSkk3Lek0oH+h/W4JFtMkjEOnnjfIWxeX3Kf9
	 f+eAuDRfM9S4oc3zhAvxR44LD9lRQKfyu9HyAhG695lkeIh/oHhque3Fdw5YBVOwUG
	 Jd9SYmwNkmhdKmc5aPJ8s0rSYgqDKmwGo34KMZa/G/4LqewzUA6nbItpiuPhmWDviy
	 8S5OiJ8sv3Ryg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 877EB606CE;
	Sun,  6 Dec 2026 15:15:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75E4E76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6809940024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XLwQjJcdYREJ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 78C58400D7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lN3+v595
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 78C58400D7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxAx2suhW41baDxBx6cWu; Sun, 06 Dec 2026 16:15:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570106; bh=1nig0ULAszlgHpu5tBuZlQECJ3Ofl3vtdQlPXPcVJWM=;
 h=From:To:Subject:Date:MIME-Version;
 b=lN3+v595Xg3eLK/VHBGPoHwHcpGMRPM/m+kWZbs06pWPbvStOU8qyCjhkhOrZw6sj
 9TbxCpiUowebp1GtBxiF6gGfKMVdBroSzUSFtBIijdQ6ZNKC0jnBxukZXSuu9YyuCu
 RPYhxwSolbk19H2NvJGhorLcpOWiWC5c9bFvkf81wPP2oPUsFGamBcRwgBnc2Mnw/y
 GyDIsxrWSQfCKdFiOVkCaJBDVbs0QNhz7IOhJLeWX6QVjld5YFurG9ycUOMn7fORuR
 NR34EoR8NjliDfWtfb0xjkBCucbOhI7ljWfJsfQKC/BV9zkpsMhyc/ZMKFWP3SrM7T
 nzuCc+kSZcn5w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:03 +0100
Message-ID: <20261206151504.3109499-4-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 20/45] board/freescale/imx8mm-evk: set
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 board/freescale/imx8mm-evk/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/freescale/imx8mm-evk/genimage.cfg.in b/board/freescale/imx8mm-evk/genimage.cfg.in
index bc100b171d..6e79b1fa3a 100644
--- a/board/freescale/imx8mm-evk/genimage.cfg.in
+++ b/board/freescale/imx8mm-evk/genimage.cfg.in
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
