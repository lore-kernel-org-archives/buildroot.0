Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37847606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ux3p9Jju;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PbcUCjGW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15BF66067B;
	Sun,  6 Dec 2026 15:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v6UDse-OT1ID; Sun,  6 Dec 2026 15:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 476F66067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570177;
	b=p4FDTnn/SOrkwpuNbaFfWH1yuUkS6xYKnofM58CZ1j9/8fUIz8MsADiDqVCTKiJX8hH7
	 t9eQB3YqBLJ9qgnK3cWxmPcSP2Iobvk3zW9uoHznvaGFpDyjWNPmb7Hjiwq2fHGVO4Dey
	 PKalAGvaiIsXx5sPjeJpntR5wYwVuiG4VI8Swt7515Z7CVw/RfLIyhxtMslbXW6CSGdKs
	 f7LerdE+LqKgcgh5hRov7dfPQKcm03Kzgo2/b85RWPbP08nsASlj233yb1+IxRZBWd67R
	 lem0z0i2TZbDV8yr403q+DbmIb44fAaAvmu/VC89w1viDpHNaeuxSq9EKrtDUNbWJFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570177;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bQZwYDDYsdAzaHPVkwhijyivM/UG8fsHogpxfhB29ok=;
	b=FruleLbgzxDpFz2+S/gRGrNabQSLwEiuH6zseeiCgNYsRjfQMhjxPltHP40mvH9J8Cvd
	 uyB78R6mwLdgfWEegIFlJSn3CB6iA6n//8rApRv4ZedRY7OgZlCcm4sCvUD3Zm+s/XcR/
	 6L71TLYl9lJ+YmrwOos2UnnDjFXaYZ9FkFOupV8jg3aBzGlnwkjTwriQjiFyHuQKfouW1
	 C+5u+8oFuPpaxkW8JVHcezhfmD2DGcVj7ohJH4jw2ssD8Z6l/tyg2R/VqA5z4AjnGihUq
	 In2UCEn2CTCR6Xauk7wM1/UUzy3dFXqwissQZ1tbZjmKqHZBkgTqqbHOP6DNU5cSmuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570177;
	bh=bQZwYDDYsdAzaHPVkwhijyivM/UG8fsHogpxfhB29ok=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ux3p9JjurxRleHCi1sjGADKdiNB0cczTjT0uUGWD4RjGsIBueIpQZadiPzL250mIM
	 6ab0pVb4ah5nKnyBA/xH77xfnYraNJAiTaxYaV3Q7oecvOtVNkSTnYnHzLmUenG/zr
	 ZdmDCuNezm7MYAYwkJazivt/9r7V2FA1aRphfvwBQA9rqAe4QmomtEICXqigNc3zAP
	 qS4wFT6f2c722siYARPbxzsWXtg1zKLODxpEb6n4PThKsy7KgxJv1qXkJiKOXI3itJ
	 KprCokuEa2FSMlx37Hvnoqkn/3XSP0XkzsRxMb4YLaZBR1exsUAhRXoDalCpqhw8Aa
	 6OsN3Zj97MrEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 476F66067E;
	Sun,  6 Dec 2026 15:16:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8253676B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 742CD8105C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ErlknCZjJsy6 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D7A38103B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PbcUCjGW
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9D7A38103B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:11 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyDx2ta9W41baDyEx6cpb; Sun, 06 Dec 2026 16:16:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570171; bh=lXki3OiPFMPIGH6h/MTnpy19i7szSlspe4P0RINpuKw=;
 h=From:To:Subject:Date:MIME-Version;
 b=PbcUCjGWl+QEsO8kYKJpiKV3Xv0kk06Ag/Fzpv2luN6elOjsVHzQ6qSxqrs/Aan8A
 6Czy4gXjMHPLSvaHbHtKTyq+vrm9+hSVQUVFlOvmzB2gJgVwX79ZAs0JVJDtcjkcvM
 Q1ApD8/1ILJOIZxwNlrnbTgRZ01M0JyVtYNSjl9cIooiJb0TmFf9WqThKMpWJH7sCk
 XB54HiiEa9fMLOOyK5GVjrs4CkR7rHTGXJtYjGRS/7HYRcG1ADMZ6jIVK7MBV4gjun
 1G7kQFphCBM36lh/UsLcy7IreKplkN9zqBPxa7y1k6gTyEwLBHgqhojgsGyAIn8X7L
 vKUzUxvocnvRQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:08 +0100
Message-ID: <20261206151609.3167936-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151609.3167936-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151609.3167936-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEfQaTwLtWEWgqkZwwQiUrrK7bxDyriGr9RVYk6EJIa2AtjjU1i9vfSot7eTrkJqwV5/EP+y710eTt1WyGGCYf3414AHONdAp2wxwqyAORzV2FLm6IZC
 BBziMSmYUnqU3tHsTL2N8qvKKPvkMw7+pRAgd1KwchDoCTwU4eCkO0Nj2yVu5//I4TMxuoZruskGv9DtCE9y6UTGHFPpWXShlS90cF9Awb2uK91K0UwolAXd
 /FyAjfJqU2+JQRWO3R+CVSxkoks1dNIp8rgLqfx1enQSCQivd36FA4ImMP2lLc8p4nJ5S0yMeCgi98u4NETO4+KVe0Y+SQp1VhfWTePXsLrO6CgZ5uo1PPIi
 o6q4jJeaw9tkLKo+gCEwK0zBisqs81uuZ45e6VUdv/c/8A95i3owXXl9Uy66Ir2dhwXc5kMV70bCucDXcqJ+nHS7COn+JPiFcf5F2egs8aMvKmBtTzr6AcYM
 BEknkxNGk1e7K3rbuScsNl98XJAsmAIJgoHe+XPaSzbB68rK90ktDoTT4cNYRsQc4SNJRLyjZ0+vSGCc7l/huYwaRU+UCSKtgpVq2x4PVmIJhnc2QQX4FYPM
 iYMMrpOujWslr/Eme8ZzCjxGWiQc+0E0xDmA7enr56mhrXUxYrdLOsFSIB0d542Fyn2L8U0Z8UqvJbmAALGM/OnrJDJf92XOBWG/a26rmMKSKvCDHDkEoTQr
 dV1wyQqsq7/HvD6z3cvPI/PGBS0zQZMZEeyOY+4WPvQvJOOyBYetyFZSsxLtHtzHFAmCgw/CoekL6GMosldfv9GIsAtGYt5r2UnENIpIErNhIGI+zydExHYQ
 i6aWeP09jPpCPENMjAiMdFkxV7CzlJbbpHbDfE3FWRc+3rnmdU7QvIyLBp9pbI2+TlE2D9aUga3aLoM1imhmkKy/ogwGrk69PHJ+xWBfOur2pTiOt3yewyL2
 QbPv9L/TTnAy+J7UURL6P9HPYUT8fmWdVQ3HpgvdtVszDb3HjwC4EPlXg4ELWib0G0SKmeUR/3mopilOm0+zqzDXaE9upqrJi20zHSqAdGrPAnv3KGVmOiYH
 2garJ3XUqRxmpoi3T6cSVEU0A5Y+D6r6Zsa1Q1SFWvfysXgzNZUZwAg21SW5lHqt4NNfFVNfNYE7FzpqIqlmAc42OLXegv4TeukSUcW7gPYoJNKGr0CFjBCt
Subject: [Buildroot] [PATCH 28/45] board/mangopi/mq1rdw2: use IEC units in
 genimage.cfg comments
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
 board/mangopi/mq1rdw2/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/mangopi/mq1rdw2/genimage.cfg b/board/mangopi/mq1rdw2/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/mangopi/mq1rdw2/genimage.cfg
+++ b/board/mangopi/mq1rdw2/genimage.cfg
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
