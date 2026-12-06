Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DEA606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=adgPIxgB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HmIA4LQl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1D1E606A5;
	Sun,  6 Dec 2026 15:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lhw4SnIFTbVA; Sun,  6 Dec 2026 15:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE51D6069E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796569853;
	b=Uc4Q5OcaDYfdCMV4IEQeANbL94S/6D9k3rQLAP3OOYBGfd4D4jRqx5WkDkB4ygwGUAqa
	 6f7r73BNVpSwD3It552R2b7jcKl+HblxqBGeo7VCgZ9d85B1GUmvUimH1CYkh7oZHBlH1
	 bAQFPGVCg1HIRbzDqn7PUSBkz+yoEIt44rSQcnI7OfuZH3VTtIbZ/Q1pT1mvUBYsOzX4J
	 9YLn4ntvh1oRzaHpIJMozfFzsDyTokZVFlyHvT7uV3VhFfiESCgJ0vaHLHkqj6jjZO9un
	 6YZVgAAIvm12UaWec2X0uZnAv0fYrbuRqoYOCt7LNVoyn0z60e9tvoC/exlDPa8hIUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796569853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=knnNqAHafD3dLgM5uSKqWcoHI2ubB/AQE/QpVSRfoQY=;
	b=bmpLqU4R6aqMF5bv4CKYRGkXrbPidW9/jiZPvrGsnq5F/9KQGx2CGi8ZQCgDq7eIs9SQ
	 aI90hddps5y34Udw/bLY+UfjI3R7bSjh0+GclSwFjI4yzXj3yk6k37L29wEBS7sRc9Oai
	 Qx30f/Do2cR4IxbL3eNAnFUpnBaGttEDg+wp2XOZhqAClOYxn5kSRz2WnaRvi2XUVjSGr
	 YCi9hxHikoqLKh6PD1P+Vct15tOPJ+hbCKY1WIm/ezxqOUdjahDDlIk4Q59oc70Q5bDt7
	 4vQF2iyqeA5WzekGMFJ3DcOWg7DZLepWWy6rqLarPZKcYGoLG1hhlMM5orXGGjt76jA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796569853;
	bh=knnNqAHafD3dLgM5uSKqWcoHI2ubB/AQE/QpVSRfoQY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=adgPIxgBHC681rMXJug4fOSwZEgjE7Je2N/apUs9kRJljg3BS1ZTPXL8It2cHcG33
	 JAHqobt21CiZLueo3/tDCEKfXlCxMkp6te/BF12rPuMAshbZRwpUnjR/0cCvNyBvD5
	 UTnVC4p9Q1QPY6bLIb8qK8UgwF26JTk0ph10slYwOqhsynDnWg/dQsXgsubiDjLQff
	 OhdbBbawnMmqnldwDqSjNxGFd9qYMtEoGU+qAKjV+lEg/MZ8zSiLQyf+oeLhQJJYDV
	 TysesyRXApesZSF1yZfmzAjnKNf3PZsk4JWLkIDtee2sNREacA1dUes93DHbbdBOfi
	 mTXw4p1po4QVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE51D6069E;
	Sun,  6 Dec 2026 15:10:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B3FF22C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A68E340024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0rXCDNXe1XkS for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 270714006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HmIA4LQl
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 270714006F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:10:47 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDswxuZGymE5TaDszxh8IA; Sun, 06 Dec 2026 16:10:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796569845; bh=RR8Zt1yC11HfeBM+ucnYpPCa3IY8uow2k0mHoOlx2Lg=;
 h=From:To:Subject:Date:MIME-Version;
 b=HmIA4LQlO+65Vx0zVMsJ4VWo8dg/wiUt+yVIY6daM3B/nagFGfUJupoIFayEEW6Wo
 Lzyzkc3SUasct4oKKsJ8z+xO9xSbz2sNYwLdAYrB6GUHfIEVQ10ZAERKwF0h2VSaxl
 lnIe0Bs4YqkE5LI2Ksg3iwPlfHfnQKp1eLN+Y88jKPBOnI1F0PzkiuUT4tiQxXMt0m
 C4midM23QPrSlen/fUkUXt0ZFvOtXX8tz6qbG1pSP6/bGiR2r1xbE4crL0KILFg64t
 gImc/En/zvc16KSDmJxsnizLc3273y8jIqCsuN+8kXlRpzT948a21o679/8Vt18wQ5
 hlPs79t1y7rKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:10:00 +0100
Message-ID: <20261206151042.2857855-4-giulio.benetti@benettiengineering.com>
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
Subject: [Buildroot] [PATCH 03/45] board/lego/ev3: use IEC units in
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
 board/lego/ev3/genimage.cfg | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/lego/ev3/genimage.cfg b/board/lego/ev3/genimage.cfg
index 2d4e372abc..5a0fd6df89 100644
--- a/board/lego/ev3/genimage.cfg
+++ b/board/lego/ev3/genimage.cfg
@@ -1,4 +1,4 @@
-# LEGO MINDSTORMS EV3 can boot from a 16MB flash or from a microSD card.
+# LEGO MINDSTORMS EV3 can boot from a 16MiB flash or from a microSD card.
 # The U-Boot bootloader from the flash is always used, even when booting
 # from a microSD card.
 
@@ -35,7 +35,7 @@ image flash.bin {
 
 	partition rootfs {
 		image = "rootfs.squashfs"
-		offset = 4416K # 4MB + 320KB
+		offset = 4416K # 4MiB + 320KiB
 		size = 10M
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
