Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB50D606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r3sMq/4t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JWaOEMES
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A71A56069E;
	Sun,  6 Dec 2026 15:18:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Ill5HnJPGH8; Sun,  6 Dec 2026 15:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF8C560673
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570324;
	b=ehqU9w8amvE9qQNMdKYalX/Gf0nuG9UgliKn1ru7oc9syF8+6v3lbqF6lCSuDrB4GMUJ
	 vjKPeMnLFyDqem3zNSEbWpxrixhxofo++qf9MzaxgddRtkhouRyHKfTGFlso8zd3Xo3DB
	 Ss232CDI1XKbX5ThA/J6smGuDL+MSiObxI01fRBbxOzpZEZpF91GtX5OZQ8J4Zqop+HeV
	 bBm7LvoAB9utiWhvqG3hf/MBr40GXzrDNYLb/2Jtc15GtS2o5yOqLKhKyXXNpzKPlZAo2
	 fW+o8najxUcWwHeqHAJUlbHqIS37NNrvhv3yr1zrgUO/W9P+cD6F7gXiG4TXW/XydbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=R2/oiCQUrnSknslx2OGEA3QnXhs3N7ImE60KNFL9iTo=;
	b=dKeluJSFchLvcnOJ5/z1Imm6FL3Q6F15+jsEqurZQqsD6bHfWH4wzvLfskgkxF2edRIR
	 NHJyJJC20ONcFpCjtoqNRHFAIZxjGGA0ZXDTT1qBKCBdcmFaMMl4srSNEyRy/ens69e9n
	 FN2mFg0OIhyIKBpaJISqb1fLXLnMkxIWgw6lYqW5y9BAmp9E3ZGwJ69Ar4Y2q/RfhP/rB
	 hWLixDmAibHtpHjXZ7cMiwSQ5KbGRRY5EWGo+GsxbF++SKlJ+xxOb/5/d+MdBd3NFWEfh
	 gIVSPz9nD0j6AW8UZ7kta9bYrPfIg45H59cnSyqi0oMzD2I94bf8GRIPKn7A62JD3gA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570324;
	bh=R2/oiCQUrnSknslx2OGEA3QnXhs3N7ImE60KNFL9iTo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=r3sMq/4tINtimsW0zCnngSBzTN45SkOHnClOrVXy05w/1cJNk4sfjP5ogkfHcRnr9
	 3GOVVTmELxKLLUBX83ozjh49NbNYvVeU47I282Yefg0pRTQi1Z/jT9oYto6WTsD2gz
	 EeC64XQPydMBEvFcKqYXhz/fLNA4lph+FVk46jWddHfXePROQ3wHGGOv4shV8FJmP+
	 usESRxh9UHadslInDrNMiGPe9rp9ZW9tm8t4fg4bpr8V+m7/XOXS5tzMNUX6B3rOjI
	 Jkhqhh4mqfDJcsx8XSrPWv+kGncqCN6FPmzox/iAVRf1LEslKdxJnLAg9lvT+bwYTc
	 TP3Ry4jJjMZ8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF8C560673;
	Sun,  6 Dec 2026 15:18:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C393D2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B603080F7B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xuF8ZgKoZtKG for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:18:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8153B80F8D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JWaOEMES
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8153B80F8D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:18:41 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE0cxucN2mE5TaE0cxh93R; Sun, 06 Dec 2026 16:18:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570318; bh=emh4jEFU3eFOGTNbHX0D9eBZyOEUgWpTVw9+2iEsfik=;
 h=From:To:Subject:Date:MIME-Version;
 b=JWaOEMESJyVncJZhnntLSqLuvfD4nbutxGf1fyzs3YR8Dg2mX+dgIMgfMrRXdvEg4
 L9B8fsWgWrG92/MDrqBHnX1qpfiaOy8nchme6Eb/LW3MSkgu8AjyfDgqErm1h4qsCg
 VIuD49KOhr1dpQnoiyo0JNYCl8MP2VisR/l+c4L6rQW7Gd8B+gOOykVSdDgNnncqwV
 daikW0XX7hVJSq/U26LRyvKH+OWoFEzI3x7gCwVmwEV1lYg9xnrp8TcG2tyrsELel7
 OsUnUN0ltDRwONcSwW0TBIza0YGgWtrP07qPYdLZX5tmdqwfm0ccqenJaRR4MKy84I
 OG04bLby+3fOg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:18:33 +0100
Message-ID: <20261206151837.3237520-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLpYJk20iZCgMjX3kWwdWSE4HaLRiIX2o+F7upjzPLryOW9+N/3PdnFUfHrYo/MULMsmdaQYJH5dwiIXhYvdMp13F6OkOIPttA4EGN/jTynB+7QD0WVx
 iM/+mXYcyKJ1Gp8AVHeiDmd7XQ4xTHR1hPg2cBvPBDsSlMQruTZWEUrqejdC/nYSvFMIHJz6N01qfQgZUars/rULu1U4gnzwKwBV2vFqdBmoQsD+WEOVKdhZ
 Wxq7cHoPgFy15MUGi7/30Yu3xS70a6Xr0DhP4LkkEnToGH9l6fGmuJ8/enjQwlT1TQOTSBOG6I/4zdg6GHIEK0jrMSmqmLrgq4AGwjr18tFAJ0GsuzgVRcL7
 Fvd22unvzDV9jkN948UIr5vJ8kOE8fqhp4x8Q4KWgD7tjy5s/14Dnk8E/B7uM/L2xWV0WD2pxioZWENSpfdKeKvUovAx0N5ixZTrSeOfS6HR3STZYui/Qpwj
 7BscVWrRwlyH8Dcfbugc6NbAobGfguBwuA7FBwonNDYZggH6JOuPkXyqrL+WMzTIrA3T+Iad/fCYzf/A4e4n528fbZnJjKyYqbkJLjvrWmbNk8do0W4/wLHC
 8OLtUR9HEiLw78xVdBjT+e+GMZoiB2tCHJK92hl1Hsc/tiTpMLKeR05n1Ok5wRiTmzAlrw+5RhiQlG0grhSoSrjE+K32oPo5jtj8Vl901HYxvWZZ5RCHESE1
 PjbTS+jBKKH1AlMu2Fe5ayxYsNBZgeDm6y9JskNXShH1zxmIP6ujfvsKBHXdaFLDyoc7Tw9GSTpyGPnzmjc6AEgnBO39ffFyNwzdeUUTU3oiDrws5lYp5HF+
 73KtiTjUy9dd6CVoszWryfD4JIs/OHyM/z/bZdwZhwhYJT1Q4mzKDXV+eae9q4bQd+Kw/tVdgkX9Qxq04EmRwenSErB+jKlYsylqPWPTRCSiAENv0tqKB3az
 X8VFtlzye3+GGb2jRmgMo39aR+7fzdwUOQ7VTDr40NhzKb1UalrZMZN3aIT55hSWjRtgPdxhr0Vhxf2xxFzRec8pg1rHjXZkw285skdw47UCFIYGw9H7NcEG
 46Bi4L/RRbXYNy0MuQ15HBOsv1cBFOQACJ3cy+j/Va/mmU3hmgJs72ycqRFyLfTH4tnyuX3PHEkCG0wfX2r3EgX0TXqll8fIGbvHKRxw2nMXHO/fUVOBcE8b
Subject: [Buildroot] [PATCH 39/45] board/sipeed/licheepi_zero: use IEC units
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
 board/sipeed/licheepi_zero/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/sipeed/licheepi_zero/genimage.cfg b/board/sipeed/licheepi_zero/genimage.cfg
index 8dcb2e708e..1697d3ae31 100644
--- a/board/sipeed/licheepi_zero/genimage.cfg
+++ b/board/sipeed/licheepi_zero/genimage.cfg
@@ -19,7 +19,7 @@ image sdcard.img {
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
