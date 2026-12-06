Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2A9606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gQ04IeYJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CThfZhVd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C326606BF;
	Sun,  6 Dec 2026 15:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hS8z0Vdt5sVy; Sun,  6 Dec 2026 15:17:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6A52A6067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570259;
	b=s5wPcZ5RfE5MwUzbyAS2MGAIIsC77fiIDaQ9/3XnyvSUuwFP36PjdV3ARVs/pqCyFdcD
	 EUcC/pBwYQ0p0e1CIUOYsUjAyaiUDfZTvoWuAXRPywFlD6WfL8F2N+PDfkVlQq5Hivdq4
	 jOG2rWjkVYd/K+StkpJoqcqFhc3KRq1K2TVWOzTz0l/4neSq6MSXElPEpIPONB2vFVDoY
	 f/p+tqqew2SIk4ngtBvztiUmL89UytqS0Lcn5RnXMeivkexiaYUjAdjRRv2y4s9HAfcqH
	 Hjz9O+FLEAXdnghx0XZ4HmYwD13rtlRNg+exCthdju5ZuP2+sWZW53h5KufqUZRFQsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OgoBai4gD3AkH5qQcYhT6nKMCBcHnm8gVVxwjkpNTk8=;
	b=TtELsMdJGh06Ia3Ek+yCrP8tE/K0V2juImdhubmBm3B+x4ZNe2dENKYEYYurYV078waa
	 5jL/BVIvEA0Sbuv/ruW2H/rzYelq1ObUtIOZ4A7B+a4MPPnrY/8GiyDlBWJSr7BlHuJCr
	 nEEMh5X6qP0jgZOG9Z9u/kDhMhtMcFZ7zXxFLaOlLrIdk59FMeggpUIIlvl9k0vhY6i8o
	 OMxDyNi3BupjNX2rwIZX4XqSuvUm/s+SuUaBfVs1JLFWbDmJRr3FfHHeg/5/gYpInY9Ta
	 zSUqGzcw5KQT6VvWKzbNHNV0QRc6sGU/u7X0LNXDRmhrkcT7/mSN4N21+ckHgCQ/mXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570259;
	bh=OgoBai4gD3AkH5qQcYhT6nKMCBcHnm8gVVxwjkpNTk8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gQ04IeYJKLhq5hSuiVy5KFF4Bs3dJKcnn4QK/wjdTmoM11vb+/fEKgxwIOIDYUYCt
	 IQM/yR2BS45u3pXpwuO+HZPBi9zeTtBtf1AOfXP1WTtrZx/LXFzN1hH1EBzmcKgT8b
	 RhMJ4PcoqKx4ZTzjR7nNG2kQfufraGeKUbIvQT3QNc7cseyHYXoEP4J0XQ5yoLT3yS
	 2mwGllSk/edl2cBL/JMAnbs2jYqfLJKH8KgMjRPPR7MfLkOPJWx5F6DlLUUAnixhS7
	 gcK/Ch43ShrA4je7cCuwdqbAk+QZwL/g0wRz9O45s9tB/JF9U9xHCBaxoV7s5cptdF
	 FJ7pkVLrYmuPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A52A6067E;
	Sun,  6 Dec 2026 15:17:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E9DC76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 648144006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ASxNnI1tz2Ox for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7E08C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CThfZhVd
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7E08C40024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:36 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzbx2uSoW41baDzbx6dD8; Sun, 06 Dec 2026 16:17:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570256; bh=kzG/ReM/qAEkmjAc55MC/34FfErLpYdcGwNqfmSWa74=;
 h=From:To:Subject:Date:MIME-Version;
 b=CThfZhVdFUDLXMgPMYT2VjXziadvhsvBHGsCAvnR4rbBEwukw+Ag7rI0F4/UxCqqy
 meG+VnHOP/lVU5SkVCvrRTb0lrMBNNL2iaoMHdg0PCppLuXVtZVbqjp50ej1BVOyHN
 RTxdqEsAAuOaLSga/yBgmZWE7PQqQGDjy/EUiVx5f7XF5NOyiLh6dHc9NHDkPn4Irx
 O7Q6bXPrfJs0CBVTK/j7W5xyl+n2gIwaqIc/zPyFfOSprXD85nHoy7urNBYnMrPDg4
 iYLyz54BJ4Jkw7NuwHLGMppxg7vI2rSpcqrPD0UOh+GZr9Uw13O1LFQJind23xZlRo
 DGgcLn2Xkstag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:31 +0100
Message-ID: <20261206151735.3236407-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOFrChiGDyvKwZRVL9/sb8dpodWoSQ4UjWav9C9TYk/odMxl9kikpxuV8nJJ/bqKUMjMadb4Qir+aU22WJ3M4o1bdX8RGAXkGqolV99hE4dt7fTcCyQw
 3OK3QPi3Tm5wlrQDbKflgXiDgGDMc4FfZDrcQYKpU+7LYni2SB4RyafEoUUBab+sPTFSEMi+QWcsqPtGrSJRfL3i+0K2z8X4AjyEJgvdj/wtU3aT1myiUitx
 SqvX5GSNoC5DcWI4laZsESv8TlqICNGGqPn4hFACZw0N8ZduIx/pifSHYxbrYZrL4Th0G9T9XeIUC1CDGLFnaSlf9TcZlWzrVob7R3rI4vP+TDEbeuhiy3Dk
 Znw5CIooMYjB6bB+iQrXTbMN/15e6taeU1T/getY+5NQWYA82fJYWyvHCyV0ksfSXX9CkkZfexUOhIbYFYwpA/BfdoqIF4vKE93yZinl8x7UuYztJqxMG2xO
 iW5vyooxoli1ls470yqtJiixDJg89sNFhixYviw56kLnmiCnQExF5r0JOys0A5WxraXXVaOnuqjPc1KSbJk5nGL1Dlo/UzMLf9AkqDJLXnJEgc6ZyL/ldRbp
 4nt/E21RmUj/ilq9pw1Bi9kschDB5eJ8PzR1VilsNarNAVSwoB8oS93i453o3L1+guzJc3MRy2is+1K/jobxpDCBVpHgzLOhXghstUR28tPlH2RDrwXejkUi
 M92UasU1q0X3pb73HDS7MF6RvBbwPLcCJ8fEy09/pAIbas0+XDYiPpoBkbsHMEnHyAFlVNm9mF2aMrKTMqjNIQ6SpCrrBOJnkyuyCBIr/IDNpMWWy8nkmwPc
 E88Cgi0SQ7XQzLSlflSsjYQLlSDZLhgI253oYpQfI15IhAS8DdyFxEQVJsyS8uuAvXeObTGurZoVqOaAu/L0uBPmanQoePo6MoIbL7aT+5HHMqujRwRrAv+/
 TkrlKrqyMScI7j6LN+ZYQURHtDqUfcQrtcKOKBUTwxw+94kjTrQm8S8LbUpDpMVWMcDOoX+1HDdyXmiq6wTmpwpMADJTK4vDg8mccD9Mjgp2P2s/cTDCBPrA
 34XbQxFjtSHiahuFwqBT+LwRwRMycDo96uK5raEQx3amWMl1Rs1p9r4q1UlGQsY+UH0ZunkBqG1NmaY8A8vLz6ukLxPXeRXhuLj/TyWD1WD1yhjnCj3LrN9b
Subject: [Buildroot] [PATCH 36/45] board/qemu/x86_64-efi: use IEC units in
 genimage.cfg.in comments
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
 board/qemu/x86_64-efi/genimage.cfg.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/qemu/x86_64-efi/genimage.cfg.in b/board/qemu/x86_64-efi/genimage.cfg.in
index 0d50ed2ba4..7b2f497316 100644
--- a/board/qemu/x86_64-efi/genimage.cfg.in
+++ b/board/qemu/x86_64-efi/genimage.cfg.in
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
