Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABEB606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mgSSidFx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z6k3pL2F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5BE581096;
	Sun,  6 Dec 2026 15:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 51U4CpCEnIHK; Sun,  6 Dec 2026 15:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4C298105C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570173;
	b=lWy1mHgRClhYcF7gKfHpH02+Vf94EM5lgbaE43eu3n2rQbSKqns5Y9xs/prIaa/5VXUk
	 Y1znuV9WmIpaJGijWZZT5XRxeYCnRQXxI3nnMoMYJGv3SnFEl6Vz4O25ntSfBSIeVcDO4
	 /5eNZBy0ST3i9nGRO3Rvx7vhak6IVcCN8UYv2qfzI4H7J7rueidT4hUTRJ6O+cS9MqaWb
	 mc3k4zL8Mp+9jXu/TApuPMnMV3jIFJNtu6HZ6NA9cYU6nopiAeHnn6jJrQtheZ4XSygdi
	 FBXth09vtODd6o7ja0CdRdFYT6RRrgCxnEzQMHcjyQeK7/ox07REGc2uF9nxwUZexwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qiiZqt7CXoHdjZ7nlFEhZeL1iJyoZadovpf5mDA6jfE=;
	b=PcQoNyVc+J5K405HANB3EzUxJSwSBaeEt9xQfteR58DE8ke0l6mRol9sN6hGjluHNzLX
	 bXi6Bsnjbca0WFPW5WX3v/Mb8NGBJRIgwG3TsXgNzImXERk1K7Wu6tGNrNiVo2kaLkE1e
	 AvzMwcFK8v0PRRov/MU/C0vmnVj8TPE+q9mBhWTQdArgw8scaahlJUK+WxuHJbZO4M215
	 hGYo8qW5fgWC2kDiejS/yj/fiI+fZ0w9PrRLZia3qzHc1o6AvsRmGpcN2+eHCLNY5U9W+
	 yATatjKBSsgtCmSaB6jOwlB9L1APbGvPUXwc66i9Oad/ZbCuZc2fBL2sOTOZ4lkD3jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570173;
	bh=qiiZqt7CXoHdjZ7nlFEhZeL1iJyoZadovpf5mDA6jfE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=mgSSidFxVthXPxBfYNun50g4b9EfPfTV5y93AmJCTwIDdM5796PPvVLM1khaLq5Pk
	 1JBJa11uD8peghTh+MzlgnucT1xdYNwrCCrG2OjfXmze+b1imxHZMtVB2N/OYtwKUb
	 NKnHi5BKC3Ecg9goEx8EjTUWY64yfHOk0Rj3qptGHdOYOi/4263CgKi8rfoYnv2vy2
	 DvYjMqWl5NDHCL+geHhOgmZMaDCCMhEMiAN69VbhnNmlG5WnSf/JjtZplJuukm9Hl3
	 zq9t/rM75gctwmlavOMnbJPmiiDdJEfDdYzR4d8sssm0w/RrZbGmUOrVRpu/1RWPrW
	 DCddtzNcA87AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4C298105C;
	Sun,  6 Dec 2026 15:16:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DBFE776B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C277F4006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h4d_njB8mt4J for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:16:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DF03340024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Z6k3pL2F
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DF03340024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:16:09 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDyDx2ta9W41baDyDx6cnY; Sun, 06 Dec 2026 16:16:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570169; bh=gvfWpa4IR9RT0Xt8F1G04VPrysNre1t1CmSejjxrUa0=;
 h=From:To:Subject:Date:MIME-Version;
 b=Z6k3pL2FZefWpNG/bkINVcRVoeQi1wUz3jRSfPkAxOhw7PcoNCSQL6xcuc53aPnCT
 iRpGzrYm/pxpznzF6kqExzaxj/hiJhuGPPUsA9G8hn9txuhmma89g4YCZAK+vo20Vm
 eP9OBt2wpfDypDvu2+V1Iir+iYK+pVrklNjrHGLujXqYQy/1rzaNNogZar37kHy82W
 UP26R4hqZ2jRkdr3h+hiAHOb3uyWol6ZK1cY0RfC0aBD/6FuQI0g4rE8FmZow915sw
 nUF4VeryIFtgu619xSpIVIYHf+MfVhZdNQjW0jnTTDRqqcbvNHCy6qS5VLJPrjCCvx
 uSr8hlQ5E1hhA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:16:04 +0100
Message-ID: <20261206151609.3167936-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOUbvfJth1y/vjJy/w0X71Xu2XVD8pArKdEz7AW1GWHz9Yr8/Sq1RaAHAzzFq3knez+Eju6u5GL2O9CLSzOLalpuDHhR9W2Eb13oaRKDoqHrMpU4wmHA
 /Q9EE5/GzT5sIVlRUFbO6z3y5dI+bmFb5oA1qtWcmEL/yfMYDVVxIt4FPMHDOCuCtx2rzJ0oFGLGtzkrFN/A380+W0VQuW0DltbycE8Ya5us8hknZiDsfhFU
 QC8cA73zsUkeM7JvXKFUztweA+QzFy2W0X3LkVJ6tU8GloUQ+lxuuP6aNCM4Jccie7wKZ6vgGxnJ15l+GIXbC3Tp5gleyn90bRpux9OAbCKM5RNv9e0DRsKz
 S5n5aXJm8E93gkaDQMuzNEa7YStc1nmYb5rLdwq3AY+HTETxsvt5Xp4fYNpr0WxFmnIb49sf8WW9YJaLldV6Yx5Qspl1JIvLbZw0hP5Bjd5Eii94BMAzZzVf
 HMj7nAIhJHpE2qdeqvD4AxY00Z+LyhmWhdbFVXGAWEyrHFby8VSq73KT30fvR8ym+q3ZUlhpkVAgYI7D1BqdX6P60PCYw0MN6LaUGhlc0khkDH/zCU5bylLs
 e0YHzXmH6HpQ15TcERTf3OGPT3xv/0z1jsDDE+N9qqi6gl7dvbVyPMg66LRe95xmpWWIZ574cjVgD8u/5+SxCol+tda6cUeqBmXBBt8UuoicvaOs3gOZahFc
 UTnK1MvE6Ajxf40WThr2hm5fz2Joy9+IexXu4TXh/dZQJFPqWRDgfQdBZ988wRMx3VLyV7LBrYSmeJBhcLMwd5kFqydIvkoz/JGhA+bqwPo23iuKN1sDUBH+
 boq4R+kE7ztt3uyv7ZwjP74i8VPlN/xzsJ0OoqEBtkgDyhKki2/Kr8rf6/AeR6V47piYRp7MYq1mNp+aO5Y1NEd23rMJF8JUbdyYWq9DIkTlB9vM4vbxSfMQ
 Fecj33HPJgXcx0nlX1KUsYfBlzRJtdDYt3m3ysqwrbdVEfyyFHTBXE/7doD4Blu4P2MOI4ead7NU6ZUf4GBkyeMl2uU1btwK3rCEkPOCCEF3CxBrFwBqHOuf
 0elgKKn5VmJ4SLTCzABiAywkhncGbi2/mODWVXm/1xGYJTBh2OEDEQZXxJnirH+nmBnKsz6MjeX6sxYEIHmVcuh6xCsDmuNebb/9yMbOm0H59D6KY1KdjiYL
Subject: [Buildroot] [PATCH 24/45] board/friendlyarm/nanopi-r3s: set
 partition-type-uuid in genimage.cfg.in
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
 board/friendlyarm/nanopi-r3s/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/friendlyarm/nanopi-r3s/genimage.cfg.in b/board/friendlyarm/nanopi-r3s/genimage.cfg.in
index f3babe465a..f118b6332d 100644
--- a/board/friendlyarm/nanopi-r3s/genimage.cfg.in
+++ b/board/friendlyarm/nanopi-r3s/genimage.cfg.in
@@ -13,6 +13,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 16M
 		image = "rootfs.ext4"
+		partition-type-uuid = linux
 		partition-uuid = %PARTUUID%
 		bootable = true
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
