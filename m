Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FA5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nsK/zOgQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKHKaXLV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48D8380CD4;
	Sat, 26 Dec 2026 16:39:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id INgx4t8a_MoY; Sat, 26 Dec 2026 16:39:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5C79780E07
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303168;
	b=jgAjaHpMeToxDvse0VGjEW0swUAdqGE3PYiwiHdoCA/IZNXpzQ+urmJpFwK+8ga1A7nw
	 z1szYfSGN605aYNhSVHd6o59ArVw5JNFczGAqj+Av58BeDHnnH4vBkD5xOGEKyQJ3xH0p
	 Bak0gzVpd+KTNqABuDGYPrhqhNch9MOha9Hwtqj1E2uCZquwodlJ81vSvnKobVW+eib21
	 5B0h5W2MyjZvY7Gnx6xY9DanQDSTh9/VXOBxQsToCJ+DHDVQ9WDwccpJA7fV0bYOshSxZ
	 1ak5yjCfvEgD0G+RPk7RDyZOep6khMsi0/RmPSVk2ral5WmisxPVjY1pQijN7LsOGxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=T1hKHseK68E556v5+3BT4YU7LRT4cOO0MzQn/C2ERAQ=;
	b=iPhE4O60/t4CY71Ic7Ansyz0vMjgq4ny4L3dhtBSd7+DLUefdC0q+CDJJaFaTyfQER/F
	 09uv0KBkKwXdlbkb+QLxa/t+DWV0/Iwz0+0mB/YB2ZF3q9aIH6ChSFQiYR5A1FqYJAqyl
	 i2qi7/p7J4t1A8U4/P2DPXmoTGDQIkGPImOG5P4LZCDtkIC1DCXnMw0ePALYyVBWPhFoX
	 UFyw8TS3uA/Pq2lKnMAzON6rqfqfYu8qu6bsXt9DMEe2xEGADXO8NAgdRZzCBN2ocrn7/
	 Ktc5Pb1T7j3N1PmjkWEdr9n7c3f9J30Yqd5m5zMX4yjFcaH488JfsZd/njjiqTYSHXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKHKaXLV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303168;
	bh=T1hKHseK68E556v5+3BT4YU7LRT4cOO0MzQn/C2ERAQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nsK/zOgQdVDR+jOhnxC/pVyNJqSaZJ1zL0asRDMTBO/Xxu1d4rJE+Fa0sh3WMqVjk
	 XXl+Lfc0EW9V/nZNNFXqScvI43l1Y3fXuPYSzo4I35FmgGLy5V7JQeajcs00bPr8lv
	 mT/UH5OaPvg9Aq8foU6oJyqXIBdOb2yOUY82dWQAqqG7Wgp6oZS6HlBmN8yc+gk0Wd
	 u2+xi9dZtvAmPKwCKprYRDvJBp4LIrP/+U5D9JBzYkOkr4DqSL8k+c2InKhWQBVooC
	 1hO4vfiLn214I4pLnHRrpD1wFFqx3ow8BpFNXnkNJF7dxXXchXPWSh9YNiWScm06Zm
	 vdR6L2GKblFQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C79780E07;
	Sat, 26 Dec 2026 16:39:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 07A1D266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DFB1580E6D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AsfmnnUWqTBg for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B28B580D0B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AKHKaXLV
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B28B580D0B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:23 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so21715185e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303162; x=1798907962; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I+XzKjjHfBZo5Opdu2Jqe8KFvoZIXBp20QO/4bhiK/U=;
 b=AKHKaXLVGI+v3wZAMht7m7gdas7WogGrVx1lQqKctV/1kxW6BFoOSTD3x4898qEo/7
 JZ6Ud3s1XIpVS611GsXOEWHAGF4jxstFShuJwzOEcnSjj08fSMD+8t2hUGUgsflj3SnO
 WuQav/J0hZ2o6kForoZYwpkGOEfE+9juOMVWn3NwciEKO1cvSk05MpNqOk3rpKSqFfms
 LSHdE6YzNw2LdNnfAWq4ZWWFD9rZULgpRhmvfLrIIy+QhKAbX8R9KlGBdPLB3XZqm2jy
 P1x+H2kKam4jrix5eJdNQ8+xQ/5sczH/SlsQZFvraBR4ZipsfiN8W1/9YSOdb1CsX8G8
 NPpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303162; x=1798907962;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=I+XzKjjHfBZo5Opdu2Jqe8KFvoZIXBp20QO/4bhiK/U=;
 b=E9PG3Zwae14fopfjEGbdqTHPhBa/EORY30IgLpRL0gT1RXmZeA8f8XeWywtQm27giJ
 HmxDRzzerzJKIRNdSNJ3Yx7UlBrmb/9IyX/Xe6a3p7NLt63g6cD3q7adhlw+kqPOdtD1
 Z9Iq0DEcJsww4Di9dSZqci7p+2doFd3htA/SBMDv0ZsHkRwqye14s3HUbGvo89PXYDqB
 ZCMgeKgWNf2srLbanWWoBs9h9qWiTFf8Yk2+LwGN/ByjXIbGtdLxrF/WxW9MwlxPrIJ4
 4LVa+j6jSV0wuwGY/eLwL7OoDvY4XVxyBZaciuJ++kMu97sDjGhaZn7RWFrHQz09x5bT
 w33Q==
X-Gm-Message-State: AB4q+uEpDT1f0mle595lE9ahlpBaODmPgS6Sm1ctRUpn3nqlS/7/liy4
 d0ghYQHLQ2FxEQ7rJuXPGbs8D21S+m2tA9T1FgwpZHF20zAAjI8JLp7pm8aXW37g
X-Gm-Gg: AZFdTZdcIL9VluF9EjhMkaiXOHbwwNq9LQKOF5FKnzAcJ/ZTfoc72uoFDlFZzn4XNFG
 d3r5SfKD1YGROjHsqnAcIDbawNk5d/wM5LsoJwbanTAzENOtOM5mjVMPx8vp2xCLtcH6mskrFr7
 oisKrlMQjbUQfKrY/PVLT3DYNQx1Gms56BoTr8R9XHF46aAjh9r5mRp6j7z3v3Y1de9VezsZ0Pw
 DeYyFO/dEgXttNGebub9JYTOrVetkXUfeMjrK7vQwpd/cBPreXWqeroDu0N3NQ49DjQ2o8eFNI5
 XaD0rUYQjpN1910NWUyQHJ5P20FQ8BMgSDvf4wUhtRhlAwv0EpJoO1+byKokhsFvevK0ZfvgC+9
 x+aI1+pWd1qk6Ip1qP8SMrC2hMHKHX6BoNhZLyzvd6aTI+nVqTE+78dy1/1/UViDZTW4+5Jsjxj
 k362BRGVJ4BZ1oHhp+/nk3xODpfrZDYOLQRe1Res+Gjk72gBxPIaJnt9z2GiVjcc2Cm6GBmcYwQ
 4rWuszC1pZPENgL9hKkRiIyMfYr07KnDS4ayl6lzimMsRDAjm7uoEu6NlnRi7XEOKp3+L3K8oWd
 dAECd0ZviOhFvs9BXxAnjt33GAxTxnnM8NLlhSzLfI4aCVRdgtNIzWOc91myLiEmqKu4vo84
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id
 5b1f17b1804b1-4bdcf85bb9bmr188664875e9.4.1798303161635; 
 Sat, 26 Dec 2026 08:39:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:21 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:40 +0100
Message-ID: <20261226163840.397707-20-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 19/19] configs/linksprite_pcduino: document
 Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only one flavor of the board has Wi-Fi, so do not start it at boot: the
others would wait for wlan0.

Explain in the readme how to enable the common Wi-Fi setup.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

 board/linksprite/pcduino/readme.txt | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/board/linksprite/pcduino/readme.txt b/board/linksprite/pcduino/readme.txt
index 08f380fbcb..86af2b297b 100644
--- a/board/linksprite/pcduino/readme.txt
+++ b/board/linksprite/pcduino/readme.txt
@@ -40,3 +40,16 @@ How to boot new image
 
 Insert SD card and reset the board. By default pcDuino board
 boots from SD card.
+
+Wi-Fi
+=====
+
+Only the pcDuino-Lite-WiFi has Wi-Fi, so it is not enabled by default. To
+enable it, set this in the configuration before the build:
+
+  BR2_SYSTEM_DHCP_WIFI="wlan0"
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
