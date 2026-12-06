Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3247D606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NodUrnOx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kRKXmhZN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0356A8100F;
	Sun,  6 Dec 2026 15:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BeEvyNksNSDB; Sun,  6 Dec 2026 15:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CF8180F97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570341;
	b=EWfTLjheSZ1oDW9S8Z+6a8hXgg3L/r7OyBBcXE1M7UGH/TC3pjmcNwxU0HP3Z7SYL0x0
	 GG4qB61YsGKY7nMD0v2dFXBSPfa4qkhUm/62SBBZMh3eZBkuWMejYB3D/asUZFjGh15u4
	 1TPMk2Hsr53W/H/o7NUiYgsGpEXOkTucIO4P9Zr2J//5u9zJwiQr+tk62kTqCjlmb51nN
	 tFFl+6EsB9EKmu/TZeQyZbiyBTkjczOoDcQFtR6w58tx4pgVDVEJoxdNw4q74UQJ9op0X
	 9RWi21J2Qah6xkJcl4kB79oOYbXwS0WzUU1VvTzUKgbIHehAsBspn4J0kn9zVHFuBig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=CJLSn6JU4nSO9tCdM8mZ1YwsdrqcLlpKwEOv+OLVlos=;
	b=ll8dTTY6tIZw8WaLFfzaMYhti5Pj5ch/wsQoH9F6645/CWuivI8+ETkp0ceVPnR4zEoU
	 4xmCZ/XH4gsJuJsbHTKxOEePxdeQj304YqwkLBdz3fdP1mlQs/JAx/KzRMvQcOeB5p4qF
	 2VL04yDJIa4okjIda4Kz7CW/Z6cyoQrVu01tq2CMKBM66GDbT9i06wptgofE0mjQjN1Go
	 10kvP53jPQDuLWzhTJNm7SSNS3Otr37vm4yxcUreEWjoBz4aMmPjHf89LilsdIwNsMgy8
	 hPy0xh/v4imuSVlQ/AAAhbIxrLecQuEWyvlZNzh5XFMRq9J2+3VCbGOUp1Hxx/uPLtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kRKXmhZN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570341;
	bh=CJLSn6JU4nSO9tCdM8mZ1YwsdrqcLlpKwEOv+OLVlos=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=NodUrnOx8AR7Xh0ryr2NbJJKZ3KLqzvmx7qOqrJWtSbO2PcrXHYtFL6mfxlFJX8Ob
	 pfb4MVCr00fkbRdDNKYDcG6uyZarFNkE9WTKhtPjU2q/kFH/QcXY+UBcrSfskL7tha
	 zTsuoHC8VmaTDARNYPsNEYpCiqynX0bB8zinfqqBoXc4jQhAl4XZ1QXWFCkzLbUjOZ
	 YZt6pKYqUd55BZVrbEKlXzyWNbtqsGLpOcggsGhHcuPJ9kEDJIgeV4TSbe0KauSaNT
	 YZ9bZZbqaufMYNRgZVK5iQb1BmYckV3byydmm0K/iT3JY4KD7774/HBkNYNnkb0Mie
	 DZQsMd1Ecsy4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CF8180F97;
	Sun,  6 Dec 2026 15:19:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 767B076B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 743C780F97
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AkekUkllwNUA for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9830B80F8D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kRKXmhZN
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9830B80F8D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:59 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE0wxucV3mE5TaE0wxh95T; Sun, 06 Dec 2026 16:18:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570339; bh=yu40uzzFYSSHD6PeWj5dH7Wol0TqLmf+dZmt97cNeyg=;
 h=From:To:Subject:Date:MIME-Version;
 b=kRKXmhZN2ewfp5UJ2dbL7DIKDC1LP+g7W7KI3OdXVcgy7gAkuFDToIYl7m+5kA7Qk
 y9W4nZOySrDfE/0CzaRsQBuP1dOQdDxD4pfUjLlQe7wf9ruaynQv6W/rAF+F6jRmzz
 2xRvuki8Sil0iOkjln6ch0sUNHRDs+19xVsYn3fMVVaPnGUN1kns8SCXzfBl8myJM8
 bjMkGO+FtDg1c0UKEspYzX/1BdX2mNHt+Jxh0Q9nu834bvOkwrJAkW2ZmVrPSXATqB
 KtJCCcWVb1pIoWGTqLUxd/ep5t8Y5eV9KRhPjLgHjSZjrmLbsxtmMyfcfiFpnYcoaU
 QxtPWES8ekhkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:18:54 +0100
Message-ID: <20261206151858.3237880-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNytYqQIg1+USyXY62kCaRFGY89aupAzLn1xDfv53qhT8Ko9UWWoQeoC9CTBkbq5QVmrboF5ZN5toFTTfrmGuK+a/mBlEMPyGapB5juKI8r/rq7jIL9B
 rojcsh/ayGqu8d5kqwHS+0dTUqAkMsZK7Lz8mXLpScEToNPxlXeHzmuYlRK6bf5/EkXI/eF8UkD4LDR27UFqh7Dd8sCjEjfjQ0VaMncJa8fA5P2i2ZfB6xBg
 KeKQZD6FlRsTerDhMZf+7N2IrNgmd5+XM+O0X+cjVBJhzQzMnpKd9U6t0jrCLy0ayfg6XqAJIu5zBu9e6pSpMYuccvHc5vAVTuKJHUvvvinnav5nlzMiCNXq
 PXBUp5FcDuesvR3MmHM6E8uMNQC8Gpt4e/Go6bwEKYAc5/KFWnF7Y9l/eCVoVrh+5PnyXSkSvnidOuaAFJmZl2y5jEp9j9XalyWHXIoD8HZivDemdQacz4LU
 tWC5IlYGlpSdZiT9Ox5vZH3G0LxLT+zT0deAI91oeh0JzCJ6yf7XyDB7lCPtX5FgiA+VJ/nVxBSymQrlHFUMuVgF0GxCk8WfAFShC8AsSayv58ArCm7Bhy7g
 +hAq7QXDrshtCoke0mc9MJVHwvNd6Snv7Xd10gAJbCqvki4h2BEylDkD9zNLK9dF3INM0tz+2L8f0QRSdCczb/eqKXDvUcZwyzqUrQeJuB9oZ2toCEhJITVZ
 R2ctmMjGk427tLJPNbvT3ymX3pBT9B5xTcPJwRb4rMdBHykQO+raYB8tukEBZi5Gi/pGtz/DSnnOxCnEX2h1hHmovLzyfDGin+u8J7Wyq8ILvQ7N1mlrcQf5
 WKL+bPmJrBlwgVDTx48Klq3QlpYLAiQwEk80opCt2iqzDeTjHmjMCyx1DKnttn+iCmMscHR16gqysv+5lJ82fqbrLM/qcRhQrfAk/9EO7d25MJuvzHNrrGdj
 TZA8fbQIhdoGuF+fqgpA6vOzvk5TVzKfYWuGWH8Ouk35ywMI9/rVy4RlZ9JErRt/wQdD4KNibjY9S2Ifa4zcXWzJJse5ztlqqXAI/y5YM56mQx/XolbwbsYm
 aGHlR1QlUZs5o9b38/LbyqMCCwNMVb4aRDiEYmB9vX6WgJYi0KjrA9fpffZK0sDQjvQXVlw7P23WykXUlhilNH+9+N6jUfn4Ao2UC7hm0MVXqPI7rPNHIZxb
Subject: [Buildroot] [PATCH 40/45]
 board/stmicroelectronics/common/stm32mp1xx: set partition-type-uuid in
 genimage.cfg.template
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
 .../common/stm32mp1xx/genimage.cfg.template                   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/board/stmicroelectronics/common/stm32mp1xx/genimage.cfg.template b/board/stmicroelectronics/common/stm32mp1xx/genimage.cfg.template
index c2affd98ea..0c9c9d8038 100644
--- a/board/stmicroelectronics/common/stm32mp1xx/genimage.cfg.template
+++ b/board/stmicroelectronics/common/stm32mp1xx/genimage.cfg.template
@@ -5,19 +5,23 @@ image sdcard.img {
 
 	partition fsbl1 {
 		image = "%ATFBIN%"
+		partition-type-uuid = linux
 	}
 
 	partition fsbl2 {
 		image = "%ATFBIN%"
+		partition-type-uuid = linux
 	}
 
 	partition fip {
 		image = "fip.bin"
+		partition-type-uuid = linux
 		size = 2M
 	}
 
 	partition rootfs {
 		image = "rootfs.ext4"
+		partition-type-uuid = linux
 		bootable = "yes"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
