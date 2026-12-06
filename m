Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6221606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TdLLkp5w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dQAExXOk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E007606AE;
	Sun,  6 Dec 2026 15:12:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCrXqkTH3w1d; Sun,  6 Dec 2026 15:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B87F6067E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569973;
	b=Qmo2whsWlAGDhR1v3WbH2IpaGsY1Z03mRGoAtyg6AaLxYoq/ETXzMhVjifuXYF4g9Mu7
	 YbrtJkOBQ++Bc6mlNNW+US9jw0ulCiGjV3A9qCi9gLG+quHulFE7ZHaJkWVmanqXnWW6S
	 2A/CFG7ZPZJMmENV5NDuiJqXfxUaJHsUj7FYZ4PugDG29hkXfA7uIYhHQyvyhgAsdlCDD
	 nmrT2daL0Q21YM2GG9TSw8Ki6mC/VwPp4BswcNqu8F+N5j6HEW6nWEL91sADUBhyQLCLb
	 K4zaJeYcI2QYyh0kJIS77Tvs8ffIjUOhnrv6ScPZNMHhepM/7oC7INCQKgvuR+GGx1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YdOMUkg+TeBHDFwwLDpmlcwpS1F+5IDF3uqFehwE+9Q=;
	b=tNJyeEtU4iIY3OCCKItaaR70jTVeY3DzxfYGCGAXLg8446nWzpAVHMzDFzLfQ6tIOZqw
	 Gw7x8M28Cpb2Zey7b1DKsSqYCcu6G5PRr8mSC+YqrjTAApDoisHPFgdGYFWubHw5AQnyQ
	 y29pyqPXN2gC2zOZw79/8LTAora++bwh+H48fAO07b91+iBnZmoeNzuZjUxkWejoUfrrH
	 GMvtzufGkYwxCmuWVYnDG291RRWey9DlMuCpbcGQ7qk89GB9uyk6OOJL9ttJ/rwdE51fL
	 Ag/MKMDJxDSUboVAWKtQlu/ZaV5FUr3qpAoiWloMb82Os+2yaXZKG2krvMQh+nJ5SXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569973;
	bh=YdOMUkg+TeBHDFwwLDpmlcwpS1F+5IDF3uqFehwE+9Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TdLLkp5wgJzIBjZbjLxoT41b5WjKy3jH943niK5kKzb6XgkVN9uKI8EzVM7HRijor
	 9Dhaqe9lxaMNBitP7pC/9b6bnXYmu17ON8xWttVBiFDkKmfaa/P3JCtLJrOLES3462
	 fye9mf5cM3pFHhIpVkffjEGWt+VjAdlOpTavvL/ltXnreMR+UCZqwtVuOS/s/zxXp8
	 OlO1Yvl6z2aLXWWnApWcmQ89smntMr1fsBdJ0zBG0un+hcyzlzo/qzKfAHc1cEFYVv
	 6BKO0jbg4WYjKAuJNTVqZpWlL1v2RhvkayS7cOjLiJVNoXAT7hQzop0BDweKZ4K2uw
	 dJXuQwZlhcqvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B87F6067E;
	Sun,  6 Dec 2026 15:12:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 752CF7AA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 634E080FBA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id shBBT8rH7cix for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 715F880FA0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dQAExXOk
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 715F880FA0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:12:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDuvx2rTVW41baDuwx6bue; Sun, 06 Dec 2026 16:12:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569966; bh=jJVzSZED62BvCxq6My4V3vhD73ZRFAEqZYsenaqJrsE=;
 h=From:To:Subject:Date:MIME-Version;
 b=dQAExXOk0D9vD9rOA+tLYHVZNx0X8mhQJfpsfH483+ZlbgWs1NHL48vQzgUFKeMRK
 zDnKmXi/L8+WBHHyGJ8e5wGf7J5Urnd/rSY2s9GYqYi8VchxOhzzjR5BU0tdR7lfiX
 5oH7GHbuAwjOhWG39hojdU6fzsQcKzVkdlNI/d/FQoltFlnkSgtunkEXz7T0XO6Qem
 wrhcGH/qww6W6jH0QXNychS/wB2zRPscQeGMJqyYlc/Jg5Q6J59c63L84uF/X59HSd
 OHFw/ICk+LBLOXd/O818hMfHooRJrLIONbvbsDop6FTw8Y3ULkDG8UUR7usEZyy8mq
 sLcvoQBs8+aLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:12:32 +0100
Message-ID: <20261206151245.2954955-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151245.2954955-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGZ3KUeerGUdXN2sHyP/w2CPnuT9TSoiYtSDtGERfLy+nFHpz4KzRD6c9USfVTeZymcO2UNnIpBp3u5h/ioMxazSxYUcRNZgsQhzBfW9wWAsP4P1PV5U
 lpzf9Wrc6vJzQxZ6CuTOfybXJKv47L/3pvTsQ8wDsjjjlPTvLRB3bLcP4MJRnUPKtBZoNt6QZHtY2qsRsI2ades8E+wEEtUbTYHaY1wQKRy9MSNrcDNq7EoR
 hi9XSvAfeTskE8C05mXs8WhUXulQeG8c6d1heZywITHY/orBsf4cW9MBv4NCs/3j1cBHEnbWntZHMRXuZFivZkJRHAvjieRcilVtdV5EUW/R3Vbq6zrltMd2
 Fi+5cQJ/I2cq0RLQye//4po7ZvBTHTUaPaqHbJsOL1xWEtuR1yUhUTtGUjEjZOVNp5/TfWLU//YHAK06lut88Gk/uu85/5nduHObw/rQZzyCq9QXE40iVWXT
 AGgQGaAFJ7n7LopGUNl8+guFY0mPM5tD5ywM/nuyBvFYe4c/1ppdKvNsTJioyQLbjWW+rkkFowuDt9MVSJ/FUWm3bb6RrYQKncQCB/8haQ3Q2MuJyfF475mj
 rxjUTZYx3faA/6P4k1dfwNokQTbCp3unU/0g2QeGqv7ktVGfN9dUbi+v40bYUJ3WgXpYEMgwbjcIsS249CLbACO1jke0Jnk+SlZ0C4oOTAjlYbX42Fh+s5RG
 BremOnstRT1zcjbkVZlNguJ8qkwgw96wNv5xXgqPW4fTDtuKqM0ZTM1fOB1Qz4g14vhDea+ou+o6qAW5FH2pvkBoii0DwUnjtMRu5er1fA+bWjRrivHY96nj
 N9q1JEXmMcOh7gr0FC8KKjOmBn47dzupNmRx+SsGGPSsBJb01H+PpydIFxJZpQbcQ/YdunP7Ny/jMSWkXB+97t+qLXtohz1fOcfGn8pkKkRDYjrotBSCJgGl
 WLcb7n0nH8u9miOHCQ2SnAfqjlr302FM3NQwTmK4l7uw02UTGwKHHCSplmfXh+XVPhvwA18sGghQ6EKknmvDqlBahywVCIiV1xPfWabVX7mV1deTj2XLNGfX
 G33C9U1OUaLvobABPSFBlJH1h2bx8vaojCuFd2yRt5sX74Q0uerWmOpRZq/3SOmbPnkzyC02U8l0EpD2MHTgmA8drDf+gYjBAE+tJOj9F0Faw5OtMMEtHgpg
Subject: [Buildroot] [PATCH 12/45] board/cubietech/cubieboard2: use IEC
 units in genimage.cfg comments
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
 board/cubietech/cubieboard2/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/cubietech/cubieboard2/genimage.cfg b/board/cubietech/cubieboard2/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/cubietech/cubieboard2/genimage.cfg
+++ b/board/cubietech/cubieboard2/genimage.cfg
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
