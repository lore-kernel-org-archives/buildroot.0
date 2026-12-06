Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213CA606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ELCOyZAH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gbDKMJsF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E86F960698;
	Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7MBsGNb7Nn57; Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D9CE6064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570109;
	b=ZnWxXm8gcBB+H9iPN26htb67imPIG3Z5wUOIoTLPMbs+xEl3R7r8xyeIGJmcCzEDFjf6
	 Bp4B9XjTvkZQXZjU2T/K2wNuUO5s1c+p+zBjUh+Pa8GHvPnWz6IhWJaPUSTzHCytP0e+t
	 jhdCxCQvBYGnvz4Yo3DsXwxrfij0DCKFjmIVS96r9pNwTiMktf4XXW8Ngz69USo6hlJEn
	 A68s4d0iiNMr9u4nL6FXr1GKPKmCmGZJVtRj21H3AVVfzZLlTTHoZaA/0iU/uqjoMEzzP
	 u0Idw+v0uPxJnkgRt7kkGL/KbC5FvqJb61NwxAhloLhMCvjhxxPs1GYD/h+Rx3IiwAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570109;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ElVNLUhyO2dfkZeeiDSvujvZnWbCvwC5YKN25aTHUlw=;
	b=fqPMC87DBwM+TEVnQFDXDOOIBBk9bMhDJxbqV5U9vnoUaxgGnFdtH2lHPXH4cKr7Sp9D
	 wGUkW+uoghyuoHNPKdG4NIcmoM/2qSpYndN51nbeL9Pg1zj1Nn9M1Ai/h3echOYS3rrE7
	 0/EBKN6gn0J5r5r+EUDHa5xycXP8bjs8d9BiPA2iU6kTs2EPRZqCZL3CGBfMKUvyGS6Bn
	 scZl46YgDa0jKNAOFW1io4YRXyHjQS65okc/1CXTYeGZFwhGIV2dy8cAS/lxp4iK9AVAb
	 F1hLxLHwWBYbb/xIQYhacTbnyME9Sbopssx0kLxyJc5lIVkQVF5FPrSzTXmROEjTKVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570109;
	bh=ElVNLUhyO2dfkZeeiDSvujvZnWbCvwC5YKN25aTHUlw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ELCOyZAHAnhCK6xhUJCtk93QNdhb4yXO8LLmtmUolCVFyNCEoeT9hu74a0JDvhlYW
	 KlBtV+FCKTvFcnccDllrSybRain3K+JrRONgtgt6xP2e1hNIq0pSQUifBEXPwudHoW
	 OOewcSJauCRilgTrnCJODV2Gl5Y/Q/rC7ao7+WgY+RXwp1+QdM4f3T9OcWfb6e/scw
	 7+eMdINj67VaJATa9hW3TTdiMPfEPruejJ/m1k8v+oiIDk2blyPCbdEJfCX7uTAHaY
	 u9wTBe5wzFwOLSPOiw2s0RTUyr2jNavK8BXg7I/kbZYP206RTl34V1xizK9icMY5cy
	 6WBjh/tPWYrJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D9CE6064A;
	Sun,  6 Dec 2026 15:15:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E868E2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD2F9400D7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o6CZ0NmIJZMA for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EDFD540024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gbDKMJsF
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EDFD540024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxAx2suhW41baDxAx6cV9; Sun, 06 Dec 2026 16:15:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570104; bh=p5YD9lSuHbk28mGR15WTkKC1ST00ohaA/qKNYoZxX88=;
 h=From:To:Subject:Date:MIME-Version;
 b=gbDKMJsFJBc1ZHo7hdXtx+B0OL6FivljNe2RcLCCEHgM68eOlhTf22YCa8LyNLRXR
 SYTXNxMsAFgJfrbVD9WYrgMIDQyd712aS5udpD9lAAS+vWp6d7F+KyaKK2E3E9s6Zs
 gaZeucYXWvmQh8EjaYvVlA1MPEzmoBiuqT4e/Ea+/QhN482cALrRtBx9WKjgCTCu/k
 QDUOHxlGMQHO8+5PtNrU31TIWWGZBQK8IBaqR5CmcBBppE8g+bgEWrNdBilEk7KF61
 dk2WVEDVThZmTLprzQKVTPQWFccuaAMbRkoeHXmDoGt0kH2INCPQMDNB0DgXNYFhQH
 uwyiyxXTVYuug==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:00 +0100
Message-ID: <20261206151504.3109499-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHpNEK/TECjfK0v0y7SfUDFobptvFkTeaYQxS3HPL1Qi+QYzliCa1G8sDZpQQt6Mn/NLsEopov6ybgTjToW6y038uKlMbnDdKTkl8GneQukXBXs8pU8F
 C4VSgq1TsS5yqKIO2wMrkuMAY4uLiGFfFQQ/z8/rmIELWHfrl4k29Tnq/m61puWAgwdzfAxS4iztUiWV71x9/6CAee3t0bq3kiRkoBoeEmMrl8ABlPyVZ7U2
 Pm0qeokzXBJcw3qMs3gfxBzwizdVIjxf7IbSXS1diabA4hRDCHDeuu3PzYspFAsY9VlZrA5AXqMjG7zp7tLclaYYxcroZfRzTFrJCVixriXAfwbrtI+8yLnn
 9CkKmkHSVpgz6B4j+eWzriXSIUnWrp4SRkB80ae89giXSUb4vBlnfwLhoGKPhrASEartjvE7lwlgoFKY0NyYNqGaaobwKCpir3G039Kqv2suP5ejj1KGz1iK
 /DP8u00r1Q4iRigH9SEwyb94CrBLiqkWXz/Bwzz7YnbDd4Ourv3R6kPiVYKmglJ570XjXpWSg4KVQfjbckBqzstttKnV3WcHrAk7QFXuyQy+xlRPxDrz8uW9
 8+c6zuDA66ibGSHndm8u129sMiyp6hSkuJxBsLFLboAGlFnaJUSzf4uZ5u4f0mrPs7516z+6eFCa/HXlfmJkc6kiC/U8a4gTOp90qkoURcYOFTzX4wt+xc4c
 vbpihGVHq093QCmKkfTaMaflVEYlYttv2I0KBiw/8SlP/WlNKKJQiS3uWYBAEAKs4d1uWHgtM3cmhiLaaz1hVEadD37G8zVj2PBbVhmMIz4mW/mDJ+gCgC0i
 9seAc71ayEyHhsNYA4DY+bn/hUvB3qAJkVyQSyqmoX1JATYKVIqNOa8mCIkQ1M+D60Q5+kVRczaCZ0+paoLNuWd8zUSn5i4ZbG6Lz60yVFGXJ4r3AWIvGBge
 JZsLCW7cnjJ54ZqaI+sCtK4htoEN6N/P7Ro3XtKjI0J102xctv+SVR0H8oYf76txQ4kYtUSJwbrfPp75ClYzFdphN7og60jLi2ivpwXIxsxY5qz02Ltc5k95
 2MliSjcg3cpEyuVQJQQXJYVtvdn0QVq9WOG8N85eu4piPI5YoWWnFYfQeYZ9/K9rz8ii9k8yYhy0Lc9Dsh5GnKiXHh7W7n62CkSfmbRjraNYAIUTVfVflIdN
Subject: [Buildroot] [PATCH 17/45] board/freescale/common/imx: fix
 genimage.cfg.template_no_boot_part_spl coding style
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

 - indent with tabs
 - use 1K instead of 1024
 - use the IEC units KiB and MiB in comments

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../genimage.cfg.template_no_boot_part_spl    | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template_no_boot_part_spl b/board/freescale/common/imx/genimage.cfg.template_no_boot_part_spl
index ef015918a5..7440683c21 100644
--- a/board/freescale/common/imx/genimage.cfg.template_no_boot_part_spl
+++ b/board/freescale/common/imx/genimage.cfg.template_no_boot_part_spl
@@ -1,31 +1,31 @@
 # Minimal SD card image for the Freescale boards Template for SPL Boot
 #
 # We mimic the .sdcard Freescale's image format:
-# * the SD card must have 1 kB free space at the beginning,
+# * the SD card must have 1 KiB free space at the beginning,
 # * SPL is at the offset expected by ROM,
 # * U-Boot is at the offset expected by SPL,
 # * The first partition is expected to be an ext2 and have a /boot directory.
 #
 
 image sdcard.img {
-  hdimage {
-  }
+	hdimage {
+	}
 
-  partition spl {
-    in-partition-table = "no"
-    image = "SPL"
-    offset = 1024
-  }
+	partition spl {
+		in-partition-table = "no"
+		image = "SPL"
+		offset = 1K
+	}
 
-  partition u-boot {
-    in-partition-table = "no"
-    image = "%UBOOTBIN%"
-    offset = 69K
-  }
+	partition u-boot {
+		in-partition-table = "no"
+		image = "%UBOOTBIN%"
+		offset = 69K
+	}
 
-  partition rootfs {
-    partition-type = 0x83
-    image = "rootfs.ext2"
-    offset = 8M
-  }
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext2"
+		offset = 8M
+	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
