Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE61606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IHnckRzm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CokDBHHL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79D9C60613;
	Sun,  6 Dec 2026 15:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dyK4uQQLv9If; Sun,  6 Dec 2026 15:11:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93B4C6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569876;
	b=a2GAp8EZtOq3ux9A7WMFt5o3Nve47tfUJ/yhPYc6wwctGFbKAKb2FmYJCv2hlnchwexV
	 BJUpYTsLGoNi4fhM7OUkjwnmevrpkkLR660MuvhtYwVv/kZ6Gi+H76YrdQQE0sQEDQRQq
	 AevTPSX09Dl2sOpxbBcpef47bCW2uXEwmozk7bGu1Csmsf6hbIHDiB7hxNIg8Tc4kYemm
	 PPP2Wiuy3iH61UXhEhGb5M8gX8n4YpwpK17KTdZ6+qVU2z0BRj5b8nMEhHiqNu4hMEssx
	 EOOVhxk5rX/Ox+qav7ATJM4ejFGeRCCICIQR/jTBF4tdor7MFiDNSTS+pDSNm7V22YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zXTup5T0h5OVPgeLqpSHZtbfFs0PdAW2ZqJdeTC4d+4=;
	b=lsy0uHWHNe6K2U9tTKX+C8ciNvtRbFLAeuSi+bp8SGuarFV8IGPJ9VGg4tQyAkeRqlvO
	 FkqXNoL1SSXrVoCcbGtewBYKysU2OwpeXj3hsztCKc+CgdDJYizjTibkzA3rMkuCwuQNm
	 JwyQ6F0xJz4zSpwIywhb2eMvY7QVNH+oULtbgNBSf05vSzkQV6FLWCOsYbnCOgyjN4NR5
	 I6jMI8WpalnFvyqdyApYUKvWTS6FJcqaDZo/YXBgecvy2lWQBMotrtR6mpdhz8QTMCca0
	 SyEO21RVeUhTnxbyKpi/PBh4LvGGs3QweF80tdqJrM8eSJeQDF9gzb+4i97KrAGhRAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569876;
	bh=zXTup5T0h5OVPgeLqpSHZtbfFs0PdAW2ZqJdeTC4d+4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=IHnckRzm1hsXZyP30vipeHEDeAnabjCi4jyHqnLcS9OPfFXrcW/Dv7E0KtMk5UdQe
	 qXSeujeVJdPAtWX5leNRdQ2rTxjtIMHKorS+oGf0GDWgO2D5rgwejPEJcjigONeXXB
	 KPdsmqb+pB3bX5hVjIwufcRI1OTudlomTkWR7oyDMaAHT9rHRY+MQvAZ/+5iH7Daza
	 7M5u8AfqUCf09yz5WBswUo3U6+c0+pAlDUNILHc2TzqtFZ4sILxM6Sx9LwRVyqKzi9
	 lk1/Ai978z0zOPAAq/BsZI3uwlHC/Su0mQ3Zx+VU2B+81DEw6yhlj9fHMOdbC5lR0i
	 XmEgb6/KLWeTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93B4C6061C;
	Sun,  6 Dec 2026 15:11:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F25A236A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D882F406B7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5yPNfXxXLAKL for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08305406B2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CokDBHHL
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 08305406B2
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:11:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDtSx2qWqW41baDtSx6bVX; Sun, 06 Dec 2026 16:11:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569874; bh=KYVk+SKTAqIKB79kQ8+9P7oqAfhuDsrPnKJErJBbBjY=;
 h=From:To:Subject:Date:MIME-Version;
 b=CokDBHHLJ0WC+I4utOWKwTvdcNmlvChBZuuRGQPoXvdsN1wGo+EdqjCE2BWkGowCJ
 SziqhDNK597UFI1ajuR5Kz2TeqaoEHnpEIJ9id8yjMaxsfedDPzGwE/AygD6TiuS5P
 5ZTYB+h+T1asulCY1gpbYmzBbcK405R5uZxVySuWyeIjyEvQcHrisB+8UT+e9bz+Yp
 tnPeCYr1lgUvrZxo4jZcSNNO/73ejcoB7Yj09pkUSwCT82bTLOp1I8NyJxWXO5FZmq
 K3yH+8aGsMIVjXpSfS67UGHEq0La+Z8qG4LkwasI9JwUlbjfBQNaK0MD5hsjYz1xmm
 WHQao764BCQww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:10:33 +0100
Message-ID: <20261206151114.2875348-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNzfT07peHAqlxrz+wazniAywWrNlNOd/ANviapWF3yuYT5YRXHVjJn1dcV5E2HbBb5e+QoRwKskhtkyPmR/bCZj59b5sqafJpWOuW3RSFE9bWqCCKhT
 KWFga19z4dvQgi9+UeGcAeGV/8WpBir+gP+Aft5u5UDQ7oqy0GwHPJv6FMamKQYr3GoSI+l2cjrZFp2i6qk3chUBFtjKx51dYSrc1gOQB5tlQEBfq7jKqCh3
 IA/nc8FBdYE2KqqJN5ITPZs5kyVVkIbVhm2JnEhStn4zNLheslOn/RGbJQRzyq2z1DA52Xr32NSfgZ4/RrDuOiDy09M3YVwSBNZ/EmVOcbsQrjZboMmVw+Ds
 Fw02kJ6LeCTrlx+OMCs61kvPLVijIGiNqB3mjYqxmMdkYCjnYeIqnoiXqe7bq39SAhlr6C9RvNFegR24hSGX/s82gUIC0Yx2/SYDyk/j3Waa/0xjHOiSNE6T
 Q8Pz0bsV8Q3cslRXkTLWv3Mj9OIG7wM+160UsV0pQRcCbKAFi+Xi8VEMymHGG4bTNEjmFYPpjYBzFItQO9gN+yI7BDCvfja2vrOt1qkS6JJ8iAqB5HwUe8Y+
 JvDF17wdC1LWUYJe0Otbwevi5GZh/mXwgBX+epLAZDKwpxIOfzb5gz1WeRFseo5eUCJisD58siu4F88fDHnKARAjS14iZBeRNC8z74OEbdi911b8pLAA3466
 8tyGziWzGkCWidi90sQuZt62dVdovJTZ7rXwOib7L7RiSrlgL9IScHAVXMY4wKk3uBIW9UocBph5hVJ8jgKqT/ybIFgRv84Mo+eHUEeOt4vjsYdJfyqftb6l
 FCL9kAv3O6BldFbPRrl15ChveK48U6r3tI4lf0biNaH2jsEnx7Y1T+v50RxYJWy/ZcH8bYUdOpSehTQaJJCd0nC5egfOGFCuNopM02u+1jG5FAT56z4/Z0aO
 JLgB+KF9y8sAzbTsKQVR6E4+CCnvsJ0BL8RFHgNbstFBcyGpQEIx1b55+CmaOwCSuWjkPQAR+qKc/ODSMFc0jwMD2xf3Funi8NPjnFTItl6zOdqndLandE2Z
 DPWFNF94EARRJoIt9HUuehhSGh+huTFsvZ20bMxUtX0R6vuc9vlbWRFKfBzx2nJrb093Ew07ygDLzpb/t05yghHLSUmQkvoPhPB3Z5OJKU5P9Ycui6jDXeF3
Subject: [Buildroot] [PATCH 05/45] board/pc: use IEC units in
 genimage-efi.cfg comments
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
 board/pc/genimage-efi.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/pc/genimage-efi.cfg b/board/pc/genimage-efi.cfg
index abef211ca4..ed61f6f62e 100644
--- a/board/pc/genimage-efi.cfg
+++ b/board/pc/genimage-efi.cfg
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
