Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF334606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nuz+2bwf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Stl7qjf1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC3CD60698;
	Sun,  6 Dec 2026 15:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDbn2YB12NE5; Sun,  6 Dec 2026 15:17:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C60A360673
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570237;
	b=S/FEIm9otdoaOMVD0WynE1fyqJmQU6ek68Pvo3SLbNmzQPenUkRjdFKiPhUYdpH65Ho9
	 kSbXkP2Js+DUAiXhYJXhw9Y6RkaknavQ2J7JNrQd2eWpvZdL87181V3jyOZfEB7Rqhe2y
	 90j+U77WDzUM7UqC29F7oqPHnIHzk2CVlPNCTq63GSj/Gj55H0PTCUx6DMnpHEkv6aBFc
	 q7s7zE4tZ2LursAFXFMsKiRgRcABrxQj2QocINuay2zbpIlSzUeXGyvvewVfDZ4q7Zznd
	 hg5FUau0j9wpn4DyW8x9ltqE3k/FON/9Xt3CP7bIsoMJ1Jklbb8CjVGVOTad1kzHadA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=POLp4w3VKdZIC/8Y3+FzN+S8aRA9lv3Y8mYOZqWghAM=;
	b=JvfZevIvP8SIE4FcXdBXZZAK2EhOKo+9LXDPrZOfxxfPCt/ynP7L6t8lpGTVN/ZhzWdu
	 NZYhlHVmF9d6Bu295geLDIDmOkTn1sp2sCAimkw4fqvuxK8SciLw7rnWAce0RgFMKXa8P
	 7BsIYsXcvgo7wqq49gFX4+Xbt8JOWYX6uKYLGTetLfhzXjW4uqmPgQ5811ym6kHkmJg/p
	 2JHEIf904opepIPJxrJUay4wYOYn/tX5UTHYsC4UyPuSRiQJcZM+yRNOPvP0GPakWqlDJ
	 g9Tln/n5ToMbqTfycFokVBw5JutKZ7ulFdFnT0kl/oASvf6YOUZn2Xi/EJkn+nnyKAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570237;
	bh=POLp4w3VKdZIC/8Y3+FzN+S8aRA9lv3Y8mYOZqWghAM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Nuz+2bwfs7MUy4sV3LO4+8aRJ8qekswayEoMcsG8f2mInL2eg4imeyzxmnbciRbuJ
	 B2ZFRLVdg8lSVN3XtSDnNH8ECVcCT1Ay/3516m+pgDJ/f8SSXTo8UoMQGCZnOBj1QP
	 WK5nviVkktpdzEOaPKlku4nm37FAiE2MHtCWr1INBp+TIPmCFL0kYLHa5S81ALm2yZ
	 LANqFM5yBprUYQ9upFeFTyH/Z21H6fiPezcuB/Hmm22Q2NwEthanVcw0jh6Pu07pYE
	 Af6yqYBaf5DaVCgRplcakF8NOYvY7cWLqWe/xiw3Z/T1WhmLC3nOhF6v5B9Hal1N0+
	 bYykmHXN2Y/uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C60A360673;
	Sun,  6 Dec 2026 15:17:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F26A82C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8A854006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dIk2PNRgfU9h for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F3F1240024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Stl7qjf1
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F3F1240024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzFx2uEuW41baDzGx6d75; Sun, 06 Dec 2026 16:17:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570234; bh=cH66TnmUpzOe1Qxcfhqb6+CgWRCsdA3BdFqVtYmD8Kc=;
 h=From:To:Subject:Date:MIME-Version;
 b=Stl7qjf15bW6V/1DJXPQ/wQKSUFsFqtTi1VBngvZQV74bwCW2qjSaHBiTMH5JKu+V
 cZGnq/p/w8WfanVNaNTKO9ROvbvnQDwORuVJsOKcN7NpTEPDT6WqIvKgUvpiAzslvl
 WTPeXekJgi8ZaPCb8npe07eFYG4FU5c+3FS75DCO8GbwYRjDvYE1QUFzy2L8KT1Fli
 rpnPGBPzLV/7vDbpesLIUeb1SjVcnXWCEeM74iG8aW9PDwQe99wchd1/+nsx7NHDaL
 cCgp6VYqPtS9nw5JtOgUPrVAeLw4WBeyn5mjRXJ8i7i4A6Ppnwp2dNI0u2btUsyt0Y
 iTEyrsIHqfTDQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:11 +0100
Message-ID: <20261206151713.3230143-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAr1goK9nUoBrtQjDbx61aAB5YlaToxxl46myCicGvpVjW10xql3C6gLOl0rGYQaOwXU2KAHLTAoEbgOFQ4z7Zel2Tz33LYt5teYG8ZjADeZmadQR5jn
 Ja7HIuu6BylGsLQueLwTgjttszxgEPXYtJJz6XJAbc3q05iYWw2FvmTe9X2QN2ZQz6UCNRcTtAcF+/w6PaAicoyQ2AelHzGuJ9E8WMImq3gi9KEFUhhygKzW
 5/SbC9NTd4PO6SPwFO+zXvOHn579SdUo5VtPb6J99s2p2lbIMCPHCFkDwpYOSTktTshLO5sUI9XE0eccNhDEpgh0hvBKoWM5l9MOiFNpN7dGqUtti3+PFiPC
 kXKunZinm1MSlEK6p7n8mEwYSd2k42KUez4vBzxF3SdXKUpTciatJVKrF+irNDtchVKNrU6Dab6hVMmxzrORKlemlnOkjfDNJa+zSXW/c4xDtO1wum5r4x36
 jLM6UYBGVh/Mp/gPZ1N2yP7/ydqUKTgdaVrE9I7jfdikRZgz6pDw/rrHsXtR+jDENp97IZt7r2vVOxUrPt6baM9W0MhywB4Emovo444j2ZT95m/ZJ2+iiJE/
 KK3PbchbIugLvqT2JjKD5hr/fU3KTyRLRkWWiri7kiFX/JA74LKw8nqkIX5+UEinzRXGUTHZgZtglOCTUO1vDpT7CGJ+6kkW924Wc1rVbylNnsR5m3FXFplg
 8F6mE8aXIUpoVwSGZKk6L0CkQD/3l6n2/czWN/P+49IMiiu/2xNnGAOEHH7vZ1E3pZkB0ssgpmmnh7SiQhI4PpGmgbIS5vPVKqdyziT+F/6LPzE7fyJbyffb
 GvyfHO2jMsAzmfnyXISvyrw7240zZBHuF6tacGZjJs2Z/XiAewMqm//dOd7k/T9Cy71MHK8fR6IdTuNRSDr0i74AJLsaRE7th+BvyfcVV6j4dwhm8vyon4xN
 e5gXEr1HvBhjoXNpKEyyCIgd5xxgKnDw13sBy2tTOo8oZxGLsHTNckUyx53qTgwF1QWjKQ1Ci1xdLjxxuAN44+wb0HJvqJdc+QtZjEBplJTkRxWYhhhrrmNk
 cj23EobV3sThoW8JcS6sUkzImcN8jilFqJLbeVie8RtEfdfPwXml8XbgEtIdc+zyggWHo2UC13ho+5GozR2ZJMsx8XK+8tEJp8inDiCjM+L2O0zoojFAc1z4
Subject: [Buildroot] [PATCH 33/45] board/orangepi/orangepi-r1: use IEC units
 in genimage.cfg comments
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
 board/orangepi/orangepi-r1/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/orangepi/orangepi-r1/genimage.cfg b/board/orangepi/orangepi-r1/genimage.cfg
index e69dedd3bf..7b34799f8f 100644
--- a/board/orangepi/orangepi-r1/genimage.cfg
+++ b/board/orangepi/orangepi-r1/genimage.cfg
@@ -24,7 +24,7 @@ image sdcard.img {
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
