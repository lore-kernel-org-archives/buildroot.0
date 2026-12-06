Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EAF606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UdexjbZU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eXJ8B3w+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 085096069E;
	Sun,  6 Dec 2026 15:16:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mA5rfzRe28fR; Sun,  6 Dec 2026 15:16:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBC42606D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570178;
	b=IlpRer5rbKqktr+fOq0GETsOBSroaf0gy6El3CSwopj9Xa6YO4Ys7jJOHlFUppKNeaNz
	 D8gllNHEQ6b2ClvnddXNzSQm6jFVnagEJ6Jf7RGI/p8G8KxyFELUgAEWSJvJbeDha6P1G
	 iNkSxqUFn3yEHPJRrsVo1jYLDI9QqycSlnpz4o+h4XNja36XHtOKwrbg26Cfs2QW3m4t9
	 SU9rSSndpkErE9EvWTdANipS6nV9AN6a9S7sWZqQpwPTt5cLwpyUz3v1/Mzi6h41Dy/Sa
	 9diF65MJlNs5UETRaR/Kx1qGFGhJZN9j9Xxm+gO5rd1eQb/i/sbq/SZmL6qe1TOVT/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JqDq6uWJkaLdHnGKr6aiyxeWPgveknlm8YBlSr9TqMM=;
	b=MpvYHPYxxLlEldXXx8QOpOMSY4pL1m+rxphKK2cjvjNvPux7LLK79wPgOfIpEj/vVcdn
	 V0Nrfifv2GKh+c4DiDBgt5+yPtSdhzdaDDMbTeIEmHc/GHwm07Lg6tjrZTYOVtQoIU7PM
	 netwFooQFla/PFdy38a/z3hxU/v3u8Rpi+e2+1jzpjIjbjaF8+pQ3ectSpItwph+UgeKk
	 IH/Sgy/izrZnC/B1HPRBEi+BU7RQfBVb60+/VB6pzUzmbo4oRUkMoJeD7ThWqymIM/uaP
	 6pfRDj5lnnsSlghYZyCTbLxc47CZgBH5KHHRm6LpD/MAf7RygtBJR3c6L7jlETpYQYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eXJ8B3w+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570178;
	bh=JqDq6uWJkaLdHnGKr6aiyxeWPgveknlm8YBlSr9TqMM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=UdexjbZUsewxw6Zm6YzFN10idxG9eunfj5B9SfJXCurUTD8U5XPsvP5mB6cZ+WvPP
	 2xjcXztMlAniV5/4NSw9ZCImDRXDMR+AhyJsnpPdlaMrE2YL3DfpgtFFlkSV0jyNDj
	 O71t3lUrYib3LWQRHxD81eZd5LUNmlqFLtnylACR6Gf1Jw5lo6quP9T24mppXtWoqf
	 w6lcHT6PwCeXRyx2OCeDFGkSUNzian1iVXguRs9u0Z4T2C6l281RbWHCCs5ww2JmWU
	 Jc0i1rFi1DzChK+NeYBfGlcf1pjunBUj94DwYMKCvEj41ToSj8/MezWoehi+dLGN1i
	 lI0kF5x9sE8vQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBC42606D6;
	Sun,  6 Dec 2026 15:16:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76E802C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C5D86067E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PutU4ZLGJTia for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 498B5605EC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eXJ8B3w+
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 498B5605EC
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyDx2ta9W41baDyEx6cp5; Sun, 06 Dec 2026 16:16:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570170; bh=E883JzgMy6boKZxrrroQacJl+fs2dLaNXByLlnScVq8=;
 h=From:To:Subject:Date:MIME-Version;
 b=eXJ8B3w+zK7i4GuhQdy0r0c4YaorH5RHjd907WYgUwqGoHjKEJoOxJk3u8CvlooCA
 ymf5RuZHUh1WEwfa0tVcJhPqvVuOatH/ze0jKmXepy6a7UrWNlfTuYZ1mtdTEscf5Y
 Go3KyyQ1YWeoq/nOh5Zgc1tpIrmQ+EZmeTxBRWzo3GahaVL7HrNfoDjEWH4GO57w0J
 z73krucAQRnjcIb9KDrNp5x/1Qql+XJ11i++vbb4ZsTaax1HXbV5gbkWdg/OVk5fle
 jPJucWuxFKWXyy5E3FcqeW/Y2YiteWDRABTal2xd1FKFHoca9lPEhKdFXl2h+RalRk
 muV+Ent7GWiQA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:07 +0100
Message-ID: <20261206151609.3167936-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151609.3167936-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151609.3167936-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKhoqE316aOdS2Z0zv1PBU3MyzsSVnmK1o4UFvYc6idI2b6WwKkQIm+EoiXrY1SE2/r49SmHeiJ4UqU5Lhzel7LUleXaLJruQtn8j12PQ8S9bhJOsYjd
 r0y6patObpbUDWxp4UGJZsqXAKVDBV6b1STU7Upzd3Fi7WHAJDxJqmz0ktrk7D8qYvB5guAj0v5mQyC/xbFoySl+8AY1apBP/OQF19mW6Lpq44cKZGtAabd3
 V4EJ6UVcOEb9r7rfMFoWk3b9XNwqpgl0MYXvhOIVNpc8Ke1Uzlnhrk4SiU3n46ROWedgxQnpvbHYzIjswGht5QENB11KgVDxEHh/y5jxBl9J7C3L94iluxH8
 EuByAInctYgjSpBQudUvxcKOOJuQFBrFey+X5f8JmWtFQZxOQJg/VHG4rCnCCtUaBO4PffLWVtzhJnWn4mTi8aw2tfNcToI936QbLm0Vyxskld9lz1P5uH2H
 INZBFiMmM54nrwtzqwiOJgQPc5bhaGg3trnr2MgB/+TRTlqCgKw5ExCT0RIhEJ1n9pTB3fJBmK8pL4AUe2O7icnQ+6oLwbUSVP5yoyW8ZOV6IZiY8cEUw1eP
 mWsa3b3GRXtzj1kjI6ERVp3IjpgTgrvXboQB3WHTg4dmxWYW1R+yOctmjClfoSXErLSHGioSAuDFqKh4ohSacPYH0APjeEQ2gP2ssW7vUyGEDujyCfeoMUKS
 NtlXgOMkMKvLdI2WsxQf2YXK9kKIQOU0RU5nLEGDrwlSVIAmXICTMO9S2oVoHxJUahbYbYC3NUIw0dUm8B77Z+usVygKn/pnOQ+gLaIojwm6JTrQF2q05Y+C
 yxx4VE9Ryc+/hIsRussCi0Z0JeKKle89YXGgQJXI6ojQca8VuCqKfznJCyIZ4Xhw5YWNDKFnC5S8mnOGjvGXu3jETYNmoToeEtmXQYNQnRvrq6NpWO7A3zS1
 fwUBp3U8NJqajDNWT7OqWlvFIy3tKA/6WWyMJakTeamLj/P/A0pryIiR20oGbVZPhtAFlio06Yy5PuJXL7u3qfoPe6iXShg6fBGgwa6Jbzv9QpJUoZIhB5Kx
 DT6NZOWFVtPeJrQts+aNm2mEHFqLZQjE5dOicID+CPfoTVet3wjVtfm44+vOqCPT0dqPgGlaOWxvGZCYBun1RTVe8Z9kRGyj+j9uNpeTN+t6k9bFjBtT7fzB
Subject: [Buildroot] [PATCH 27/45] board/in-circuit/icnova-a20-adb4006: use
 IEC units in genimage.cfg comments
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
 board/in-circuit/icnova-a20-adb4006/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/in-circuit/icnova-a20-adb4006/genimage.cfg b/board/in-circuit/icnova-a20-adb4006/genimage.cfg
index 4975d679be..b076f141f4 100644
--- a/board/in-circuit/icnova-a20-adb4006/genimage.cfg
+++ b/board/in-circuit/icnova-a20-adb4006/genimage.cfg
@@ -21,7 +21,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1016K # 1MB - 8KB
+		size = 1016K # 1MiB - 8KiB
 	}
 
 	partition boot {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
