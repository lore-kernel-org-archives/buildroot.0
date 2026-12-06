Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D860606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jHS4Af8U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=izbXyB1N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B78D60698;
	Sun,  6 Dec 2026 15:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xMiPA0hpRGdR; Sun,  6 Dec 2026 15:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CC26605EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570174;
	b=WllZEmyRELbi9DEMMapvR7MqbT1J/28IwLk6Rpib0hWsazyk9qFpuIZ6xFGRkNERQycW
	 BU6EFjEJlohcGexGGFIeIiW40jZ68bziUgDzzd+TObmcD7VUDnCV6xPwD84E2o/2qow0U
	 VI3E9ha4G0a4DZYSdmokTVD0Nn8Q2sCG1c+Z4lXTNUs3xbaTXk9GmGD+Atl1HuKPSkczF
	 VvSUtzJPk99Ds2wmIUw2bfEKcP59CcNrlgkYw31gK7xLMUintsyQAY5ZpucVq4lvZhGA2
	 pukemvVe55/VHfbksHAZegwURuTC1n7gqAuDS1TmaEG2tx24xkcVaH+j837qa0s+9nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nXAZYhqISnNPO5zBn2OEWFHENTdA/532/lqiwArWL3s=;
	b=LIV58yFMBx7dgjHBxY4Z7q8xa9WwD8JqlL/Su7R2yS5hW0mIuVc65Q2Org68JBihQQDU
	 Sv1zsaS3EUx+FPl6IybXRd9+EeFXpkfAmABbwpu5GdBVEV7mcyTCaPdRPoiwS5NoH8Utq
	 7KG22HABz1VPz5hNCpJJHcwYvd45Fk42KwpoEhvmS9jDe5ybL/ikpcvhbQ20PEIvz513W
	 tC6dt/5zUicyEtzydYLJgFngwX3V+HorVZmpiT8TvYLzhbEIR3hgmW6lUd5/y33qbgZQI
	 uwUUpJf6S1iZjrleyb5PQH94NXyz4yiP5cyjulxBeAMysfW9RAwmX7UnDHPk8x9ynJQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570174;
	bh=nXAZYhqISnNPO5zBn2OEWFHENTdA/532/lqiwArWL3s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jHS4Af8UL6YfYSdpzNF9A/wrZnU4Mk0atSqS4JUbAHhY2hGYtPOGp3+TsN06C62vr
	 SvU3H9Yn4RimcklSTzmcIUcZ1HdlZk/Ysju0HFdeDQuBj/mavC411nCai9tE96fXvx
	 AnJd5TMRnIBCkWRPvXrdHWfX/81UY8NFoASyJfhk9ZspeZYk/7MVUge61I2vyn3wsk
	 1su9zb8eSfRoC6z3qLukWGrQXRUKEH0fwo5BLuvQ5BeCcbSJMnb2n1CIQweN39P7pK
	 wZDvjJDAyV+IAzPbe0xKZ40BJIrM1EbF2wg4YMiIM/YtEKvNeIcY5rw84b78AA2TfU
	 x86BRFenB2Fow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CC26605EC;
	Sun,  6 Dec 2026 15:16:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 43B242C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 35E528105C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F4rXoHA_XTjv for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DD728103B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=izbXyB1N
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5DD728103B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyDx2ta9W41baDyDx6co3; Sun, 06 Dec 2026 16:16:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570170; bh=kVbcIESG2v2CEUtyJnG7KCyHC0cY4R4eSFnewGx2LR4=;
 h=From:To:Subject:Date:MIME-Version;
 b=izbXyB1NhnW012tr5LLMcNg0afW0Z8ZgJ9WjgLZ73t3V4FYPjDpOXKE983N/v0qFe
 ds+1qrCQwH5YSojuS+3WUm+xfRWc1rpERV/q4eCX8Y+MHZclr7vZ29nNFG+b40MZz3
 N2eNnlUr9nUzF/kRozYSD/s+HMlTSpeojm1w1Oc8f2X3gE2D6Gls90kOqe9lbCU0J6
 Hk4bYpq+p0yNARyaPdy7tL6N8MUcyuBTXhJtgJDN4t1VX0mrzBkiNNAbkc+YNE+CHT
 Jmit6jALp9frjRmPk7oF8wa/wkxDWdEHigzYQ0ri/i8W8zNoV6lz5FSmMaBpsuNRVE
 qAY/gW2kPdoyQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:05 +0100
Message-ID: <20261206151609.3167936-2-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 25/45] board/hardkernel/odroidc2: use IEC units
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
 board/hardkernel/odroidc2/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/hardkernel/odroidc2/genimage.cfg b/board/hardkernel/odroidc2/genimage.cfg
index f31867a591..4187ded160 100644
--- a/board/hardkernel/odroidc2/genimage.cfg
+++ b/board/hardkernel/odroidc2/genimage.cfg
@@ -24,7 +24,7 @@ image sdcard.img {
 	partition u-boot {
 		in-partition-table = "no"
 		image = "uboot-odc2.img"
-		offset = 49664 # 48KB + 512B
+		offset = 49664 # 48KiB + 512B
 	}
 
 	partition boot {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
