Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A80606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 12:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ohouh4i1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA56A40554;
	Tue,  8 Dec 2026 12:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id may9laUyxLtF; Tue,  8 Dec 2026 12:08:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DAB37405B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731719;
	b=AsFO5JYeubM3MLCvMN6+X+OJi2RUFtkgNlTzXy1D310NAHIPH7PYyW/+7Oh4uMjrpjBa
	 gFocJ1NeaI1p4c7r/16n0nnHstHT+5t2LEMcPB1w0HzhaTGAO6cIE2/unp9I6h86ycNac
	 tgN947Mb/jFM4pUtdvqEnnT8X61PRMfz9X9tw4h/WgGfZGqNe/ozutjEDS/wVz/pfmweC
	 23btZmLl5bt/xQwvO/fKCqtsf3+4nUzCE2KPXVdRp7fRaDWuIOVf3g2gsXLJv8arI2f57
	 7QYgXTKNdM8y+qKLULd+pCjTAg5qmh4uITWlgekQQelP0AbGtiajItm+4lZnqZ4t3hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2tFrGwrDuq0yzkCtQejgdxsoWtXWZGS3rbQe8MT+N0A=;
	b=TgoNyIA2rc23oGhQi+oahEX/snrp/WOo5yZ+m6NNisM2Z/XPnDsCYojATK3oiMVZVzUU
	 ogxxJWE4FOYJKZjmOZNyoUeMitr5YRjLla15qtm1tQ6tOCdJwCiZmJ1qvaWCsYqdUgANx
	 gSw8gw9w3CVmIjM+tNpQInyyP1FprUkl2uRW8gShp8mGsVD9xRm0d+6ADUNEYuUDBlOGW
	 mL//Gvym9w0/rGzbfFro4MS3ukgMWSRRM8xn4ROgmh2TqsOHanKGzvYYdvilPkDrlepCU
	 fO9VuMUz89t+vPNfTBU8ZkX5itgiY8OfC398l3zMrnR4PuEXRUy2Uc7io3OBJdgQGfg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796731718;
	bh=2tFrGwrDuq0yzkCtQejgdxsoWtXWZGS3rbQe8MT+N0A=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=ohouh4i16/1TXeMWR+as+pdOglTWuMnuEBqvtBhH7QwW22+L5/27SwZhMU2WV1u97
	 1lSWMyfIKMHGXuWoRnSIvu9LyT+1e8CYmUyBRJJgg+kQpzn/dXGZUh4YYfO98GWuKn
	 IC8kbB8wpuOz49N9yaLSFauIwlLLlkHP9r94rKxfPb1ewzroFozRMvYIZTX+zv1pwt
	 LU1VVaRryJzqtHlblv8AY2y0DynEWji6wK56GpEle1Aq1udcyaAFckQk4AJOpGsUZZ
	 4tokM0Qcnzau4FpW3SJgPYMF6a/IrhF6ydGT1K9YE06+kQS0SMkc0SvMGMu4OCOVh2
	 ppfuza/CrhTpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DAB37405B2;
	Tue,  8 Dec 2026 12:08:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6860325C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:08:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B2C3403D9
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:08:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7qfT6VH4QGbn for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 12:08:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E4F99400E5
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E4F99400E5
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:08:35 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c55435ba668so122152066b.0
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 04:08:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796731714; x=1797336514;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WI3oXVhAZsSMNy6YCE4dhw7CjE6F9aQhGV9WW+XEyWM=;
 b=RhPPCQgfSkNglCeNtHeRF2HAIZZ/+pXK0ti8BCA9DfzJ053hdnw8KZTsrVvWbJnmw5
 t5PeZ0qqSIFyo0Imc4KrfpPxu0HrZ5KmxpWLk2dw5sin0rASRNWJUTQBlZPwL1CZNYan
 x/Qc1bmFdzCn+CTf6L7+PNSiMj93pl1Fih8e9S/kYlkZ2jo9ubRpKyI7gT5+R1N9pKy4
 W3CI6EHf/SRyKiazfecLba8kfs71qEv96EwZwIVFIonxd+LWl3EIw1P1jH54gRmkKqdQ
 OmYFmgovIdIT0Xy0SfMQ9338TCRC6XJW27sWvjwANSAc1McO0t067BDdZijM5f5ils/U
 jWqg==
X-Gm-Message-State: APuU4Z8f06LlL1RvjrtuQcwAEAHNVFQ2OMPE9KOOIWXaHOHgorddemtG
 2rDNbNJDtGa0/6wImX99uZa+1MahleBb2ZaDbEEjyz2dLbalZmmq9ulRORQXdw==
X-Gm-Gg: AZFdTZcutuTChCWexpz8LsAu7tBDNS7LQfbXHso5pkpsTdxKIzu4kNJYlqhWtnpMmed
 vCQo9c8rgEMiKkptfvj5m0gVoWRbXzg375NJRFwIuIDKDtimW3MN/AK0FN7UWUtrvabEs3UIPap
 ZkJGgB/FALyM3l2dlui4YYRFHKYQcGTOidZDVSXmyhiHqFipEAbH0ay8pCV4Zz6Ny8k2hb2GQMY
 FI+e62CnPEUdWeWAZSi5+u50d8Wp/cA8ga2mOjF9IXRJOtt+0Qc9HA4KLzXOKH1RkDckWCubLEW
 8FtsBJ1o9zDPaqKQa1KbDC35uKeA8lefqtgedAGWiEsZWK2MO0TtnMMpxs7sXwBqYap5/mVoI2D
 y7drT8vipB3wHrVH5uTXivGy8xVHulnaSVE+aMxzU3mOc3NiXkabhopIjFg644bHFqS8Hfjw5H4
 6VSoJYRzWCfBGEWdhYUtGYKYRHuHT9MHwZOTHMXWBAejS/b3FZq/8cnzbQw0cP1BwxVtiTptx3k
 kY7aEwjE2k5l2c/HhsG09vcC87iL0ujf9KfzrPyJrPem8PewsRo0OUPT3dIJ7E0bE+wuP+0yiN/
 lPrjO075ouhRIe6Dn+CCtOQQ2K5y8+43WTPFZ7+xQQ130ubcx6eVQnmJeMDQXLCYOxMKndw4+l7
 lZimnMBML
X-Received: by 2002:a17:907:928d:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c554202e1a0mr503554866b.8.1796731713547; 
 Tue, 08 Dec 2026 04:08:33 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c557c55df53sm62229766b.55.2026.12.08.04.08.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 04:08:32 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 13:08:32 +0100
Message-Id: <20261208120832.2767018-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/zynaddsubfx: fix build with musl and
 gcc >= 13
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
Cc: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With musl, the build fails with:

  In file included from /build/zynaddsubfx-3.0.6/src/DSP/Filter.cpp:24:
  /build/zynaddsubfx-3.0.6/src/DSP/../Params/FilterParams.h:102:9: error: 'int64_t' does not name a type
    102 |         int64_t last_update_timestamp; // timestamp of last update to this structure,
        |         ^~~~~~~

Several headers in src/Params/ use the fixed-width integer types
without including <cstdint>. Since gcc 13, libstdc++ headers no
longer pull it in indirectly, and on musl no other header does either.

Backport upstream commit 806674849b27 ("fixed cstdint issue in
msys2/mingw64 windows compilation"), which adds the missing includes.
FilterParams.h has no <stdint.h> include to replace in 3.0.6, so the
patch adds <cstdint> there instead.

The missing includes have been there since the package was added in
commit 18a863063735 ("package/zynaddsubfx: new package"); the failure
shows up with gcc 13, and commit 56e7ca5dbc46 ("package/zynaddsubfx:
fix build with gcc 13") only fixed the MidiIn.h and Bank.h cases. It
therefore affects 2023.11 and later, including all maintenance
branches.

Fixes:
https://autobuild.buildroot.org/results/3aee638622fed5f29871d0bbff4cb4c3fd1fe55d

Fixes: 18a863063735e2c658fa6947a4e540e9dda6c431 ("package/zynaddsubfx: new package")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
The "package/mxml: bump to version 4.0.7" series also adds a
package/zynaddsubfx/0005-*.patch; whichever is applied second needs
its patch renumbered to 0006. The two patches touch different files.

 ...sue-in-msys2-mingw64-windows-compila.patch | 107 ++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 package/zynaddsubfx/0005-fixed-cstdint-issue-in-msys2-mingw64-windows-compila.patch

diff --git a/package/zynaddsubfx/0005-fixed-cstdint-issue-in-msys2-mingw64-windows-compila.patch b/package/zynaddsubfx/0005-fixed-cstdint-issue-in-msys2-mingw64-windows-compila.patch
new file mode 100644
index 0000000000..cb19ab0c8d
--- /dev/null
+++ b/package/zynaddsubfx/0005-fixed-cstdint-issue-in-msys2-mingw64-windows-compila.patch
@@ -0,0 +1,107 @@
+From 28b3ff931598823f6af3413333335300d914f1bf Mon Sep 17 00:00:00 2001
+From: kpatch <konpatsourakis@gmail.com>
+Date: Sat, 5 Aug 2023 16:10:36 +0300
+Subject: [PATCH] fixed cstdint issue in msys2/mingw64 windows compilation
+
+Upstream: https://github.com/zynaddsubfx/zynaddsubfx/commit/806674849b276a560d2996f25ba0ddbfe50838ef
+[Yegor: FilterParams.h has no <stdint.h> include in 3.0.6, add <cstdint>
+ instead of replacing it]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/Params/ADnoteParameters.h  | 1 +
+ src/Params/Controller.h        | 1 +
+ src/Params/EnvelopeParams.h    | 1 +
+ src/Params/FilterParams.h      | 1 +
+ src/Params/LFOParams.h         | 1 +
+ src/Params/PADnoteParameters.h | 2 +-
+ src/Params/SUBnoteParameters.h | 1 +
+ 7 files changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/src/Params/ADnoteParameters.h b/src/Params/ADnoteParameters.h
+index 5274299..f7ae4b6 100644
+--- a/src/Params/ADnoteParameters.h
++++ b/src/Params/ADnoteParameters.h
+@@ -16,6 +16,7 @@
+ 
+ #include "../globals.h"
+ #include "PresetsArray.h"
++#include <cstdint>
+ 
+ namespace zyn {
+ 
+diff --git a/src/Params/Controller.h b/src/Params/Controller.h
+index 5345ece..8a0f29c 100644
+--- a/src/Params/Controller.h
++++ b/src/Params/Controller.h
+@@ -17,6 +17,7 @@
+ 
+ #include <stdint.h>
+ #include "../globals.h"
++#include <cstdint>
+ 
+ namespace zyn {
+ 
+diff --git a/src/Params/EnvelopeParams.h b/src/Params/EnvelopeParams.h
+index 2aca26d..dfb13b1 100644
+--- a/src/Params/EnvelopeParams.h
++++ b/src/Params/EnvelopeParams.h
+@@ -17,6 +17,7 @@
+ #include "../globals.h"
+ #include "../Misc/XMLwrapper.h"
+ #include "Presets.h"
++#include <cstdint>
+ 
+ namespace zyn {
+ 
+diff --git a/src/Params/FilterParams.h b/src/Params/FilterParams.h
+index 5486f2c..75125d7 100644
+--- a/src/Params/FilterParams.h
++++ b/src/Params/FilterParams.h
+@@ -17,6 +17,7 @@
+ #include "../globals.h"
+ #include "../Misc/XMLwrapper.h"
+ #include "PresetsArray.h"
++#include <cstdint>
+ 
+ namespace zyn {
+ 
+diff --git a/src/Params/LFOParams.h b/src/Params/LFOParams.h
+index e5ce3f2..30d4de1 100644
+--- a/src/Params/LFOParams.h
++++ b/src/Params/LFOParams.h
+@@ -17,6 +17,7 @@
+ #include <Misc/Time.h>
+ #include <rtosc/ports.h>
+ #include "Presets.h"
++#include <cstdint>
+ 
+ #define LFO_SINE      0
+ #define LFO_TRIANGLE  1
+diff --git a/src/Params/PADnoteParameters.h b/src/Params/PADnoteParameters.h
+index 14c2eda..818a63a 100644
+--- a/src/Params/PADnoteParameters.h
++++ b/src/Params/PADnoteParameters.h
+@@ -19,7 +19,7 @@
+ #include "Presets.h"
+ #include <string>
+ #include <functional>
+-
++#include <cstdint>
+ namespace zyn {
+ 
+ /**
+diff --git a/src/Params/SUBnoteParameters.h b/src/Params/SUBnoteParameters.h
+index c40a08d..acf8b93 100644
+--- a/src/Params/SUBnoteParameters.h
++++ b/src/Params/SUBnoteParameters.h
+@@ -17,6 +17,7 @@
+ #include <stdint.h>
+ #include "../globals.h"
+ #include "Presets.h"
++#include <cstdint>
+ 
+ namespace zyn {
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
