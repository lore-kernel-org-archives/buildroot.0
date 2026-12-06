Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B64B606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VMwXLxBS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eTjVKFQI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A66C60613;
	Sun,  6 Dec 2026 15:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZjJzrpQ1GgB6; Sun,  6 Dec 2026 15:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E70C6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569900;
	b=QCAvRUvyZnpnoPHH8ugzEPYNzk4yzyM+e6uNODXYfe0LhKOqLHgBEhhbUM0FIxwjpVtg
	 yXHgOtGbRhxSas7jDdtNJDKypXWa4fegQW52JvT5fHVBY3huSq3HyINvRqTHKoM7EkuMe
	 ZNMoYyqUcHJEZG5RlCLfWvIIzLE6GH4XpbunIQUpBAwWlVB9Srzx4IZHFpR4IENiQhYLw
	 7doGNd5zOMWNHrg89HOkGyX9o/Jo0SsPUx4GhBX37KOT3ZTLOTbOv8i4YIwvUme0h8ojR
	 mxIHfg7PMPhm4KkhOItGXVmsRDqo+TJEzE1NGxBRea6kVxQwbdw2bWEJQ89KB9LIpWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LIAHdSsu7wKy2eSoW3HKuFZYA5Bnj5k6uIsRIBmKphk=;
	b=mrqvJoDD431VqkrWryGBCtOcXB/8dK9eOj0pYwto+IcE7SOsKx/Ux0uTJtydm5DfPLqS
	 cyGCM70lzbKXwNZO/LrJeUR3m84cw2b19pJyoqAYcB0+PqYavDytrZ53kAcQltxPRZsBc
	 GcwzgewdscsRLqkqdSm7qF7A+MPt7Rpc8hVp9atjUysrpjlt1jN2CTAIBnryxJEgqeine
	 fJ/HlXBtCvEBUDcCJEHqaBPWbvZQ724vI9DvBBRGBh7C9fzyzhh3yPVg9dg85gKlggG0A
	 qUjsmEsnzpxtAoQcxUCIGIDeN/JF0KohgLaZIak1rkfO8GXthQId9ZBoZi5E++Kw2AA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569900;
	bh=LIAHdSsu7wKy2eSoW3HKuFZYA5Bnj5k6uIsRIBmKphk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VMwXLxBSPdjM8dwoz1n9Ao35FeTZjAJjZM+G4VfiZ46259dIxhiIJ0tk9dVW1wxwv
	 Mck9WPPSFCm26Otkhjgeu99dsrJMEqdJURlU4RTatXKtWbVss9ey4qlvYwkX3OXHsC
	 KImu1EaWwXn0WX904kVM9BLd/TyqHWAohX4zHCO7mKD5ABQLX4t3lf69gkpv7RhkgU
	 AQg36ng6+L5h2u10bs8SQhLrDRb0MJ40UmGGEHof8KzT2BiCMcojMS+kj7TD6ptPSN
	 pv4/Wd7Qd3D1LGRDcQhDW0WpcqEGWHJuxf9jMzUK/vOsr5XQNBffR4JgLe6lgUhDp9
	 DgJrm5bKWKEJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E70C6061C;
	Sun,  6 Dec 2026 15:11:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EFFFB2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D6770406B0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dCL0jOpBlZy9 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E00CF40595
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eTjVKFQI
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E00CF40595
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtpx2qliW41baDtpx6bcW; Sun, 06 Dec 2026 16:11:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569897; bh=P9ldqzAzC+GXnLwDbB/A8Ea76zwIYPBNNozoeYUe3pA=;
 h=From:To:Subject:Date:MIME-Version;
 b=eTjVKFQI1dleZYcULRY7GVQ459VEyLlBTCePom92yvE08WNagXBkLKotxWVnUVVow
 F1Ye0cT2VQFZLEMbd4rwCcDQKmYK/BxdcUtheZHbD8qZydJEqoBMGnZEEODM++mgkP
 75Kps0yIvvkzlz5Pji9v6TpmN56in+i6B8G+6XaKFl2zlqLdln24ZOd6x3VIijOquG
 qFAPgExU62j9S5WIoIA1M5qlPQni8uqwkZzU5Rw1p4VHLljXj42EermOhYtLtdr4G8
 5oXMbvGM7AWNcmlfbnh3kmO06shwZ9I4qwvf/DDVxwMBLO2BXQC6tgqi0e3NkXsPsR
 mXwIi7wMPWI4w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:11:36 +0100
Message-ID: <20261206151136.2901236-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDSM03iaZn7+zZVQ5Tdb1kLhvDQgzxyq7Qz0dbVUNTh4p71Xm5z1JBaAmuU6ZMKDo8NCXWbqR1LUBGdJ5aCuHQaQKr//XJt3PS/SgsXGxUlMPsuP/Wau
 G0/UTHiLXYzAvo+Ag4d4pipOlxzb/UXotb4NACThh9yuOTdZUjMFF/F5x/jx4RqlTY3Jkm1ZJFOnbKVKYg3TLJpmhtqtE8i06B8rMQq175W4SOULw2hcd9BH
 vSr+6HgLGANc7uepBn+ucvyCyG6iJ8RSJlGLW7qnxgECzs4hCWYlk7UqWtQBMJg3hxNU8cvDZPjQlS6lD08/1sBbDiz6sk+6QXFbcshLE9J+ETxTROWxfjkq
 3PU2Z0nktSpb2D/T8bTwB1m2U7TuLD4EkYg4z3GywmPmcfGhmryHQ/AssgVWr6m4t9Mch+LRSJTMouFRN+S8pg/foe5H8af+d5rkFTr+NlSvtVOZWZvMc/2S
 w27cyxZBBIQ85S327aEfxipk+PwMeulJkh9NU3evXOgcHo/vDyvMtsrSSyEdo0p+/0bcSkilDSinf7tYvkvoSpqcZlqwBOQt5uFKlD0o4fj2t/Mi8pTeykQd
 UXX7Hw/ONWUk8uxvWiSnOq1BaqQUqM/7kGFKH1vTs66wOaL1vG1ulXqB2mIXKd7dnvxkVdOqkgQsz4lguU5s80v/0mjZ1HlSFPTam2wxrzleqHR5NSDoRk10
 cUfFfXO7dpDSNyZkY21DXrFD8z/vC7joD4gY2tUKGkiDimI8iNfox0MkrtJysa75UWB/RG7yAlxXqOpKPPVuG5upuda0QmvA3z8dvjU27hm5KtjzBAImLsc8
 YZgkB4qUxAG28mkPpFNR0bEkCym850e+6COVB9MijbBinwrZcf17KEmnc8vPkrA4v9F8I65mizTAwmIaLWPIil4XbQdd+1Ra9wILiVqcWeaQ02rGzx8+kQRq
 TT26eGsQnD/2fV8k/worc5YLZx1k9+7UqL4X9fRRHpgtlEUXju+KNqoZCwvFILaCfZMnu5JJFwDwRbHjREBFmV0sfZ9xsudAIayS3MLhU0+Wcs3Kc0Uz1F9P
 KQjBtq7/JxNxLFTa2gSqOHkOjV2mZJeI9kN1udP4bOs0fJ7b62B4wDe52Din/V/jqQTuo39olaTfXNLUfsqwW+qIr7PmVxMfRaprpdk/3DScSwIKRqruX9PP
Subject: [Buildroot] [PATCH 09/45] board/bananapi/bananapi-m2-ultra: use IEC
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
 board/bananapi/bananapi-m2-ultra/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/bananapi/bananapi-m2-ultra/genimage.cfg b/board/bananapi/bananapi-m2-ultra/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/bananapi/bananapi-m2-ultra/genimage.cfg
+++ b/board/bananapi/bananapi-m2-ultra/genimage.cfg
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
