Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4E6606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TJtPCuiH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NORG3s5K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C7D5810BB;
	Sun,  6 Dec 2026 15:16:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 71Z6X3jYVR9u; Sun,  6 Dec 2026 15:16:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0199181096
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570181;
	b=bmrvcsFOkYpdSumI9gAc1OZ2T9OAYJkFgcmj0mlhcU6LtijwH95Rp7m1brO8Pkt5SPnz
	 C9nL/oNvL3Alc4bYIZw/aRwvF5QhiTc9rIqo9Uzg8pUgZqrSz2T7597rRK4F0Wu43hfYY
	 LRfZKQiWX8o4MOUL3Hg0YBZGv5vRdkGr624TQEat4JbsS9+qmy1pHOnnePEUDgQmcIYYO
	 GZYgkgFTQiWW9u+FwX2DgVMZnL1mbJ7+9X3N7Mq3XjjZkXLkjqLK0aZ1QdTRz3rLHzwub
	 0glFPqbZ3MP/cRNCng3jxE9iC4L86v2XcumJTXWs8VlX5SRDJ4jujLeYOvRno8/h75w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2FMnxG/f+KA0ZlQ2HCSrUkxMjyv0oYVWYx9CWDS6ZtI=;
	b=gdI7v2kre8/P0KjgKZR19lteiEtTE9YGmN4yDmdJAAmQx0G+n+3ziiDSwxnIY1fH7o0H
	 SAvHrXCqsMGPAiSuUFjLO7g9etV94m6Qn8oW+llrZp7yr2LXlpRvd2p8H18urukfqhPre
	 KPdj6o6wrE75PdGJSdeXh+dMQL4llT37W6Jc0yulXDjTfR5ueWMgVsZoq8rDzx6DGrhR+
	 L37s5r0aPwKzDc6/uEDmWth4Cq8zHa4t36lp2Lek2QFBHrvpZ/EbAUqgve+RYUzTWKU9+
	 Z63bQx4dZXDuL6pNDR/h3lTMZdAXjy+fSDuugMUQhFBbpxPCdEVTi90O9Uqi4Qe46SA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570181;
	bh=2FMnxG/f+KA0ZlQ2HCSrUkxMjyv0oYVWYx9CWDS6ZtI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TJtPCuiHccHx8e9n4J4gXSthFBzX+4HX9PXwAbpbXYT99x0vndUPWim1hRLa4Q2YS
	 ffOKNkvZSxZcHYL+PpuNDV8PedYgHtB4McuMlx4Yw6dk9gmIJGP1rEfQhkch370w9q
	 KFPZGA9MgakQ45PjcdS5iDyXHsFoDsNydSkoV4YfDyHyov6G5KRT4TRxmbqzJOXw8I
	 7/reZFv0cVSW3FnVOdnH28MMw6Pmv5BUQQlzBjka4gHDFrZ11tY3a6L2HDziauZA68
	 1cLr/jNligcvx2pMfQXZbWus9pX1IjWgkAOKgPcYrmQjr4iP+apgeCaHnXgclf7D0Y
	 fzyxxh+vRORlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0199181096;
	Sun,  6 Dec 2026 15:16:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BBB52C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5CBF860698
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dEQoTCTUXaph for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CFCE60673
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NORG3s5K
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CFCE60673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyDx2ta9W41baDyEx6coZ; Sun, 06 Dec 2026 16:16:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570170; bh=nJ4NgdffobAVkMRzSAcqmtzEDloZzsjH+50zXXsGS/w=;
 h=From:To:Subject:Date:MIME-Version;
 b=NORG3s5KKQTruGs9B5mwB43QoJEjXcxoTwM5HszYte3TLwNx/Qm+y7pm9N22TTRha
 8ke//Rl0daUJ4zPkUnUq86VGJwdXiP7iV7wANREZG9HpdlJV+CSbmw5tgLAjShZsXu
 8/vxmmiDfQ4H2GGkosQk6BfTnmdOIZ8gGLDJLONI7HMy/wyOvEqz2r51F6ffdb7BHa
 5l1P2eaDnmh2A5OFQSRLlq41yi5lqwL9kyYD2SJs4j+7hQjMAQIKN3iEuaV2CdnpDv
 P2PlPYpgdOUymGZZwiyc6bD9nBnpAAKAT8dsTnwhTshHpUY8SgoAaii1BW1SsipHHu
 Fy751uh8wBvoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:06 +0100
Message-ID: <20261206151609.3167936-3-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 26/45] board/hp/9000: fix genimage.cfg.in coding
 style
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

 - use one space before and after '='

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/hp/9000/genimage.cfg.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/hp/9000/genimage.cfg.in b/board/hp/9000/genimage.cfg.in
index 5a59307552..468f0d5ea7 100644
--- a/board/hp/9000/genimage.cfg.in
+++ b/board/hp/9000/genimage.cfg.in
@@ -5,12 +5,12 @@ image disk.img {
 	}
 
 	partition boot {
-		partition-type= 0xF0
+		partition-type = 0xF0
 		size = 16M
 	}
 
 	partition root {
-		partition-type= 0x83
+		partition-type = 0x83
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
