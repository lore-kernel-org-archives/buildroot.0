Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E794B606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gxUh1ab5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=brurt3ye
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1B1D60613;
	Sun,  6 Dec 2026 15:11:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jRixBwxZ184Q; Sun,  6 Dec 2026 15:11:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF96D6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569891;
	b=suD2/aPQUPOeEAEJaDdyGkoMzvUFPit/ldMR9/5/2M2Ac5xI7T0MbxOSQXqnTQ6qa9Qo
	 DM/eZC+dyNsWDrWTzt5g43CtDA97DsfGQ8Gvs4M6i4WcVVDJOnbabU7qJsS8bb0tRDVqX
	 pBVUPaJxw0UHF4b3v7crKqyrF9bsRqD9PqxsMregbaJYys+CMeMa2ewMgAlSxrprhWlqT
	 kSWTe555lDebZN7Zu/xmTMEDnJtMgGyuWZfg+WI1Zkyh3+hj7rKfqU0uQe7N4k2eY5/q+
	 61PYATwuab/Y3dWz/xCnz2Zbhv+IVfWiTKArrRMAM5UZKx+vq108NlDNS6wnTasLjIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569891;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vmzzldjJ5D4hg9mGpHZPYYObRcSVnOMbG9EI45fvanM=;
	b=tQYRL2CdaFXKtamrJt+Tk+8XwWloSRrjSwtw3E0vIaYtJzxprjOsOxCdWjTiy9todqak
	 bkQ+JD8EeskUpeVhcBDbYluTBJzujCGg/mV+h9hz0GDpyiILj5QA1oeEsjUQ/fhuhJ9aZ
	 oz9kyg2iP0WmPcVL6A+iM3NPH8NzYOt454Qe5+pxTPa8FchQ1/AFo8zzv4kDK04lSzor5
	 zSMmNpdz63iLkZo+vQJAw7E4oRq7zGm0yZxEG7XQXHagtk1uOkvU5ZpNBfoxm69FjXRwv
	 Up1g2LcwvkjJgxlWzUaaVW4ua2wlqdcVrFwdOCfMBckOrWcDzskf+Se8PbvtQo6KdzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569891;
	bh=vmzzldjJ5D4hg9mGpHZPYYObRcSVnOMbG9EI45fvanM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gxUh1ab5EZdL26HbX8qWt3BUmJEHC87xlhjhgyoaQCnZrJp1MZle9IVZwWaGt/0MM
	 t930m75vrSTe3qVEiybKG/rR/ae3iq8uZ5j1+Fieb2RyqX+UbgfYuOiSHAYKNwEmR/
	 NFrDR1x95sNdlnNGo6r4ujrScgN6gkbAzT1+TLxGw4OjV9R8oR1Zj9RrGFC4Xb4Wdg
	 ISbm5fBZAPqjkBGhfniTq2qZN48HVeFGDxF2bDV2v+J4+m56YZRVOrCLGHvoPFHc1Q
	 fT/x06/lKL4wZc8w7QWnkJ0WZfKsM5mkb3d5RlFqUBtuHpp8+D+PuebfP/jXUoBAOT
	 08jvHaABehzgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF96D6061C;
	Sun,  6 Dec 2026 15:11:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F31BD2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E528880FA9
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BzwMSVj1NjgW for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E71880F7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=brurt3ye
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E71880F7B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtdx2qe3W41baDtdx6bZW; Sun, 06 Dec 2026 16:11:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569886; bh=3TVP3vemCz0mXy/zILdMhP/UHyVOT8xKV/MVLimmAD8=;
 h=From:To:Subject:Date:MIME-Version;
 b=brurt3ye9TlZpyP1Jnc5ZKsuaPfeVqeMw8D4pQTFa9e1v2rhGqrZB3O9dqk1ilfTH
 iJbb+FdfY91hvAgG0BeUNZPGViDGX8LrSy5BZiM2dULgLsY1mWF+UNQRDiEgj2Qsc6
 nTroodfeb6GYqfGyg/3UThDI9cXkmiijjxhNDE+kR/vEqo58MyO9p9SIkFwnasuQzK
 C+1SMKB9OyYU55APC/Ccqa7TU8BJFrs+ffPTAFRjB5JIWS9yaSMshyIa5l+G7DYtFl
 uYHKEsrpnr+TiUwatP+uozYvMN0x6PMAp6j5h3Gmok3ld4OmfPSAdFkwsKhXkgGVvU
 nxMCZovFUz6pg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:10:36 +0100
Message-ID: <20261206151114.2875348-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBnYHwhuzbCs9ePqjYw9IKhY06y7r/vfT+A4HNnQzual1AoGAnFomM3wSNno1BzPJvIzItFcrXdtkxLGbnsQEbakEITKnJfu4k0uAAHBiYrYahbg5ytH
 xkCdRZ/g8MuAb2zwyZvtWeM1SMOmS5pWF1K6gxc5H61q7EmKYEolxdmeiFSjxvslPZfJpC8cr7hQud+6QZNJrmf4lEMPU1j0+j3y5rqdtQ8pCFHWu/qFw4pZ
 kQNHAVaVFCjnWX2B///QX4b1kfXrmupmI6GH+q2G47Gk6Rh/U+EI/483bjmZ/R+1jDIkO8aqKk4fTqxO82B46z7dp6dAUVwBXuc9rrSUOfNhEpiEDm6P+Mik
 0wmE9j+9ecvl7cIn5Td+pMI7aDfGDR2wcT0TR1Pdzjmvl8Va/hcnvhb3ONQ4cIBgLUmaFs88168SCfmgTKhRV8V+ctMI/vhsRseuOyMlOlo/UhWj6QFB7XNa
 QuKWA8JlfGlArITf0H54+6DWCPou3FDduXZIMxIZH9kIaZ+f7dQQHdQuhmnKhjUdS8x2QlHIGUgLgiIKjSDDx0XmPHdvHzsPxUyhVfFNwYMSlvssWw/zBgUG
 Q4755wVry+2rFoLmTFNJhhwTl8WTNJx8qu6pUAlcC/vZOmOpbH/Ngx/QD70SPxv6OIHwWXeD6jceWEDsOPvuCHA9UcYQTajkILL8SRnWtzPWneITP83V2JNy
 TRE3ceLudk+i1uZe4pLHi5dq7IaQXkRdooiKaVuJWvZ+JDKwlkYzohsBlDvHbjHAX14hoMdk4rCXd75KFDpl6Rs7n92cVmtpjwzZsYbHoUHPkBl7o1muaqac
 d9FyVWJTBGv+Bk5SVdxSgXwhaG4eJyDytsOLvCk3T2AezGvkFkLXAQ5LoVjnA8fAG2LNUZmyAPamfxaOPUTOhZQtX4oY3EUwZpSe1jmA1KAxYKrnbjwY/ZkH
 PHNIcujmLLB/mJojkYVC9BHyhfgRBPNu04ZwjBOw2cEO+w3jdLRe+szLOEY+eYDMdcUdvM1f0K6/QBJlZfXDl4Js6D7mwMkT6RlLxm+s85X65xf3AwJsnufy
 LdM7DlPq2nGBCPoXVd/BM1iqfCC7L/t9rz58OBSDbQaddKwL5EdJFSegG3fsTXL06EQ19WZ2Mg6g2IvLexYx/BSL6GAlhCS6reaBSFL00kAJfTW8KFuSoAaf
Subject: [Buildroot] [PATCH 08/45] board/bananapi/bananapi-m2-berry: use IEC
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
 board/bananapi/bananapi-m2-berry/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/bananapi/bananapi-m2-berry/genimage.cfg b/board/bananapi/bananapi-m2-berry/genimage.cfg
index 92c8677545..f1fd3ee803 100644
--- a/board/bananapi/bananapi-m2-berry/genimage.cfg
+++ b/board/bananapi/bananapi-m2-berry/genimage.cfg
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
