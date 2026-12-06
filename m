Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F80A606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D00nDA/0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WTn5mQat
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7545A6067E;
	Sun,  6 Dec 2026 15:12:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qPlzx9LsEkdk; Sun,  6 Dec 2026 15:12:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B7C76069B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569978;
	b=BQOCMf5QWLST3AmrxPbHRoKCBzqq5Ph3nt3Rr8DDKwLhPrAHPDr9Fr8kbJ/9iJp2qGve
	 uLdjCOsC1vy6A/TQvTT1UxIjq2lNT4CMS1ucSI7jYLphtl/aRDDq3ns+vcdhGoEKQiyFs
	 jzRjWAaYh7O9aHuS4n/0V47AFc2aLFctq9zlPat+bf81w2n+onnXJFGHcWEhwvlPqfYwC
	 c4vZm5wIH6STAfJBEvImoqALGv+iiD8uhdfy7wn+xODH84wTJWEbxMTR1O+Kf5Ok2m3Gm
	 /TUcYDcF7DiMZch/KBQFUweFCuSq3JaNmIOIn5Bm5NkFdFgNl3DEba+pfLEySSl1f3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=f66SE18FSZ064hCPOJ/s8fwKF1oYq8DEL3qXH05cmd8=;
	b=TqZaU/jMSg2/bTz1E7/pzvFMRlxpHU/Ya9JskmXjzA8A0b05FgQ4dPtp75l5W1A4CFPr
	 VG3KoF4YBFOOKtEsS90lE5Ld/TkLJE5eJdlqIxNapFjbF8tr/K3nuHBdCUzR42jhm1O7E
	 ciT1tCgL/7nJus2k0Auprsr81nSWrNq18H2cpa5fcvIjLmnO4VDOF/G38muiVQsUfoYSg
	 EcgoNVGp+AKuqzyRpnLKNhU05vBWseNNRsuOyhlOC4C6cD+jNIxwOYZ2F+Y5lNTPo8Y5u
	 1IN0azzXWEVkpwlyDhgzr7Yxh5/m1uqPaGM33qla2S/4IylIcJNXeusV2VrJ1kNd9kw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569978;
	bh=f66SE18FSZ064hCPOJ/s8fwKF1oYq8DEL3qXH05cmd8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=D00nDA/0c4VjFsdT2tz9MrDfDJn+FtLCacfFqMe1umYCLKrnfptQRx6fxsiEHFze9
	 14IPuMgMGCO9gGxU4ot3zewlaWiSW7j2g5t7Dla3XwY3SwS3wEAX9cLApKH60RG2tB
	 uMOIBfpDnoU4MPGFEpi2fDS6jdtDIBUN4j7J7MKS21f2f5kocA6EpI5dzwQq811VRX
	 e5a0UL4yc0gofFUnAdMrY31K0KJmIJnm26uDJhH6O6oZbkDiahpw3diFpluG4HefrN
	 gM6Nzr8cJblW9AcNcTduefZrmxuE1hoSiYXonlURJqWZ3CDmjOa9N30ikNJ6esK79+
	 Prnaq5ewq0ToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B7C76069B;
	Sun,  6 Dec 2026 15:12:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B4AFC2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6D274006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qtwqa4oXqart for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 968C140024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WTn5mQat
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 968C140024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuxx6bvC; Sun, 06 Dec 2026 16:12:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569967; bh=HDhB641rW2w1oWD0ChiVNz5o7lznobUfSU6ijK9fzxE=;
 h=From:To:Subject:Date:MIME-Version;
 b=WTn5mQatDHJabBnCLhInyLQ3GLyimgTf5TMASomocOGOOPs8I4KMsDzJe+dU7VE6D
 906fFKFU06f6j8JVxkWtX2MbE78WL3FI9KfTBqYTFRxz8zf6Et9xz5VcBzidYLl0Ft
 cZqLJ08iqkjl70hkBV/dnzr9OYH7bb85HUEfYbqooYs2WVvP9LsGOhgMYOkxf1G00f
 7gAUrHyjYctvcGj7547hozB4DhmrvGHNeRTXTz1vxqlkDuhELp7sX7Uk+tWHQS3HV2
 n0KOgfUKC2PlXo8PvpCuUpolrYrtWjxE7yE9Jdj6+hRkB6T0XVKTWqMPc5D4vah5Dd
 2I+k79+IoENmA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:33 +0100
Message-ID: <20261206151245.2954955-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHTUgq2S14AMdoJ/oJmzcqaooFr+7egRIJv24kxXobnexNAo/cAxS19GTISCcJuhH6Wl5+9qFNfk+lwXhlgzlEIz2P2fK73J4PEj96fj7ec+z82cY66P
 J2Rpm5hFvlOrLqyGQ8P7/0MWFVwuSmW9a+7Zt8B+dzdvVdG0Dj0iYCnzTQiS4Qb1iUIDtlzX6V72bNTk7/7Ddb3VA/qrNX7r8hHG59lpzF3A0P+L4cm4ZHmd
 dNGS6vUd/MGov4ECmqhH2w2zlxBJzO6QoWet2dZWQvxjP+icjHyNedQIBnvtetkvfH05HjOdrphLFeCWOYlRCH3MahYQvyy6HUPt7f8V7AAqrPJTfw1cCPRq
 kq+t/1EPRNcX6LTCFXQbi0oeV82CclhteiGCyDxXfbkBrMHu0Q+mvI/dBI/c3SudN1ZbSQPMBpZeFGu4t4BdC5diNyTE9ZNlgN0CqOLm9AWyy0ymj+kK5+/m
 LJF0yu36RnzwXdWgYwLWcpmlfdb3g5lmNsB6WKKOVfxk9mZr6VjWseUF3mgTzO9vazbhipq1Zoasmg/jf6h9vUjaKpFdszZGxlIAJRCQeI1b8GcAT85fUrPg
 TWJ8nmF6h30COA1SPtRX+jwjqvGwJ/WZGY1mKAp0uW2wZFN5vskh6zTLX8SBaM/EBceEZ8W7VRxKzwJvg4mZ5jLwQAzdFJdQvXB/XdLKOrCCCnQD3fmuyAuY
 kGHGoPNUVnBRsmElF1o+4gpZ7fTyX4mR1+kdRdNYGmjsr3nFdiJk1ytC6wEuPApaSsxhU2f2c0nh+UEKRehWYg8r9000ZdQsUFGrdAb3KEJCA5FNPHokmkh2
 jqFdfJYzd736NtCaiOZVdkMW6rtE9aVwv7K6Q7KYNSMJDpJP7hfWA+96ueqVps+exF8XrApKjL+omdMjW163wv0Y92rVBwQrZG6m7c0eur4PfMvYVgW6giXr
 Uj2AmRWxIA/u/Y5ei0mGZHkeFXs4i1WWvRkII/cEHxvgifvlOYeCz4IxeTy3FC6EideF6rifn61bbbec/4IIvoxbIcvaQCJrZ1jVVzTP6IXNC8WW4dvfdSVa
 O7R0O8UQl2zPoxpxeTXnW3EVR7z3hXqkvVKgR2Yj0rhQGBLrFnkcZc//fnQ4BLW9dE6jM1Pn/R7W6L9ayx9ZVmNssHseVqAPdfEYLFlH0pKQk1b07MAmlt3k
Subject: [Buildroot] [PATCH 13/45] board/freescale/common/imx: fix
 genimage.cfg.template coding style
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

 - indent with tabs
 - add the missing empty line after the node
 - use 1K instead of 1024
 - use the IEC units KiB and MiB in comments

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../common/imx/genimage.cfg.template          | 53 ++++++++++---------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template b/board/freescale/common/imx/genimage.cfg.template
index 61b09bde9f..27e53721ab 100644
--- a/board/freescale/common/imx/genimage.cfg.template
+++ b/board/freescale/common/imx/genimage.cfg.template
@@ -1,41 +1,42 @@
 # Minimal SD card image for the Freescale boards Template
 #
 # We mimic the .sdcard Freescale's image format:
-# * the SD card must have 1 kB free space at the beginning,
+# * the SD card must have 1 KiB free space at the beginning,
 # * U-Boot is dumped as is,
-# * a FAT partition at offset 8 MB is containing zImage/uImage and DTB files
+# * a FAT partition at offset 8 MiB is containing zImage/uImage and DTB files
 # * a single root filesystem partition is required (ext2, ext3 or ext4)
 #
 
 image boot.vfat {
-  vfat {
-    label = "boot"
-    files = {
-      %FILES%
-    }
-  }
-  size = 16M
+	vfat {
+		label = "boot"
+		files = {
+			%FILES%
+		}
+	}
+
+	size = 16M
 }
 
 image sdcard.img {
-  hdimage {
-  }
+	hdimage {
+	}
 
-  partition u-boot {
-    in-partition-table = "no"
-    image = "%UBOOTBIN%"
-    offset = 1024
-  }
+	partition u-boot {
+		in-partition-table = "no"
+		image = "%UBOOTBIN%"
+		offset = 1K
+	}
 
-  partition boot {
-    partition-type = 0xC
-    bootable = "true"
-    image = "boot.vfat"
-    offset = 8M
-  }
+	partition boot {
+		partition-type = 0xC
+		bootable = "true"
+		image = "boot.vfat"
+		offset = 8M
+	}
 
-  partition rootfs {
-    partition-type = 0x83
-    image = "rootfs.ext2"
-  }
+	partition rootfs {
+		partition-type = 0x83
+		image = "rootfs.ext2"
+	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
