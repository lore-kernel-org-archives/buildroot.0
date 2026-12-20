Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F264E606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 11:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DoJJn9cr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=FBomTHSm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 77ED040A38;
	Sun, 20 Dec 2026 11:26:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E8M9JKpl2wKG; Sun, 20 Dec 2026 11:26:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0A56406B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797765987;
	b=pL5MTSxGecg3IYUdL1IIXOEsR0hrE59WSFS6TWVJXHnPmBMApculRL8OCnvBLH4RZQ3j
	 DkZDkWWJwLk53WQVrq0SFSxs5nG/lY05WJj71aVoXOjk8HnqwaLOVZIOGxw1Y1uLSjrgu
	 s1PO8K7G+TGBGwfp6umps8yBMd3Vq/DNNi6le171jbFOoLzTWAEn2crscajgDECRlyM+3
	 AcgPBizV5B4GikPfTS/NVmN5KsaeKGXpRqDN7c5PiY6xEsCOC9g8ZrD2APDCH9mebq5gD
	 JgfYrL+ZBJf1T2cpsNYP64kPAjNcFSVMThcspco1WPgNgfCLgSX8MfbPRHsCPLdrlAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797765987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UjqucQV7H/ZQX8x/cRLx1jrHmmZ0hUHaW2RknSvSFWo=;
	b=A0HXCpZ6mozXBuyan0FE9cN0/4NnDLeffmAy3G6nF2Hb4gcYMaGuhLnT44BmwhnC/2Bn
	 TbleHlXWK5sFFZb/QzvccC54OwoQVxkRbUaff5clZ+It8nz2M2eX1SZY7kd7j0r1eoJN9
	 gltp2fBxR+FWR2pi2kLcY2m4rHXaoQ1CP+iJ3HwE+SvD1alC231BCvOcgjtj2n7o9R40e
	 pyVKGz9EfTLpFEtFxFHf62WT37jhwTGUDrpNE+On2AGd+81sZDJSMJcIB3f+ipqSPXEVL
	 +SHzdFT+BWNPbR6BqrKjWb5Rir80uIc08C/YMXHArMLLDMIS7tKH01x1++1R/du5cnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797765987;
	bh=UjqucQV7H/ZQX8x/cRLx1jrHmmZ0hUHaW2RknSvSFWo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DoJJn9crty1Z3OVyoQpqAjW9PYLGXwQkSsrCtk6gOGzZdwyJoah/qaB8/GxGaWxBr
	 oFu/qKWEfq80hWRDlRKg7wpXgos0zY/kK2n2SJ20f2MlMD5t26qFKnGUG7UpkXu3z1
	 z4JstVWG0gZjolhgr2IHq44Zekksbi5yMdkdaTSNJ06W4DM/VoiHAojgPbbGmItAbn
	 KoXG6zw8qb9iJHEy0Egi9CCradd7Gsq6GmI7D8tA9kuaa5jLn8upkuJGdmLS5YtDvP
	 WPpMI9VLAo9D3U/yP3eruG3QOOetSgUY2/KMo5OrADUxbF+aKzszt/cLDFx4C5Fq6i
	 0y9Joz8CXYu3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0A56406B8;
	Sun, 20 Dec 2026 11:26:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C8F8ED32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:26:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C68D84004D
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:26:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RjjYCOtYZVkm for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 11:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8F69640042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=FBomTHSm
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F69640042
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 11:26:23 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so1542345e9.2
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 03:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797765981; x=1798370781;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KjvYU3DEiZgtg4b5892kdveCcRgYFaTayfxRjZCxGQY=;
 b=FBomTHSmulmGs0RIOETbmK9QCVmb/Bcor3h+TVvqvn/3pv0EuvzRBPh672B/tKulvt
 uAckGAu3FiWOayHQmcBPug1lSWjdj+avzbjOnI4vhf6Mhaa6apzMtun8M9e8XQtMVe49
 BgZsoObO0kBr9QTkgoFTust/57wbNimQaQUhk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797765981; x=1798370781;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KjvYU3DEiZgtg4b5892kdveCcRgYFaTayfxRjZCxGQY=;
 b=bybuGAkPs2ioktHHb27ZEJn6/SnHCVt4cYS52YzlIyPhFnZX2CD6NqVH6PjU45nguy
 vPT0wlaQHg4w88NAMPuRt60uxvjiP+SKkfzSMLZpuw4Sszbl8foOA0VccxqM0S67VEtv
 KwU60ZXZ7WE5Sn6N9e8KTRMnPheaIXMC6qRwWM5An6Nk9BV2kli9lHa0X/+iLx9kwll3
 U4HB1HyiRCs3sV4Hn09An0RnJ3qak5MtSUjFDK1b8kl9KL57/tbRaqiflTsx2OoZQLrq
 NhsWS0xQjtBcRFrrF0pdfpmgQKfkF+GoWROMkShi8gyeWW5JJiIq11JJSLLn+1Yxdnrx
 I9yg==
X-Gm-Message-State: AB4q+uGtHhm2cPOM2qUzPY8/CC3NpIvU6+cXbJBPrlrHzJtXEvTmESg4
 tkoLLCO+B8jBJX5JIunaKz1h8vw1iYK7Xe2Yi4+qVxEjnv4jaXQV3hMq4+sONxDAxlm648hEr+D
 UIN8BgDVUPQ==
X-Gm-Gg: AZFdTZf9IA6c9sm+nxwabpyM7Q25nA5P4qnSu/v4uJwIfmVILgonL9MRIV5TQti+iB2
 qPa6Hnzx/iLweERz+MMsKP5Q8+FonGT0MaaTDl/mKOcd8GLIBgKXrawYdVuJ8ieEqCcpsALccS6
 AuEg3AfFw//Zvmn/avyal/b1N8Krxk4CU31SSbGFaSySJTprHdfQ24NhSLfP2GLO8Ou83lupBo2
 997dKHmABr+/em5WguBWPZ1URUy5nz84Qj0h4gWzlIfqLDmEJPB49Guh488gbuv9GPtKsfY/B6F
 Xxrqmy+hRNhUUMihaFNdnePVOys7uOPtCRFLjBCshkzWkj2WuYs/1C7IU2o4JCM+MpH4MWsmrRb
 QbvknFXnzD4EId4VegXHqUzsCtJzbfEaZNWfnD4T1SSmEMFj/3lfBkeQWpmR++2uhVmaGI4/RRk
 twJk/VOTSIJ3BXs5Q1C72NIOBAnYlgbuaiEubnw5o55tNYzeLg9TSVshwRUu2b4b2h4GSo3wJ2G
 TEIGPDgp+OyQy3Aly2aN8svJlbkkbKfPzPukdC3BbndI4QI7BXqNyNL/N9YRgkWSKMwWYwa948b
 ZXBGcByMPKqoMnbzk1qS4UjyAK3/9Ho5S79UF04Bwl2FF5W0qp+J1XmFY/UTaCUWjT+6sgGUjzG
 y5uMVCqmy/b5s35Th6vIlsQM9mgWTMBs1DPFACjFaHiLy/3uhxegHQhfpK/xEVo0UXFfRO4NyVe
 Wp9NHaNe6mO4ISZnR+fezr9YLMBFcm7VR+Nxc13mdJUJoX30bf3K31zIfNi4he52lt8Cpg5/cgP
 M5fftvhh8iZrKVwQ7M9M4fJ7Z0FuXW9
X-Received: by 2002:a05:600c:4686:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdb28ac8abmr65125855e9.24.1797765980732; 
 Sun, 20 Dec 2026 03:26:20 -0800 (PST)
Received: from rcc-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-43-46-128.retail.telecomitalia.it. [79.43.46.128])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3704aaasm206828815e9.1.2026.12.20.03.26.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:26:20 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Date: Sun, 20 Dec 2026 12:26:17 +0100
Message-ID: <20261220112617.324351-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/qt6/qt6base: set the host paths in
 qt.conf
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the bump to Qt 6.12.1 in commit ce3c277588 ("package/qt6:
security bump version to 6.12.1"), qmake-based packages no longer run
the Qt tools built by host-qt6base. On a build machine that has an
older Qt6 installed, cutekeyboard fails to build with:

  moc_EnterKeyAction.cpp:21:2: error: #error "This file was generated using the moc from 6.8.2. It"
  moc_EnterKeyAction.cpp:22:2: error: #error "cannot be used with the include files from this version of Qt."

and on a build machine without Qt6 with:

  make[3]: *** No rule to make target '/usr/lib/qt6/libexec/rcc', needed by 'qrc_resources.cpp'.  Stop.

Our qt.conf sets HostPrefix and HostData, but none of the other host
paths. Up to Qt 6.12.0, qmake resolved a missing Host* key to its
default below HostPrefix. Qt 6.12.1 contains upstream commit
7fc2ab3762d4 ("qmake: Follow target paths for missing Host* keys"),
which derives it from the target path instead, so that "qmake -query"
now reports:

  QT_HOST_BINS:/usr/bin
  QT_HOST_LIBEXECS:/usr/lib/qt6/libexec
  QT_HOST_LIBS:/usr/lib

As that commit says, Host* keys that are listed in qt.conf still take
precedence. Set HostBinaries, HostLibraries and HostLibraryExecutables
relative to HostPrefix, which makes the three paths above point into
$(HOST_DIR) again. The target paths are unchanged.

Fixes:
https://autobuild.buildroot.org/results/bdfb24b0287a80e737b7c49617e8047af565bcd1/

Fixes: ce3c277588164b72640e173f4e78f754443a6c19 ("package/qt6: security bump version to 6.12.1")
Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---

Build-tested with utils/test-pkg on bootlin-x86-64-musl, with
BR2_PACKAGE_QT6=y, BR2_PACKAGE_CUTEKEYBOARD=y and BR2_PACKAGE_QWT=y:
1 builds, 0 skipped, 0 build failed. Not tested: powerpc64le,
per-package directories, a build machine with a system Qt6.

 package/qt6/qt6base/qt.conf.in | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/qt6/qt6base/qt.conf.in b/package/qt6/qt6base/qt.conf.in
index d1d2d9490f..2bcfbea5a8 100644
--- a/package/qt6/qt6base/qt.conf.in
+++ b/package/qt6/qt6base/qt.conf.in
@@ -1,6 +1,9 @@
 [Paths]
 Prefix=/usr
 HostPrefix=@@HOST_DIR@@
+HostBinaries=bin
+HostLibraries=lib
+HostLibraryExecutables=libexec
 HostData=@@STAGING_DIR@@/usr
 Sysroot=@@STAGING_DIR@@
 SysrootifyPrefix=true
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
