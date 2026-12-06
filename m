Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EBF606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s5rr+dLW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bsoMgtNz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7659280DFA;
	Sun,  6 Dec 2026 15:13:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p2ikL0ESYc8L; Sun,  6 Dec 2026 15:13:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8590680C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569980;
	b=tUArdF+Y6s/EYeB1JicQC4rnyyehgj2HrDzxGRXTemP2rvCoERKUAERMoSodqg0RLWUI
	 hZxjU89YBd7wA+WMZUX7tzOwWPvNYAapo2DDWUKzkvlutCckzS3KCanwpwKFTHbQFkohk
	 03OtuOcHawH/Ytbyrc6FROz9PCZvAntoTX2unGa65UaW0xZXwXoJA/weiDMv+N3Z0q9Kv
	 JZS2HSlq5r6A9gGEl95K4yJWneZKJ5oFvN8JSF+PkM5TsdH8pZmrvlp1PAknRbNpdjf6Z
	 SMbK20UqASQaGWkF63lGQ3D8Q2q1lYWUAlLwDyVWG3LmgWjcA+ukF2zlQFYkf4Ev8Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Op6151EISFmJWdOv5xdY10prrsun7G22AzSVBi8IzFk=;
	b=q9zxluDPLBhBFeK727KwO7OiA/GtPm2dE0j2+3YhLxeBXUIOMOiDqp4f7B+n9fPL5jpG
	 +JGRUaRHxu/WRRYxSwWqcksJ8a2SS2pZZ9yIsqmseQunILfcdo4ZazckQuFwkpelpzWRY
	 /h0oX0u3bhtb2JT0vQaLsy5l37HxboQQggwTDpzyOKGxZUL+viO0EW664m7k4jo6xvTAz
	 gOEaiiqq/DMsY6XmEgOZxzpsB5gNvQKaBaQKZyK4yxaZM+yfSkm3ckVZVSPNg8uFKFMFy
	 VeFzIzg9GUeyPmJzGw5a2qRhx17OlqrFTjFR6htZVER03Pp5sFFWMl8okAPLoFSbxNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bsoMgtNz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569980;
	bh=Op6151EISFmJWdOv5xdY10prrsun7G22AzSVBi8IzFk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=s5rr+dLWL1cb4twURMso8veguO2JfIO6dl0N97box1PAdnIp7Fjy4npKQQGy2zEPm
	 7cCePBXNhmH2jDWo5jnzIXORuPGA1X+FB+0v9SMU0zQrYelFkfaWqg5DEHedFzzU+a
	 Ag2GL16He/4N6eYOj7A55U9THNGTjP+GLDdKuo2/N9+fMga2Af0L0bm0x52XIpu2A+
	 YH+jiAnBapI0Nm+PhL3+jvu7hPaTAw9n3ighp8EWYeC49zcm79MFlnEwBuaVU+m3Jr
	 jV0+OVbANhcMmHzO4XBkOZ3qsNH3mgJ3DlG/AGo+R+pIB3WTpdMP0+fut4usNSHkry
	 ASTiMpr49fDYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8590680C4D;
	Sun,  6 Dec 2026 15:13:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C8A836A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6E7DF80FA9
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cInM4PX43C4y for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79E6B80FA0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bsoMgtNz
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 79E6B80FA0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuyx6bwv; Sun, 06 Dec 2026 16:12:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569969; bh=zSOnS50kNC7WYpNalOAKIMQdXBo6MTySevvQb/jzqsE=;
 h=From:To:Subject:Date:MIME-Version;
 b=bsoMgtNzi8kzV+MGLV4Nvu23ERXPhzx0cF27mESYr0kv/N1dk7tAzwCk35lyxAgIS
 Qu46/+X1s2HrJ+qlbuIv9k1mfrAsWnqPwucCvr/IV/3umGfD7ECjYxj9jPRzsYHqPw
 rDNd7Aeq/37STPSCrVXVP9oTwsdZdUph/w77jXgsOuNZ1M0trh7ltOgXGzUkyBlQXd
 9wRf2r4gwa1Nd3F9hvVpFEbl0cOeqqa4HWV6qeUE/t8LqLRdi98zzHhDgi3zboHxQh
 1lt9Kd7IomOpV4Vd2Fq9y3jOwV8BFmfdwEAdzw9cgTJV1GSvPzyFayAYDCiGMjyq1k
 hT10z3CFMfp5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:36 +0100
Message-ID: <20261206151245.2954955-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLxC/pwMLH++v7HGc4juPz6UpJ9k9Dm0fIQnKpshivD594MpYX337qILANOuErdH6E7bmxVwjqlHY7bQrY34chXx3vBGC/yBxbxgBgL3nnZG1LlQA2nm
 ewjVpFGgoXd4bYcJjQmd1TQ3gndRtVgwHijqsHTVwNchUu4WwYizNefn+e+c+GLwj75w4wlEvkiyFh/4X1hA9mhzpLlbLXdj5CFONmScbgDwGMOsP0gvr12O
 PqiG0ZYy0nfjNdBqU06b2T2qR1pY45QJvvwMkLJEgftuONBgYUP56X07yKvJUhcE16rQCLm2OayTdnC4+syNwgsUIp3FGhR9cDF1zYx6YjunR9kIGMSKej70
 tcmxK7FDIOvDPRMANO47cP3w8lCyf1kh7mBFOX26ufK6Cl/mTbToO3uiE8qYEeOXX3t/rSLwNPj3lK3YX9HwfQ9rEsl9AWAFMSVLBfg79e7L6T1BMH3EgKSM
 5lUD7ro9Qa4gh89vgeodYNjYIYwT7Gpg2cZAM35QMu6CdY1oPh0hI66EzsSEvenAtL35em5snx7kPEpGVHomXQTlpRxlE0PiEQQhVRUIVgSSnvi1PG8e3uwU
 YOOJu210arUBZ1nFjtUPPpBHeJFMh6FfrJH5OT/LL8BCEaXB9vg4IVCScQmbG0n2fZlMuBKsYEXUlEsua1FtHDZm7Jkwx5lhG3vOacwy0VeOjR+d8u7w57D7
 JxyrHdaVG22sRSVBQJKPIMMBlUkxNcrPZapaT4YV56n6js3t9r40z3+iC5gBYFxEsZ3I8wVtzLagu+CE8lAtY4cZMxAnx7AKG3wJxzeODeOd9mjARwY9HqZQ
 bMz1yQuD6VYdEmaN7RYEh9onyyEtqN1yBW/wrINZR8Dn8P9+aMnH9BBtWgadZ/bCQxPbCssYwx5C9BDxlaYiDtV1ATcnczORVYP+KEdJNAgGzvwfB20qhozE
 0KywyZ6bjuSajXTy9t7VSE6XpEG405vA+XjaJgX2yK88CS2ur5LjK0ky+OCua048DjcLy8BImocI7rzWlbowgrA4EFuNYHv61clUCYl6l1U3Rdqo8IIfx/39
 EN4VYYKP6M6ubNr3n+4Wkmi6AnIdJX6rhtAVa6ip5WMvxZs4S/WzV2Y3HUl1N2nYTsKOEpWjqQRmAdOIp72vn8hm0smu92RxiLUdV0XsKConknqxG7xVAk9i
Subject: [Buildroot] [PATCH 16/45] board/freescale/common/imx: fix
 genimage.cfg.template_no_boot_part coding style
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

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../imx/genimage.cfg.template_no_boot_part    | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/board/freescale/common/imx/genimage.cfg.template_no_boot_part b/board/freescale/common/imx/genimage.cfg.template_no_boot_part
index b8fa43210b..55795c578c 100644
--- a/board/freescale/common/imx/genimage.cfg.template_no_boot_part
+++ b/board/freescale/common/imx/genimage.cfg.template_no_boot_part
@@ -1,16 +1,16 @@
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
