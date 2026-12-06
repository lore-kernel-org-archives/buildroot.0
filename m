Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37506606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jQAy4vgZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c4yyP5MR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E3816069E;
	Sun,  6 Dec 2026 15:18:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDzb47CMQ7ea; Sun,  6 Dec 2026 15:18:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A57860673
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570300;
	b=Je+bmRzZCQ2fJFG3sEOHuUPltPS9cyug9oEYWKo6ltQmwj4XjAiVYLN/GrBexTplE3bH
	 3wYzDhSX77TnIRAkB0b7niKRxiVjQMQjlkVN4jkJYMhTQfGFPoRcGPaAiEHPlfnHqooTF
	 Z/6GPVut+thusHdTiNdQTBiIz7DvVRhf9ZogSbwvTEv03Ln5qauH2M8tSaplx2sSrN/bn
	 eu4URCO6dn8Y2TSAOtTRUo5/oAplpB0RfRHHsOFt7keB0/7radQX7NhEZrN0w/oZrYwme
	 +b9ublvfa50nZrvCDxzZQHHelqy5QyRKka99k22ir9ekq2Y+kdE6FkcCWZaNwxA/JNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EOm7mxys3M3VRKtVwjf4XF5frIlfA/y3iEQPrrIQB64=;
	b=dNii2VCEIXQHvElaypqGB+hsFA9Qocs3Stfed7j2jhEPnoEezk2+cOZCbVvd7QwsHMpR
	 LSbKICG7XZvQ3TOKabmF4RaBVXPQKTkrfLplV/GrsolIe/NNQu+DNP3KpMsmWhxGofcdV
	 m1u2WSSj0dBx9+0N9tkCU1hCk+ih2l+1XEH9/aT5+rqq/wMNKuj2Huo+mb3WvUWN09cTX
	 5fxifzKhz2Ak1x8RsejjY5d5Se2v49E+z16b3L4i1tMbRcmtW0Kt0OKYJWPnZ3lTEC8jg
	 mYIOskKPRhwiYuskIwp5b+wbMoQ9yuXimlefLB0gJbwtNAqcI3yxAhFG/Zs6xdVZrkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570300;
	bh=EOm7mxys3M3VRKtVwjf4XF5frIlfA/y3iEQPrrIQB64=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jQAy4vgZSiGVFTobqjKJzjc4KkLd1nCkYkIkvjVXzitPdJDW1YvEP1GDEvnH8lrmQ
	 CvknrnpY8J7LX+nFHtpUI3UaI0FVADYEjfcaQGg5XrNlAej0E5QZgpEzh8KpVTLJJ/
	 RgImphvD/Omv4iCda/RBCbztBM7vDNndlAA8SPJZcY8S0Ti7bpmCtXZUkmKll3x5z+
	 2fGCIqaZAIKjaOUCSrVpsFgWficzf9gdBpnWAlPe/EmwCivw9X9kG3j3ltT+JAlke2
	 0jpSvXyTdLGl/IVLw6r57g3GSPLoWIQFzb41Ng61FkhdNOkj1t70StebJX1kYIiQBt
	 Rr+xjUorIOlOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A57860673;
	Sun,  6 Dec 2026 15:18:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 145D12C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EF2BC40695
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MRoBlxCYMMCJ for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:18:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 102834069A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=c4yyP5MR
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 102834069A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:17 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE0Hx2usHW41baE0Hx6dNx; Sun, 06 Dec 2026 16:18:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570297; bh=eSy4xBaLfZ/QGwhgjx+JC89rD3LlWMI9PLZbuNgUAwc=;
 h=From:To:Subject:Date:MIME-Version;
 b=c4yyP5MR3XDtZJwFDOOuC+lSPVmgf9O+i78c3EOyzusym7vlID6GdG4LNityE64ur
 BdCNgOxsiDfH7F+wIsNa3KiVWeLpcYOws5PGnoTsMIX0BzmP67QAIeD/Zxf5nB6r2K
 FVaBwCHKNSDMVhgwLGumv5p/DfHvA0DVDGRRFvFK/oTnfjAdh4d2gV3zJW56r34r3c
 gKqBw7DTfsnfUqj3kB3ZVbkAw69S7hJHw7yRUv5uhtOXxp42sKdloOBYEB1UccR+Qj
 IXBKuqaJA57zsLMR+ly+NFZMaFeTXx+g4h35Qfst5Y80PFAh9WCfS81QYYM6qV/kwF
 MzZiGWBYa5EVg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:18:13 +0100
Message-ID: <20261206151817.3237161-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDZFzqJgBT0SH+ShNxaJCje6DydHXPT0jPlnUqTrSwbhsEPrZf8625ZK6Q/uqByxu9EiCx0NIcw7WgueqVbgmyD6cpKik8F8eHlhb+27nCb68IvFWICL
 1T+bZ4vemNgSjJf8V+1f7fzK9RXhbgCRBfMZtgp4Us4W+U9JA8hknUOH+ycde7yqOlNPrJ4xSkDMhpZxeKet6+N72GCLvKCmEctsi4uKKvzhoIojbqE/BciE
 jURDZ1ibQ/LYhTnkPzSg0CefZLFeD4Sc0kTMzNeW40Y8njp38j6gIvDcEteV5/z+0nEhtdoTQ43HaIlkw0iJLWGcVPOhQnSL76F2498QCA9mSNGOjJFyR2Tf
 /hbyL14uBfekWAB6xcIdXycMcWz4awFLip4sjonFcPeNb6UZVh3sJgGJNjlyxUC6fkUPyTj+yR+V0iyge596GKd3igXAezREbaTAFSXI4MLHsXztm3Lu0PzR
 4vHfsnGVFsug3cbWTHur6wKLU4qmvki7GozmSO+oXyvB3s/Ci20UIT9NoRblOKzZ2Jx1I4jgwTo6HIhjd0tho3eeI6ON3k0e62m1AdKRXmTzuaKISM1KhtCh
 eZXq8Jb84UVYW76SkF7n1umo/nHtrcWup0g7uUJyECZMgAVoUK1/t7KfxWSv5dQIZYWsPF9F5ZrpCR/4UMPS7yfPKUORLI8cqLNSVQ0mF/4GeoAuuRB4aojD
 lQZYWP+M0+O+aymzkllQ7P0b5gbEpNtrJO9HwQyC2JUI1ouE0E2HJNgU3D0bdhxOlEWVzw9oYHwx76lkH/ev2GEEYYSBltJGEFTJo/cIT9EDsnnDEk2ZQpKt
 H4AoXtPaoKKjS10kLGxKkNy2ioyAvPtvfBlhYO0g+oIOIpGgUltc9MLHuqr0f/d7i0Mrxmwg3aiRP0oacW3Vphv6U8juFmoqZZIIrjRJBFR1ERJ1mkZ7fEH2
 kRTeZmGwPKTewP0bAxhWMJnqnjV1uZKjdftviWt9BS3HxFle1enWmNwoimrLGvJQ5HUAXLxGKLFGuz9v43elsqUeU+ed5FBlEJxgQoHHfIInVQ3lqnofxL6P
 VviXTgWINAZ8WL0ApP8rPbD3nt2MA8CGfqcSFhC8FAVhn78FhYtcTep3cbT/t0qLWiX+F8ZuzLylfEyGdX7SlZorhjij/CJR4z8WHBj0Uy9VAcqK6KcCF29T
Subject: [Buildroot] [PATCH 38/45] board/raspberrypi: fix genimage.cfg.in
 coding style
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

The placeholder is indented, so replace also its tabs in post-image.sh,
since they are already part of the list of files.

The generated genimage.cfg is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/raspberrypi/genimage.cfg.in | 2 +-
 board/raspberrypi/post-image.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/raspberrypi/genimage.cfg.in b/board/raspberrypi/genimage.cfg.in
index fd38b86a0c..b9a8f48853 100644
--- a/board/raspberrypi/genimage.cfg.in
+++ b/board/raspberrypi/genimage.cfg.in
@@ -1,7 +1,7 @@
 image boot.vfat {
 	vfat {
 		files = {
-#BOOT_FILES#
+			#BOOT_FILES#
 		}
 	}
 
diff --git a/board/raspberrypi/post-image.sh b/board/raspberrypi/post-image.sh
index a3a2d8d620..2aed91acfd 100755
--- a/board/raspberrypi/post-image.sh
+++ b/board/raspberrypi/post-image.sh
@@ -28,7 +28,7 @@ if [ ! -e "${GENIMAGE_CFG}" ]; then
 	fi
 
 	BOOT_FILES=$(printf '\\t\\t\\t"%s",\\n' "${FILES[@]}")
-	sed "s|#BOOT_FILES#|${BOOT_FILES}|" "${BOARD_DIR}/genimage.cfg.in" \
+	sed "s|^\t*#BOOT_FILES#|${BOOT_FILES}|" "${BOARD_DIR}/genimage.cfg.in" \
 		> "${GENIMAGE_CFG}"
 fi
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
