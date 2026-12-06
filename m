Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F0D606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gk0ko72Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oCVAGQJZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5D8E6067B;
	Sun,  6 Dec 2026 15:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ebWeIPXcZb5e; Sun,  6 Dec 2026 15:11:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 158B96067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569880;
	b=iVATp2LZm+quzUFhaLE0fygqp4fVbS9g/SYs/g3eFisL2EI1g3fcdGwj+k6x/DIPRGt9
	 PgOQeiej4GAerDuYvCRuQdRwkW25ip/Q6tdfb5SY/Wc7dvp86N/2GRVCjkiXBm9EYLpD5
	 MPznIqM4AMmku+YlLb7yIn5DvO5/h4m5APSlvq01l0wdCgtrt1B5V5Xk5uVZ9GXrsvYgx
	 cpNa0Z9XV+/zW9wOAi0jpfOKqh3tSsFJFLYAhael2ZB2MRdZvJAT1Ko4rL0ydeXwYEyxT
	 YCVFN7iTrMskng8ZNaxmHDIUhLUGeKIxT8vV+J2ZgSzIpQWY47XIm0yyzWdRZ5CuVHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569880;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KYHxZKW575ZS6hu80NuxXiqTGAaKtAit41xprY5craw=;
	b=jAtKPWXg6WMJymeYtjB/dpd6/QjY0tqwafqv2KFzGxitEOxQv0I5+CsQdSi1ykneH2gY
	 jibs4ciIwRPj+pRC1sM2N/IMKrgS5ERLcuta0k2kJ5vT5zAyiaj76/Kw1G81+F3wVeIdM
	 pz/V8YRXWCATHxhqpXUblgGzqSXlbNUDNjIJCDD7nBZZuPCljTqqEaWaeqKYcbSUBZNWg
	 9PFjvWPnlbisSLAcd0shCVMhJqbVvR4j0uOTtkoatH17gjl6uR7ClqQWImu0e8PjoafMa
	 i7SXfPNuQy/pT+pX0nxihs/Dci6M5MAKoaEY/f0jrFIHtn6kjeGVNxRSg7Uo+6PvTCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569880;
	bh=KYHxZKW575ZS6hu80NuxXiqTGAaKtAit41xprY5craw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gk0ko72ZUMnOKVmCQ0i633j22WEA3E/CK27pPGmBaYQ5HjH4SgM231uYg+0r/mcop
	 iQOHZuR7RZJGRlPbauW5lhU5eXeA1E5MuEd64HbW2ZBLaHfT734T6gvbPlpgQotUap
	 4lalcw4RfwcTdkXJMJGxaX7HQ50KpE3h4osqGCQbZOp82sVtDFn8bBpGWTiXl7w2y/
	 t9QkBrEel/AV9MG/gjSTfs86KlHa8mbrY1N7P/JncjaGj6I4wSnDaATf+dlol+26V1
	 On80mCWjgCmF9cBH/VbOJlclk8Ci2ev6rSHKEB4dvFVP4XzbtlbLIg8g7eZfbFYdTT
	 ULFsChOYuLNYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 158B96067E;
	Sun,  6 Dec 2026 15:11:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CCCD92C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2F7B80F9E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HAnWUabtEK6c for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4E0580F7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oCVAGQJZ
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D4E0580F7B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtSx2qWqW41baDtSx6bW2; Sun, 06 Dec 2026 16:11:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569875; bh=k/z1oKm0a2MsIUlm8z79AGgOAXyCueeW2zsG9gFswPc=;
 h=From:To:Subject:Date:MIME-Version;
 b=oCVAGQJZg9Piphci3ouV5ppqeI6Jn4O2ovYQkfx9x/bGsjgWFeaOZRs/U5rUVFIn4
 InrwnjAsSUqLX2fFdaFiwdU7OqUhP3faddCjsFuC+sitxC6xp/O1lTspFtDM6PptIT
 0TewW0yn1C4PLCAUJ20tj2O1V3xrsNP8hYuVByGpeMSE/wCf/JmQbniHEF+SrcS57X
 T66p/yGXIeoSwDXU7eVHsSdz206vXIcuxAo0uPNEvU+4zEoIRkr0f9DnKg7Rtgaicn
 KtGDMkD+btUVjSUNh7MmmBGZ4yVWpKU58naOkiyvnUs+NTu4WqaQ3ucZzQtr/ab7W9
 eI9R4i1Xro5JA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:10:34 +0100
Message-ID: <20261206151114.2875348-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCgSwjYHETZxRv49L9qys+I/BWfZeZRrGDupI5B30EP1o1Q1to0gzgJh9Fwli82dUrXWo507XsnRkvMy6Fj2kBRBjKPyKCD413MjqpT+ZCjcjEvguqw6
 ejqzMfeJp2L/qSGqgSdyssGlmvaphTJVlv+ytGHFwZS04MWIfWB/i7h4JSoh/9mZTEuviK4TsCkf07X8gJWMc+DIVRDUo3GoE2vD8+gxOfUbKqT4GCj8iFM1
 DWll8oq1+dNJoK+I+WW5mwENt2DY4rxCSpZD+T91/iWtCzXQrMYsn6qKBFy5cSUjfDkmmwgfvr2zthC/SZXrBOUGZnqAtzJf5IPvjkcHZQparHb9CmIcgGIF
 SNz6NV1EeO7UjCdYg0PKBxdBmKf3SKnHh1wtcIkXEa23PI6sjfaUrKuz2hv0DfAz9ks0H0xN/cBQ9DSThb+CnQJiyuEmpLWV5KO71KsAeWRTb053qiafWGnc
 VCUsHwpEB/8LlWPeTN7YdhUHMNxjpIAJfqupj+eMUwDpHxSnMkDTN/KtYzNhqbYBFDOIaTtqmFvIJl/mhWe2NzSGrbKUdedN6/zZodu/b3imxmEFFlm7SFsd
 Rnl0YzGF7MuawUhmbHIY0gTWgAD0rN8x/6TY9vjy9BxAt1fB1myLuv/4PNiviU1U699OTDClYHUmQXlXwLhaGIHPItt8rs6ear9tSUhnkmF7beCe8VzY/4lJ
 +y6hALSyMIPJloFu+iYLAz2Ke+MbX7eshwCLSbZXgYkXQtm4Ut+2is3q8RTpEV9ao1SViYhy/pJEabDm7QMf+FOz/67CMgce14xeqTakcJ0kyW5V6ausNpQ+
 v7GQRvfVfCx9zOwvw2GEVeIdadD70WKrJuBqAPsuCOB2XCgvP+QuLE9vR9VkSOhBxHdoIMbw3LOFT0w0b4DIVUNDdYklXgh9wn8hezNS+BS7w9F94KPp/pjw
 0dySX9SfsxvZoSUCjLwkHb5HvpC3z3nNrz6Tq5jUe+qilc78DFKlzIzrVjyy9G5FbiKfycwS1RVDN7pvvTiLFBNU1ik20SgAiRqvnqoX4phZJ1fSYgcv4VhI
 LYpHRT+ySfLNi7mvOvENOJXQuT1bW2wNHHQijtOxF1MJK4wUWe4HNHDoYAYljJQhZ0BJ0HqsojgodXJxwOj5TW2JbO9BlCYyJNe4HkMTI0/j5Od6VHHhaMiU
Subject: [Buildroot] [PATCH 06/45] support/testing: test_grub: use IEC units
 in genimage-aarch64-efi.cfg comments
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
 support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg b/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
index b7d3641f80..5d6b095c12 100644
--- a/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
+++ b/support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg
@@ -9,7 +9,7 @@ image efi-part.vfat {
 		}
 	}
 
-	size = 16352K # 16MB - 32KB
+	size = 16352K # 16MiB - 32KiB
 }
 
 image disk.img {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
