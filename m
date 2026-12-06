Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78926606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jFPH0pB1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Vtu5uJkJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54B446069B;
	Sun,  6 Dec 2026 15:16:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8zlSj-RaCXl; Sun,  6 Dec 2026 15:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6586B6067B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570194;
	b=GwhGnrCbd4dcmmGvk0xb5jvcnVyuMLeh4RWjY/zj6zhHL7gnwXsXwPVtRxIwWg3/4wGg
	 OT/lCzrDvCGB44yrTb1HazIVlmH2hzqo8zkAWhqGcxO0kCOmPODnOuWKZEVIDWMqZZjRx
	 Y8KeDAa/sKB1c3iPwd/ANk2fp5yICrhIF4j8Ut1jl82IZAJVBamnB8JAxDKPJ4b+BvqN4
	 BWutwHJWXiwAlN+66yArxtT1YlFyeZaLQJVxej+4IqimU08Cf6T4yQb9EnT83zb8Mpf7H
	 YYTnK+Ti0qdecWPCprG2Awc+ILHGenWFew8E2TGsEZI2gPbdXtzC0H+CjcWAkev8fAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jS5TNBFlHMt3bN7cgYPPdTv25b+zEZ+ZVVJILEv8K3g=;
	b=PdTQHqHJCI3roOeapTcBO3QtSM2ClEPan65aovNxWaosA0EHaFYOho/idhK4PNNqp2cG
	 qNsbV+JDQmZJ7hJPN/4rzlHDiYJ9pkPEIu1vCusrhqV+3q2+lY4cyY419bYQbXiFliQx1
	 sHrfiuVTEZwvB7NutLHxMlCsvY7Xo8BTu0aWtMaTVUYqrQr9ifkM3scL5gGUHz3kGUae0
	 m7u8rqwbA0h11klRan40tKVDyVak8GNoteZXJt8LmrZ8IZzKrZx6m1UZ5o8SikvI9KDq6
	 x9JZZwmbQyQ0M5Vrzxtyfl5lRjFmZkYawGu8fuu9m3yhqyrWTXqmoUJt4pNahelviFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570194;
	bh=jS5TNBFlHMt3bN7cgYPPdTv25b+zEZ+ZVVJILEv8K3g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jFPH0pB1drMYmD7P0pUGPZ3JEmK0u750iGQK0LuZvIwpUJI9DPM8Wx2ZVQfETwXBs
	 Vi5Ec9kxEFwngfELc1uoFxxQ1bWqjBl7+/a0/xIbpcPFwWJVdoHy4gXknc1ZrfpPTV
	 K3B3zjw4T55zo9udpDpy3ob/2o5nOoecjdI4XiGECn/Y63oifn5f15yMvHxAqrMExQ
	 S9TTQtownHSxbVnA3yEsKDFTI0K3pATny8YetX9hoUs7bboOdV/ECiBrCMGK7C4FiS
	 3Z7Fv+kdU3dBDfQqY6ju4UXmWOT1tcbdZh6nY24lKJ17J32YXJL9MIynBf+fMBbzgp
	 4z57pT5hBsP2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6586B6067B;
	Sun,  6 Dec 2026 15:16:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7854C76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E7364006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h16PM7Hsp4CW for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7B81C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Vtu5uJkJ
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7B81C40024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:32 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyZx2tmaW41baDyZx6cuc; Sun, 06 Dec 2026 16:16:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570192; bh=EUWdhnkm4fxNTbQ5pXcOtiq0pmJooJOdPv5Gu6ec+Nc=;
 h=From:To:Subject:Date:MIME-Version;
 b=Vtu5uJkJ50Mz6A9pn2TDM5ew78koMXaFjzpe8DUTnS4slzj5P/R2bIakkM8kYiihB
 Gw7sJm5lzBuAAaOusXzDsp2w9+kV3VEmH6GLTNb1JV0z3O0TVJA4hM5xE1oCzBg3kS
 HqgcJBTyyfMOD/Y77dEa5bomBST4t/lf+oxDFjjRrLFD8Ozw3+zj4hbicGPRPZjSf3
 6/DqA04hY4gBM9gQEgqL9/+rU/ewoFc3BlW5Zgd4hPhUdJN8KYo+1K3AOLOSWyQakR
 Dy4UnWwWJ5Z3TTH37fjmzOKBWQrfnM2MNOh0yZ87cJloQNGqrnlmnNilwoD8m7ANnW
 KEA50k1uJVZbQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:27 +0100
Message-ID: <20261206151631.3193403-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJRcOCx/47CUgOWZgIqEBimvScrayKw7f+zVHX1Wf9u15rZNQlwsOxgJXkoxummeLDfOmqW+U+Ya/9ZjuSfy5qoHAnSh9dadc4w2dJTUECvCi6/OXNwa
 4TyaVamivSegCBkFhoJ/9TWHU0UxMMXkNRniPJm+orNaoFlUun8rIWQ849c/VWf0ONNHLqOzPvqn18wsv31Acu+NvyPyWGU8vbTR43US6OEIQm0605cfwzs/
 bZNkm108ofl3gubHtBxGN3OFD/+XLH7jPR+RLjQUAS4owWlHam31TNK3Af0JhAGBetlvtNapq2zlwp6SOi73H39lUFVmEIwMtZNRbItC037Bx+AwUOypwhKz
 1sjwt06nq1PnCCUwRH8O/aEobrZXm2ZlcEEjgyPIIgmCnvBUMs7RA/FLNgJ06DKjKAigNLkI600mkZ5qtwDFEAaJb2rJcKqeRcY4AtXi1DNJ7m6Yfzk4EdP2
 4MLgKjDJptAYM24cIu83nfSecO3DSN0TGJTrodz7nBOw892Cp0uTjvaZL6uL9lT4v9FkJ/SLqmVgN4G01NeiJ68m8N0Y8AruWfa+nli9NMHbLLZ2niNk0DNR
 W9Fa3JjMMGZjllZaLXXBJZfyJc1ijqS+6I8oVLFBoOir4VleqRdgx890Wk93KwbmK1kGtCuIwhdsUnRxkNozmKadFSI3cBdrz8ghXNUP+C1ejjGLfyf1HHrM
 vJ+WlF/Q2h4A3CJ0LCMVGusHKnAldA4s5ePNxrf5nO7+btzQAXAVbHAgY2mUjUf1IqHRc8y9mhenpVesaeb+EXMmz62A+KiPX0+K1SfAu0ymoanBZR2gEano
 OrceLZ+ucNwFnhdRD9vcW2DROGwjJJ0DjasPvzDpTTWb0GZ0A9/vK1kXPIfMlX13//TF27Ume+Sl3okPExMh4Cs1wH6NFMVy/qvw9fnBCx5DE984cgHhHBAo
 GovaaK1Rc2Klqkn1pwhwKgOjTTVJ9e+IaY98ti/QRx2fYUIkFjyDBV0GEvM82N5VxzlH7k8tsGu3nEwRjJNWXrttOAhS3Arz/ZGn97SbT4taYREjRri7KWr+
 pgZ2zd7dsM8cZXOKTWTQLUVCwiyKqBy2b0t/wdxBCNzjMaP858r3zBb5fPtdDnclXX8H6LYpbTZ2NOceT2Uohk89mxA+yur/J9nXmjBJYEen5fWxkg2Y3vVy
Subject: [Buildroot] [PATCH 29/45] board/olimex/a13_olinuxino: use IEC units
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/olimex/a13_olinuxino/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/olimex/a13_olinuxino/genimage.cfg b/board/olimex/a13_olinuxino/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/olimex/a13_olinuxino/genimage.cfg
+++ b/board/olimex/a13_olinuxino/genimage.cfg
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
