Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A060B606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxNCzUuK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jn70y1DP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63491606BF;
	Sun,  6 Dec 2026 15:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VJO7gKzimLpP; Sun,  6 Dec 2026 15:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33C4D6069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570239;
	b=Fdotxx9UI4zqS5qJUamJSZaomhGONuEeUERZD7hSzbOaq1euwWQUYg784jHzhz8QgDFR
	 amkq5LLihulRq0nMDDHiu7YlihWang3NqgqiPR5qSuNAS/gM9tWSZoXV0WQ1lOoK4wjvG
	 zOoUFjaR0e+juKo/NkmsKNSBv1746zup+XdX3eWodKK+RT7HcH67qMeHiIS3qlUqOeGAZ
	 /L0L3+naPG3aPd9NqAkwEEroU/V6VbV4T0kZ2GhYcCh3YpATTGdzPm8zV83yk+E6BHRYv
	 YwCh7E7dAbVkdxX1xGBSVllmt8RnAKqD8OVVGHXUpBHj2H/b6n14pryqeKvKGncuEcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HWc8daZgRPDpqClBzZPWiVj2LZuC0SwasQl7dvrZCb4=;
	b=RYb1VDZDm0LasFgboOfSfaVGawDhvf478J6uvBEj65+iNmfh0nA6IARIW29HPNV+aNYf
	 kci3BoN8+GY3d+eaBaUe/zDYo+P8VZUOcqdCGjqFrGS0DE/Y/FOjurHGvinsPQxJFJMCl
	 /V0m+4kFTgJBh/vpC4ENPZjCDSO0Ap1mhWkhAQUlPoFZwENl0HoSsHIit5ZOM/LET/nlV
	 X8Ans5xbn5tjdejcMdgyc6H5v5IfA+NEA0jWvRQwRJrWcdwSTu6bLrdCiPIMhNFVf0iv+
	 xmGzt3Pah0G9pNjKnge6ibEbE+aLfjVMABsLETm91AUTmyP44+zzNoW5Jh2UstpYNqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jn70y1DP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570239;
	bh=HWc8daZgRPDpqClBzZPWiVj2LZuC0SwasQl7dvrZCb4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PxNCzUuKkpkH1VAY462BmVeHqAS15mvy/ttVvjrUjOAFzBIlHrZ2ZdG0FdlQ7DCrP
	 3gCn2nmDeul7IUJlK8R/qWpC5gcaMRVx4UZ1Z5+7lAYRCJAYamet+m6d3UxoyIsXgV
	 2d149bRcKER+2BiVl0qdXo/L1VBrBfTAdSexqCneAriepXkQ3oopzUkqYubv/m5UUw
	 fhs8xq3yp2LdQPiQg5GtCBymcnUIQ3qp9/JqvHBGTRr5bNDrOFyXABr1RQa50t28Dn
	 iwWK4AzBf+AmFbViKHfzAtk/XJHFsQjMeceyFUtJ6EIoDYry55vokBebSqQz7EdlMa
	 h5ZO7pMXmJgew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33C4D6069F;
	Sun,  6 Dec 2026 15:17:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FBF276B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 561B46067B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Oe1Ge68ezk2 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 659E6605E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jn70y1DP
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 659E6605E1
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:17:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDzFx2uEuW41baDzGx6d7c; Sun, 06 Dec 2026 16:17:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570235; bh=CXwEc3vXRTaWLMI5lr/UxaI5WgbIij9EjeNHyU/JRL0=;
 h=From:To:Subject:Date:MIME-Version;
 b=jn70y1DPe3dwN6h84gXD1N7ZMmUTOa07ucb2rIj9titwOKOk2bcISNGbgQer5IMzx
 BopvARygUJ2ayKu8XQMOU/0a+unijebzy/UnRKmtt2hfBGMlWtY9qqzkWht9kMy+fL
 HXqu0w9auztKUS5+ClJd01kjo/fYpemv9EOdPFjN1JFAmPcicKP6baTy9aT6HMk5oL
 xfUccAFs29hbsekfGixbRUwDy/wKFzLTrVCRk0lcwSEQSqOVr9M9ZkaSye8Vz9D/rP
 dVithwJciN/jL1EKMGLaIXPZ+ysUSlUDleY8NFceNVQ9d/LCQSjaiNaV/XQrA3lGuX
 aALkuYHtz/YVQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:17:12 +0100
Message-ID: <20261206151713.3230143-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151713.3230143-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBoFKzuWO+t6N5gvkk09tvFhoJm02XaVQ1ytdwhLSVmSfnLmqmL9nELrHpL4sBWdjCQuMC6LarrgeAieuwCj/xwZMcB2dJbMF7Uodlr2n86+9pGqtTWZ
 jJHpWrh8r/4xvntUKXKojm+XiIMrz+d8ZEAwxRVRa+fkgne+ByS0jLDyCFU3xRBvIuGLrjdPuQqu6kk60CXXj4TNW/5NukEIN0bccFbFRkeY40fvK1N2sgmj
 404f+rnTs2EYytsIZPY3Ek1OjU5BH7loHgBVsjHOR6U6n3+LTEaNelKftVjGVAbZzt6W7N6zGMxL2tbY1OJd8DYbQW6ZvuIafmDQgZze2QStwubS4jS/Wf+V
 NFZKHUtvR3Cobyg8poD/k43R/ArsdjRbEhEWZKcVMPyfQ6fWpAdTtij8HWZ2+haMkX+aTCFi10RdgiinvFLgFKI73WaQKCzi6tGgDrk+iX2CNh5LywABrdTk
 B/O783G1JbFSOAbTawvycxsAEWgeR3xjWNqrgYGiJwmEzMm2KNOxyiYjUaUhl8pIh4qfeaOYZ2FD7znL9A1uSOHI26Cu5Tg0gifvz9A1XzeVQsdUiDNgztRu
 FX4YE3t2LKDCkr9qqZQth0Tc8Guk4kEsDm2i09kfg4/T/AO4yZF+krPTuPuIHqb53rGThrm3TJS5fWnwJhyXuZ5hlL8al0vUmDXDPtvbeTPuIPkbaS4Upsql
 33YPWkk6UniCWr6wmPKFpH0/chS3kXP5vvezXx0SOJcZo6Et941sjN9wsZdxFT57Wj7QokH7FUsv/3sAUlzXhAXAgS3lGEqMX6TEkSCm52ZCOgfFugrXS/s7
 qfDpHmR5asvrHt72BYs+3U4yltUpajhOPjZr4Go8eSqNmDRYD3l6B/97v90pDMPWDVfTGVK4olHV06mjRxetni/W22xh9XtwHBgTAKLUzlm/fXPdH1uq2GAX
 NmZLJ6yzHYLSRUOC1s8A56ParBAsEpyVuOhG0NFa736AYahcNjPJP6DOuJSU/ZT3X8grkE5XlrJqisCVcaAC8VS3XIz6sGdw+M2xaVqqOwZ3MZsWX+hS/BzN
 ltmnzCHwsZmAby14RCZnFFb+Tr4sglPwg8ngQZYoNtzejFlkzms0L4S/xydqNsSdgAHW5xddbOrcSFprheF5E7sA4xMBZIheCJwQNgqyoHNiFkbrnpB5zo/9
Subject: [Buildroot] [PATCH 34/45] board/pine64/pinecube: use IEC units in
 genimage.cfg comments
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
 board/pine64/pinecube/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/pine64/pinecube/genimage.cfg b/board/pine64/pinecube/genimage.cfg
index 398d45e2f7..1a06110941 100644
--- a/board/pine64/pinecube/genimage.cfg
+++ b/board/pine64/pinecube/genimage.cfg
@@ -18,7 +18,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 504K # 512KB - 8KB
+		size = 504K # 512KiB - 8KiB
 	}
 
 	partition boot {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
