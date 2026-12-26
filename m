Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F9F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lOYUCHcu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIGD/rIS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16DA6605F3;
	Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EcDTZNV4ra95; Sat, 26 Dec 2026 16:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2CBA460600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303131;
	b=Rb6hNdU69E+h67DGOsUJHMHqufqsPDYcsJO24TdiigWvf4wOHahPlc+CffWJuywL7wli
	 hwnrv9i2ZwdYb+cvL2lcwp3HZU0jSfHcz1Rd8tgOaYRKSsueRsF9Z0zhfcoXZ+tNyPK3B
	 B7JLlhOHzmjcKrN//SKEcM6AqJ5YkIM0BakdkrHmWkamfSShOCQG95qF3+AxGqJ1QtfLb
	 NM0azP9lxuJ5BvjYFG+k9zgLHLU0OtORuWN79r6bgMNemLdqwmAlNrch151fuj2xHaW2i
	 9nvfPSbldTygGS2uIMC0xYY/L9RR+sEjvQv6G4P0jO6qRGBQkBXEZ++GOHbodwEPKbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gd+3R6ukwdByQGnOlj76M1tCJ6wj916CUHtcVx2b6wU=;
	b=NT/BsWupXzc0mFrtIdacz+Vpyg8AQSFu/W5XNRSVFyrgWlFGvjOujLBNgH6sIkGwVz64
	 4hUZkgua19awIcwwSeAGcVJM3l5dToOf6xNT5s/bMArkvZXfOiAtlTEDwWGOY7mDFBdR4
	 qAjaAhggfILw8UWaolSkHQKxLfGoQGFcoxWlI/qwRWwNy3+AvoqWub6mJiXLqTWV65Zbv
	 zoV30p5GzimY8FoL7klE7TySuGVxWeDkOa87NHA+Mx3kKoPnJ6Fq5QMWv0xp7VxjeJwUl
	 VOg7iHNq5KbHfsMOw5uRrTVSm6stmT3zACWuVVFk4OkA14wpR1C8A8Ycg9e0VBzTneA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lIGD/rIS";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303131;
	bh=gd+3R6ukwdByQGnOlj76M1tCJ6wj916CUHtcVx2b6wU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=lOYUCHcuPRTavQF7qz9V85Gk5tcVTLrZONaTwT5k3H5awpdQ9lUMLEXFg84tZuv2w
	 zZs1nnOPgyX0V5QtBodL5H841JRYWGFG5m+gws0+YlogC4mhsh2QmlQdeOEKqqTo3D
	 4M+GqG5gUFK0CQOB1leS41/lueEx2y2X2araIGyaPsiiOi39t4Cf1KyjBHQ7wnZZBK
	 YIuioUoGPDaVnY12VmqxHv3tbDQ6I+1FSXK7zlVRYTwojz1qNdeeRQ/hHUlcLZAVSx
	 pguwT4ApRpAvosnp0bxqSpgDmmwHK+XugBrp2XUy4WvnVrs3DJK8MAH+BkNAE9xI9q
	 DGihtlv4V387A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CBA460600;
	Sat, 26 Dec 2026 16:38:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93DCC266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79E0F605F3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sc7Ij_F2Tuou for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A2249605E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lIGD/rIS
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A2249605E0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:47 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so37756365e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303125; x=1798907925; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4H1VnP1axOVCIGC5yeHQOK+RytePlE4m6q2QFNVUAAo=;
 b=lIGD/rIS2ZIARuoZsj8aT9iQ/q6LtoSFMnZA2gYCKOEq1tQyNYGAGV/8t/sBO7C+fG
 dTTk/3JWMBNPttod0/KUiY5TAXpMudkidD6LWT9yV9Ko7hM4wu+fb1DVTib3GBSjq8H8
 JHgIzTVyzh2SHxuLtoFBTcaEzs+kBPvH03+8vdVdFeNfyeV8ALW5+D9twxnIUrTp3zIN
 HUD3pSt319m0D/7Lf1TMU67+m9mExvVeanGtm+cJnI+0AyyWzH+6awcEJh0DErdaNACp
 DqE9H5Pz5hDu98ZDGE6aFF28tOzUy7lcqtIZjdIFWYinUVbad439U4Msnhbgzwk3mZ6z
 uOLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303125; x=1798907925;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4H1VnP1axOVCIGC5yeHQOK+RytePlE4m6q2QFNVUAAo=;
 b=ojEO5mZupsAbSpd7Oxl4W/nYD5FZASBRKngCM54RF6bLUJQFKkRdVoZklqFOp9IYj+
 lFB2jx65stxnf5INIdLJ59bKkaF0SqhsHMlBGPKb7RKFpWDu2oigTJjQYcafcsZ+we55
 6Imv6tvFFMOlemOP/saJ4j3pBlJjJyRiQ+zEHhdJlo0otddam64DUNKRHgjqfhRCh4ul
 eDTn6W3w0NGbAJfJUUhW970/ytu5q67+cHzUuBgOX9wHcVN1rQh7fmRB0U+ANAmx+Is7
 YE2yCLW7b8FiJ7xOcszxC+ULffuPy+lk3N48tA3bAv0U7xXPufo3OdlzOpDux1TCeF9e
 c2pw==
X-Gm-Message-State: AB4q+uHG7BhQAz2B3LlInlVW6HgqUrXnTJxbfCzdQUoQg9qgbhfzSYE/
 c6JGvH+DGRRPMX7pl1E56rORvG/C3rZ3rcfaYn8Ptw8FsDeuONJU2q0RGbUwcI5E
X-Gm-Gg: AZFdTZf0+Fng0JOwA3h0d7efvS2OAopMb++X70UAY37s3WDTxf3m8CjxdHKAuEp1bGG
 0ffpWwisFAulRbjuIT9dAHIMVWMMO2hGmMW5+WGoZCUdAgAIjIri72cfj5tYG8zNPv1omH283xC
 juOJm+P79B2HqiogJT0AmpVMkQa4Ul3ZL04NJEP11tUMvj3yn2T9j2lGrxNMLVV1Ntp3QbUPUol
 tGmzs2UOcYQZlJt7YTxFOz3a2vHrUE/qcPHQbA4lc3KUqbgpLn8vmIBFfKk9qFh4+/cmm5PZBq7
 0pa5uyu7rKS/Nnh7XoXpw+AtFEspFD3+E75sTyXbuLn3VyFDEbzDNT8rWvj5zHNbvRoprMxYsx3
 4AI9rXOgM3oOsWA4iqR8nXe9c1ZXuYD9xPgLXJThc5vO0MP8nbisG4b+2ETeLIb+/MF10zL0Pa0
 yW3uHqFwfEzkaVprxt58bhTYHZE8q0Z8HPNPMjnAaZRS1bOR8sjZFGJLbiAzCDjlI0WV4gwXiiq
 pbuiGgshZ1vn/fa3dNq4dKJA7IIj1K3hBIq+OW7EhxwRp2RJCtPNNyDcP9O32DkMaf17dU3qRE9
 83N9yqO+DNLoQpiI40aqtezZJ/D+a5ckmh6gnq0cXre3oLmdP3ew9UR9/ebeVMbRL6OY1sUgakO
 tkmI7+n6BYtXCTVwIuw==
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bdcf895cacmr244488045e9.9.1798303125277; 
 Sat, 26 Dec 2026 08:38:45 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:22 +0100
Message-ID: <20261226163840.397707-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 01/19] package/wpa_supplicant: let wpa_cli save
 the config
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

wpa_cli can add a network, but its save_config command fails, as
wpa_supplicant does not write its configuration file by default.

Set update_config=1 in the default file, so a board can use wpa_cli
without its own wpa_supplicant.conf.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/wpa_supplicant/wpa_supplicant.conf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/wpa_supplicant/wpa_supplicant.conf b/package/wpa_supplicant/wpa_supplicant.conf
index 2272f04749..eecf0faf1a 100644
--- a/package/wpa_supplicant/wpa_supplicant.conf
+++ b/package/wpa_supplicant/wpa_supplicant.conf
@@ -1,2 +1,3 @@
 #ctrl_interface=/var/run/wpa_supplicant
+update_config=1
 ap_scan=1
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
