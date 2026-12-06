Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674A0606A332
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gEDTgVU3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DsA0kO+1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EF7C810C8;
	Sun,  6 Dec 2026 15:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIKdQt3jPljY; Sun,  6 Dec 2026 15:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59FF7810A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570241;
	b=QzTy6FDWWn8YmUhMm6AbfNgFfpjcWgBQ/zhbWGrcCgKh26K9XkamMURR6Fnq4flBJd4Q
	 JkZJmQ1+inpYkJusGQ6F+lEsZTOBn27YoiUkfyXbabzfhvV83MXPxBn4Uy8ooBR0xhPLK
	 QdFDKrp/Udr9QIRyBK/Fq8EMM/3S00S+E8qZ0slsBHKLhu4Zp73H1xjX3tC/7DufAS94n
	 uuDhGlaYLL++GgURepPWwwIax+e1M01foQPboTVeOo/tiSm/qwVYhuhfcMg2GShdp6e5p
	 XHvOezQ2awz58ixZ07GZrRxlRP+Dyk/NRMr9kBcCP7j/4cfdVgL5fIxF/1QLwpMHQBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WeueNLwRwoRNI66PbnMM0ACZrKX0pmWJTpVrwzXLAvM=;
	b=kaM3B0lr/lSgndutUMVb7smef4qU4B7Pjo2XIJummrIDb+dfv27P/Lo51rqtwWCIxaNv
	 SSxlBzobRuZdJXwhIWnxfKGTqExD7CuVUiaTe/1pbhK7MnvNqATlHTzfm5nrbapyMDUsE
	 Dz+Hmz57iTzAOR1CNwI7xV6g/pL4d98U9wbOtcJwX2f7NMYkM2RrNUv5Nw6jd1x3DmuWd
	 oMG8WufFNJSYQR2wh10A9AouMy5HLtaD4HIzBc9ZV9Wi08QUJRFL/VtzVIqowt+PzDGOQ
	 8dKLLh4vjKo5/pWrfP6yw2DR/b2iJmWkv4pHisbRf5rsbnPZ4ft2u6lng3KYUu8gntA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570241;
	bh=WeueNLwRwoRNI66PbnMM0ACZrKX0pmWJTpVrwzXLAvM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gEDTgVU3Wfx3TVriwOhl7DSgL61rkMOUCRpqh9CrEq/H6nqGukRPzpaEC0K1mU9KY
	 epNblWqOzqSc1YNVgmVqYQCxEZKcOw1TExOS36aJ5J3ZFOqCEZ732YnM2B5BKTiHw5
	 zh3AEMzhI72hHX23d5DpQ4z78PzCpzGxMEyc9u9sMCuC5beQ4xRrMZyEh3ZmMIBO2n
	 mwf2O08Z7/GXlWiE+i+6rPjFQKUy9juJfcidc7agh+YIyiX3QhyjnU/4pZNT+/r8vN
	 n8qk8JNA+NmXBr2nnN2aRNLMxb00fnZi42R09PVDKVz5yQUdj5t40ZDlLuh8J3G98C
	 pk8hmlyF+hHfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59FF7810A3;
	Sun,  6 Dec 2026 15:17:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E94662C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF9AF605E1
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R6b272TLFJHC for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 059CE60673
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DsA0kO+1
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 059CE60673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzFx2uEuW41baDzFx6d6T; Sun, 06 Dec 2026 16:17:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570234; bh=dJ1StAo4Bf5A5uRc9pnLVNZKeKumz6/tz99lIKJndKI=;
 h=From:To:Subject:Date:MIME-Version;
 b=DsA0kO+1d18o9eWaamSCeDxVL5RBRCDnhwxry3UpZnMxhZXYcI/keMtLC9iWp/JHq
 lwnMpJMopmFolatJele4frh9IveFf4iuS5eAz3JlQyEBRlE0wIp0+ew/SsGGNWmDmc
 xGk44/barqCS04SBTB5hX2FDOnM8A2/YoshVry6ZaEzwoFzA8CUDaTdjbdtc/499Oj
 T+XMAoc+aA9EzoxdtZZThK1/re5f6Q/c9152fm83kCZX2abn8v/GrclZAf42J3bUox
 aWRD/94SEsyYLpbZ7oBp4qz9E6h6sc7aFgrHtg0sv4SpPf+Iv4WHSdThCV9as3PIpS
 EDagH16oqVBrQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:10 +0100
Message-ID: <20261206151713.3230143-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAr1goK9nUoBrtQjDbx61aAB5YlaToxxl46myCicGvpVjW10xql3C6gLOl0rGYQaOwXU2KAHLTAoEbgOFQ4z7Zel2Tz33LYt5teYG8ZjADeZmadQR5jn
 Ja7HIuu6BylGsLQueLwTgjttszxgEPXYtJJz6XJAbc3q05iYWw2FvmTe9X2QN2ZQz6UCNRcTtAcF+/w6PaAicoyQ2AelHzGuJ9E8WMImq3gi9KEFUhhygKzW
 5/SbC9NTd4PO6SPwFO+zXvOHn579SdUo5VtPb6J99s2p2lbIMCPHCFkDwpYOSTktTshLO5sUI9XE0eccNhDEpgh0hvBKoWM5l9MOiFNpN7dGqUtti3+PFiPC
 kXKunZinm1MSlEK6p7n8mEwYSd2k42KUez4vBzxF3SdXKUpTciatJVKrF+irNDtchVKNrU6Dab6hVMmxzrORKlemlnOkjfDNJa+zSXW/c4xDtO1wum5r4x36
 jLM6UYBGVh/Mp/gPZ1N2yP7/ydqUKTgdaVrE9I7jfdikRZgz6pDw/rrHsXtR+jDENp97IZt7r2vVOxUrPt6baM9W0MhywB4Emovo444j2ZT95m/ZJ2+iiJE/
 KK3PbchbIugLvqT2JjKD5hr/fU3KTyRLRkWWiri7kiFX/JA74LKw8nqkIX5+UEinzRXGUTHZgZtglOCTUO1vDpT7CGJ+6kkW924Wc1rVbylNnsR5m3FXFplg
 8F6mE8aXIUpoVwSGZKk6L0CkQD/3l6n2/czWN/P+49IMiiu/2xNnGAOEHH7vZ1E3pZkB0ssgpmmnh7SiQhI4PpGmgbIS5vPVKqdyziT+F/6LPzE7fyJbyffb
 GvyfHO2jMsAzmfnyXISvyrw7240zZBHuF6tacGZjJs2Z/XiAewMqm//dOd7k/T9Cy71MHK8fR6IdTuNRSDr0i74AJLsaRE7th+BvyfcVV6j4dwhm8vyon4xN
 e5gXEr1HvBhjoXNpKEyyCIgd5xxgKnDw13sBy2tTOo8oZxGLsHTNckUyx53qTgwF1QWjKQ1Ci1xdLjxxuAN44+wb0HJvqJdc+QtZjEBplJTkRxWYhhhrrmNk
 cj23EobV3sThoW8JcS6sUkzImcN8jilFqJLbeVie8RtEfdfPwXml8XbgEtIdc+zyggWHo2UC13ho+5GozR2ZJMsx8XK+8tEJp8inDiCjM+L2O0zoojFAc1z4
Subject: [Buildroot] [PATCH 32/45] board/olimex/a64-olinuxino: use IEC units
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
 board/olimex/a64-olinuxino/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/olimex/a64-olinuxino/genimage.cfg b/board/olimex/a64-olinuxino/genimage.cfg
index f6adbb1881..17982b16a1 100644
--- a/board/olimex/a64-olinuxino/genimage.cfg
+++ b/board/olimex/a64-olinuxino/genimage.cfg
@@ -6,7 +6,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1032K # 1MB - 8KB + 16KB(GPT)
+		size = 1032K # 1MiB - 8KiB + 16KiB(GPT)
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
