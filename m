Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF57606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZC4RBAYO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0249D40B71;
	Thu, 10 Dec 2026 10:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lBWGo18iNmua; Thu, 10 Dec 2026 10:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0118240AB5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796900039;
	b=n6SNhBVez7bW9Zr2/xnkAOVghIGqvzKmAxMM2msd7u0AYoMqnDiDQT0WD5AArKqWS4MH
	 hhQYaX/kq6LSsVeB7+DFSjZvEGECSM9oGhycJWlI+MvZH+ovGcM7uYaL5SISmqFsPkFqA
	 QYWZLIzbfrxFTZ9jwiFliMNq5jiK5M1uuc+FpDVOpRjpWouqgNzFehLT5fYvskKFcU7+W
	 Tf1AqdRvzV86X1awrUXmepx3dfqRBx7j/PMd/LMuVZNjwUBkWjxDWj6bhFsI+QSI7LHkA
	 H/QwYovTh8lqVJNnQ0tQyLJ50oFek9dfFK4CCvcWYQM+lClayD9hetcDdgWs2XatMnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796900039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/YTKxmFGExIwLYktdn2hgFBD2YojNLFqtqCDPSFqLRk=;
	b=Jg26t/ND5jeb0js6u2D2CC3na3B20QtRg9lXaK8uOH5Wzf1teS0pe658a8eJvxncN38z
	 ifEalbe70dskqmP1iidAW/uVCDH5YO/A1EplOhQFzcKUJ8JpCIEJOiPBiqptu5X34i/Pr
	 pkBunxq1xSziNlmeOsmvWyknCkLbX+G4LO9x/Fczb5y/WGNLf9/i/hP0vI6SYC2ikjljZ
	 jXPNebx+jFLK+sbbQ955YmcCQFNAoDY1YcUZU11FjjSnoJOIZ/iRxy/mH/rc+TK24+7xN
	 XfevcJAyEd/7Km32X7+c5kaWxWqeWAWV/1iw56ZRjcBzQ6WZcT3t2ASF3jh4gqz/X7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796900039;
	bh=/YTKxmFGExIwLYktdn2hgFBD2YojNLFqtqCDPSFqLRk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=ZC4RBAYOPFXOtBonk3d7zlnO7chhaLc53/kdccMpoNiYYe9NFucbbWwF6zafppL1G
	 oSY9mmPQ+dVID80w69+NaMCT/dxONY1YKbXilUBX16GgBzvoluqRGx7JEVOUZQjDNl
	 VYpmkKF8ICiUPxAPkzrmbBQaxZG0Cj8C4nNqB4XA5B5DnyA5X+PDmrHcPhhEHa1qqY
	 9YBsq1cuUgKKto0QFYT+vgn0rjBxqpjtT9FEZqRPWr7aks/9lPjNgsqY2MCpcOXP6i
	 lHuFWPBgjBHSQe1UILO2gMVbbslOTY3APZw3/rkLSXVhrhc7D6s+/8eWXBtEDVG2q4
	 njxUk1rPiS9mA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0118240AB5;
	Thu, 10 Dec 2026 10:53:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D160D47A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2F266085E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0imIipiaYzKq for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E0C06080F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9E0C06080F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:53:53 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c55435ba668so307180766b.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 02:53:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900031; x=1797504831;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F1IAmcTu0ga66O8yW2DdUTTFn9g67eKMOUNqKvkRigs=;
 b=SdzWleiBxXFwsJsojGfVZdJLo9Ws/ojlDfUDTjYtrhs2ATDHzvG6u/rc3SKAn5o2MD
 Wlzd6H7xU4FFldUV9hFHzBaRAN/UgXQU1izmGIPwtLFYAj/YKy6tAZVTL9iQ+SuQa1sF
 8WXxn9WT/RO324AsGG2g2rTnuWho1TKFUB2+x2YR0cR00OCIm21PJtvQ+E+LpUXv2ZiD
 EFIniKJXJvRdyFwi84Ls2mhWDQ6lKCWKdQ1NC35wFei2pmmOSQXYUJB00pzvJwrm392v
 pC9qfYDgcdk7H+x+vtjd7AVS3E7MVfxJB6NyAE83zMmFbZvzQK9ylNpIaJeWsA7qq1+z
 ODNw==
X-Gm-Message-State: AB4q+uGFCMBtka/Lqo5nOYWjtt0BFQ6iOEF0tnthN9wpWnAWkUZxXy4r
 W4Lysf2ArSfvrXryZ+cuOiHkqD/7DNfaM3IuZDgiM8SbR+DbkXvZKJHjzwVx/g==
X-Gm-Gg: AZFdTZdQ+92qNP9fBlE6kKXuJwN6LO9RJq3Vvsb21kjs87ARzkqyLgpD0+DwSTjWwzY
 VxdrzVWe0Jtg4r4y6Q/EyrCCepNN3BL2ghNwLpZCYzbdBsP6Vqap9vMJTT6evZ7p/OcS4Oq04JQ
 JtIJp3xvB+u4vnmtH7eImgR9EE2Np2Sf7LyYJuiAvW8hIKKlkQkAnWnsmWSvRegHb8uOmXHhbIX
 hAAc1fMi2wiUwXeGeXveIMzuk7nHzXjFzGEVmi0z21LTknZ7AAOk9iyr0/JH/91HdkuShjtRSOD
 hXokONIxmHpj2MQR5qp4BDOvOqyhoBvxN63t6wAWJiQxQbrDzbCzwzdZbimSO35fb9vS28CrOY3
 ueyaQXuNBZj720e7WuO/JEbNL5EcCNC1nK2u8fBE8ES2MM2DOyjB8mOhef9Q386UCHmkS1IVXsd
 pfzfP0xshqJ9pz0RiGFp362oQVz8EUaji1BsJG629xolfSlvM/wMUubk01wDE4+Kzmx5D8PshpG
 zJPu+htod6+ZBLvViuUBIkdHW+CruIKcaO7fjOtG1uYpa/ESsC3g/fbE+N20BETY/TONgrfC5kA
 AGETrIvmmMAMJybeWupdNvl5tYMGJDG6rPgCJUDR9M2dD9on8EAE8t4pYXBXJn2k+oa0WH1lL93
 9TiTq42lJOHY/I9mF3v1F15Q+mCWQhw==
X-Received: by 2002:a17:907:3da3:b0:c55:901b:3c00 with SMTP id
 a640c23a62f3a-c55965e158cmr438545766b.36.1796900031322; 
 Thu, 10 Dec 2026 02:53:51 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7c29sm181827366b.13.2026.12.10.02.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:53:50 -0800 (PST)
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 11:53:50 +0100
Message-Id: <20261210105350.559263-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/shairport-sync: bump to version 5.8.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5.8.2 fixes an over-strict check on the session setup stage that
occasionally broke sessions, and includes the <stdlib.h> fix for the
tinysvcmdns build, so drop our patch.

Release notes:
https://github.com/mikebrady/shairport-sync/releases/tag/5.8.2

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...services-include-stdlib.h-for-alloca.patch | 37 -------------------
 package/shairport-sync/shairport-sync.hash    |  2 +-
 package/shairport-sync/shairport-sync.mk      |  2 +-
 3 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch

diff --git a/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch b/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch
deleted file mode 100644
index c58e9d6cdb..0000000000
--- a/package/shairport-sync/0001-mdns_services-include-stdlib.h-for-alloca.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Wed, 9 Dec 2026 18:15:31 +0100
-Subject: [PATCH] mdns_services: include <stdlib.h> for alloca()
-
-mdns_update_service_records() uses alloca(), which mdns.c got from
-<stdlib.h> before the mDNS reorganisation in e67aa5fa6cfc. Without
-it, GCC 14 and later stop with an error when building with
-tinysvcmdns on glibc and musl:
-
-  mdns/mdns_services.c:164:28: error: implicit declaration of function 'alloca' [-Wimplicit-function-declaration]
-
-Include <stdlib.h> again. It declares alloca() on glibc, musl and
-uClibc-ng with the default feature macros, and on the BSDs.
-
-Upstream: https://github.com/mikebrady/shairport-sync/pull/2357
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
-Assisted-by: Claude:claude-opus-5-5
----
- mdns/mdns_services.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/mdns/mdns_services.c b/mdns/mdns_services.c
-index b69f0c90..568a9e8e 100644
---- a/mdns/mdns_services.c
-+++ b/mdns/mdns_services.c
-@@ -35,6 +35,7 @@
- #include <inttypes.h>
- #include <stdarg.h>
- #include <stdio.h>
-+#include <stdlib.h>
- #include <string.h>
- 
- #define TRY(x)                                                                                     \
--- 
-2.34.1
-
diff --git a/package/shairport-sync/shairport-sync.hash b/package/shairport-sync/shairport-sync.hash
index 7d0e084b85..020bddd99d 100644
--- a/package/shairport-sync/shairport-sync.hash
+++ b/package/shairport-sync/shairport-sync.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  244190db9b458e019da1f2211c9cfd073ce1507b628d71207f6619915faed6ac  shairport-sync-5.8.1.tar.gz
+sha256  076aa6f2231a48d7b88687ae9c083028eec357bdad7031e736282b5f1d061b84  shairport-sync-5.8.2.tar.gz
 sha256  5ffb12379c3293e48010d0ed04185940e107b54e48b520d58d847da53a153c33  LICENSES
diff --git a/package/shairport-sync/shairport-sync.mk b/package/shairport-sync/shairport-sync.mk
index 9a9a628289..720be8bd0f 100644
--- a/package/shairport-sync/shairport-sync.mk
+++ b/package/shairport-sync/shairport-sync.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SHAIRPORT_SYNC_VERSION = 5.8.1
+SHAIRPORT_SYNC_VERSION = 5.8.2
 SHAIRPORT_SYNC_SITE = $(call github,mikebrady,shairport-sync,$(SHAIRPORT_SYNC_VERSION))
 
 SHAIRPORT_SYNC_LICENSE = MIT, BSD-3-Clause
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
