Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B076D606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aeaRF1/O;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QiE7TlUb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 803C460613;
	Sun,  6 Dec 2026 15:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PPk085KrVq2S; Sun,  6 Dec 2026 15:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBBFC6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569850;
	b=l029NNAzI9ZecBjATVzGuGQgkVwX4o04cMRkWuN1On4mj2YrOnXvh0P6ORMI7LvC5kfQ
	 1XTlrgQudPRXy2otzO1p9j9dZ0Cna02XaIoHI49Eui44nF272kcwa8id5+AZK8I3SsKw2
	 R5uy+PmldodTBq4igJ4V0P3JPASYl2bW0WcpGCymA/8pWWtwkJzbWkjzLCt//2Jz2aYRR
	 d8kzFw8j6GXjLPm3W6sEnBemja6RLZ//k7U58jwi+mJ7/WYKGI/zF3LMbQ5WwUyYVoHrd
	 1ssJGYXN9d98ryWyKovodoNxTRuY5cQZuWDh5Y18d6w62e3ZfYb+3hvARtFYVzPJ+YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nSUnZdsCwtqcCW3L078SOeI68RBXFRGaV1t1vYWubKg=;
	b=CyXCS2KoYC6rEjVfEO//DI9ffrCQYAium2yGUSm0PRRC1+0qouGqwEgj0o4pArZLOSdH
	 xbSqi1sVFfW+VcH2tnjRGTQ+u3JkvKJBsCG2mB6WMN8+pPxPebBoDVGRFNYMFAELNw0aR
	 BnvQRniSjr3FVsyGwZDnZLnyyI1ZNyKIKC8A1EaB5f3+urUeQUpQGC1MpnjOTerkwlxdH
	 mdhlRDkHlZjTP5dKpKoWq+88S98hI9xrgmgeNl5le6efYuAg8h45weUEZn5iJ9D9+L7HI
	 Lcopvhwjluecx9FTvEC2Y3Yo0Pm5RoTFjgvSwej2Z/i0+buXkwlDDD+Mg0ZPHeLVtGw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569850;
	bh=nSUnZdsCwtqcCW3L078SOeI68RBXFRGaV1t1vYWubKg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=aeaRF1/OMzyaQ94IowKmJOBZi4zwjIFl0ihzTPdN9LVaR/MAAyQYJyaOGRdbYcGb5
	 pvUKRCsOxSC0ewh5UPfl950ZgkpTdj2dMtn+55oMryOmOHxbtwCvyGexNHXc08EpNz
	 5FMiNZ/aVrJjp2BGxSb3GD5igQtzWzwfmFvr/vX8dSLC6xzMOX80WaYUMy5Xw3Kqzd
	 At+E+9RwJQvr118kUDOUMNJ0P05o5luQpMGPCqpf7xgkQg7UVG7R2vK65/pSPV238V
	 wvEyLBAUi343HzYaL8QJR86ozznpzrXRS+qpZQa2kcmNxR7TabHO56aMH1wJggjhA4
	 i8vjyHIFMblTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBBFC6061C;
	Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1128236A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0280B80F8D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qx2wa6irBZqG for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F30880F7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=QiE7TlUb
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8F30880F7B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:47 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDswxuZGymE5TaDsyxh8He; Sun, 06 Dec 2026 16:10:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569845; bh=EXOA0P6XpQJzOlk0Qhdvbxtc69/T7Mr7F5uJEbYk7rk=;
 h=From:To:Subject:Date:MIME-Version;
 b=QiE7TlUbv01++zzCHipDd3hN1VkmIUbr2X3gx+0wgs9L7psYyUKHaDXa7NuMbKCC6
 tPBgfPBjXJD6GCMulm/bkJISaOpv85n5vYY2L1bFKXaOZvyKLH0g/QkVOGxmUS+RWD
 SEupMBjoWmlv89gKPAqpwrtkEEsx9eiGeu0kVspPVvbZNVOPm9z3NJr3x1xjK8+ZqS
 BDA0jaM2/hnLvvGPB0+SB9871eOijjC9s4lGJ78B34iRTdrYwwWZYClMYl2lS/uf9g
 aOXv+PrwPIQzEv79lmfoRYZaZkgYSchcRnEzwiNRBSIdZ7W2T0kyPiEqG7MKmPmrs6
 6ApedEsKw7RPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:09:59 +0100
Message-ID: <20261206151042.2857855-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHH3cRI+fPsUzJrJHa1+Nhnc0dWy0Cb3gIxszpk4jbnOCVIZjNVpHKJNDbbMN0Qme9U5R+wO5K+rIGSQpLI7dSYz3Ow6usEz1EBideNSskNjEJaDdS/W
 ZaGyxnlRWcb2Yjt/CT148vZ9qM5aZ3VFuxkNC1/MT+rj3VOgb47FxZSqpb5SjtcUkRgcCRMb/RaDl+QrMyLCwc8UjoWw60TKXzJy2fIaeXB+Yq3T6WTVPC6w
 JuSP/tLUhVNcsRv6eVx+/ph0ZfHJOmgqV2wHgACVXgH32eOfaAZQNyVFxomIomtB7vORaKUuenA+ROJswdSwRhXLLGCVjA4jPIivb/oCXyCwxo6/BaqM64ID
 nD+tDRS7QuSfCacCSwMoW4uWcH7U9infGxl+6Fh4BXAYpxGn7AeajzbDrI+MVzzTo1xr15nPfD0cTVReqYBjBDCD7M8zHUnUBHSvTVSdRh4gxp3sZCkuIaWp
 21JBld2cQeFnr4leOs5DN483aIydmGTMNXnUBco6ZdTtQh8LHQGWePSZukHENymFDLnl9IUFscEZuBLEpFL/rEA5FwTKuzXWqMV01E4NfW+OTmmcnyksO/Ca
 oqDf4g5BbpM3QGNRzoox0FMhgsJKVTN8KKzfhda/Znu0CLyapqIY0MQnbuZXcPtVubdEe6jxzA0Q+bkWwU0/N4hqqSsRYXIVEmXomrGZ6rFO/5bTBQPEGhb2
 ZLMDYnSN6KRJ8WssQTaj0Iu7/nL1gStFGCAsvAESKtnEiqOtWytfmmSOwXI41w/UYHAmT+Ar+/8VFujbdizwzVvSgjaJkGlPV6IIA24z4UfCNLfWbHtEamgS
 QkU8B0qxN1yx1dqNGP7xRAKZJeBvIF3A/16zLLNS/b5BzZIyNNylUKDMMcLidjYjkZJCja5BMHXLfBJo+F4QDrRaX3SFiYnc5kJOYNPUHeS+ufRJUVT1DcKi
 OK39xBJLfmPPDAy65gxz0CQyHfG6U/TGncksqYE577+rIA38QD0eZIY8Jp7cAfHi/06jOoutO93U1tKbzHRyY/cvadkCUXazP9HffZ/v0632eDhjCxBinH9k
 zTa1kpOWG+ptyENme0B6OnOqBJZdMndPG9NLbQQc7EJ7dMZ5+RIXVbQrGZ0dj27W7P7VvRxfNKHZWjGoBWhL8WwE9xY8Zu6Xa1M90Or6Jj7NGlqJyr349wwh
Subject: [Buildroot] [PATCH 02/45] board/grinn/liteboard: use IEC units in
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
 board/grinn/liteboard/genimage.cfg | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/board/grinn/liteboard/genimage.cfg b/board/grinn/liteboard/genimage.cfg
index b502a4a54f..9e061c7de1 100644
--- a/board/grinn/liteboard/genimage.cfg
+++ b/board/grinn/liteboard/genimage.cfg
@@ -1,10 +1,10 @@
 # Minimal microSD card image for Grinn's liteBoard
 #
 # We mimic the .sdcard Freescale's image format for i.MX6UL:
-# * the microSD card must have 1 KB free space at the beginning,
+# * the microSD card must have 1 KiB free space at the beginning,
 # * SPL is dumped as is,
-# * U-Boot is dumped at 69KB offset, as configured in SPL
-# * a FAT partition at offset 8 MB is containing zImage and dtbs,
+# * U-Boot is dumped at 69KiB offset, as configured in SPL
+# * a FAT partition at offset 8 MiB is containing zImage and dtbs,
 # * a single root filesystem partition is required (Ext4 in this case).
 #
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
