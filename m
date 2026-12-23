Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17905606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=srSZF1p1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D836B810A6;
	Wed, 23 Dec 2026 21:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SO6Epxt1QLdx; Wed, 23 Dec 2026 21:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BEF5681098
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061724;
	b=CRRn4VB11W1PIpz/GX/DHi31DOn1mH7ol+5vNKVBsF87tvU3adb8k2wV08ezhXIuUANr
	 uBwIIhlapOImn+FLXcIlOhWG+fZy5/uGFLD3u+ejPY4eV1HP4b0YS0ciAD3wXNQ0syzrr
	 B5v/pBwR7KCuZvTjv5oL1lh7YmgJeFXZXssxG1q0emDocESwG5vVnPJpSe9whukrD/6a5
	 Qlkd117Mwk4tdMWECHy15KySKUYdrTQRzrsA2iremvb7xQ/FLaPJ0zzlIks5IDZ8+dvtX
	 2kbLR+eC9Sl/OweeBgFweaOv6VFOTiMlI2DUJ2NjnTHOhQHbuGZSj6KfNkMP68U0xeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LYohm6R77w7ej+Xri2A6ZfZ7ZNVeDjwW+Oho0FprlQk=;
	b=dG/8BMzynGGZEMBQnbKVbMU5vB6ilbGTAuC8ONSzJ7T5NCrRXo8OaiQNFMaaVygenJkI
	 3ARhU46xgdQAf/JCGBfIW+yjRk88pSfglz8RnXev8vaasFjyY6XCeIvDJRfFq9xlUHoiE
	 N94mjuj1rU0baxetUV9nH2ASKfbhZxW5mCMYBhwBx5GAEI6J7RHb8e6tXYvR8vejmNRWc
	 UkXrM7kI6EZeH7HNOiDAP/h01BkU+vpsMR52eBr3kcyyC30sIPRI/cZpOGuVlxoBgaQQT
	 GFy+ymwpFvn8nkmQY0KSZGJyC7OCuW6ol19DyRko+GjofgfqEB5m6vI3kU7sBgpSOwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061724;
	bh=LYohm6R77w7ej+Xri2A6ZfZ7ZNVeDjwW+Oho0FprlQk=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=srSZF1p1dxSDsHr221uwzoAG+G5SanSUUewffvG+5PUqmydLbUIrx0rrPUwd/nLve
	 GK7GK/apo36nV5AKvbJH1IGDk2s6p/2/EW3RPxOJnPcD99lm5unhEYEcahDFlRI83G
	 mAuCFhZJl+wi5TFTASTxQnRad5cjPqqoYDD9IzNuVu0bG1SsUuPcM4FzhbUjvGmNUx
	 ldjSShzdM9qj1Yb4m0qj4xtimQmJpCkIvGkDTFGbXiq6+In2sDTbokw5W/o/nt+Y6c
	 UBDBshEiuEvm9k2ixSLHSKxfep+Htq0z0bkc+xKwEaR9ufXY80kBl22ZpF2DgtPT1K
	 M5ZoPxXOK203Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEF5681098;
	Wed, 23 Dec 2026 21:35:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2ED3E2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 205C040B74
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SogA_N0enofX for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:35:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C76E340B41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=yann.morin.1998@free.fr;
 receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C76E340B41
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:21 +0000 (UTC)
Received: from ymorin.is-a-geek.org (unknown
 [IPv6:2a01:cb19:93aa:5000:c1b2:c247:1f34:4379])
 (Authenticated sender: yann.morin.1998@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 43FBD5FFAA;
 Wed, 23 Dec 2026 22:35:16 +0100 (CET)
Received: by ymorin.is-a-geek.org (sSMTP sendmail emulation);
 Wed, 23 Dec 2026 22:34:58 +0100
To: buildroot@buildroot.org
Cc: "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 22:34:58 +0100
Message-ID: <20261223213458.1897801-1-yann.morin.1998@free.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/pocketpy: add comment about missing
 toolchain dependnecies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: "Yann E. MORIN via buildroot" <buildroot@buildroot.org>
Reply-To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since it was introduced in 669f28ac0b45 (package/pocketpy: new package),
missing C++ or shared libs dependencies were not reported with a
comment, as is usually the case.

Add that comment now.

While at it, move the architectture dependency first in the main symbol,
to better match main symbol and comment dependencies ordering, and as
docuemnted in the manual [0].

[0] https://buildroot.org/downloads/manual/manual.html#_literal_config_in_literal_file

Signed-off-by: Yann E. MORIN <yann.morin.1998@free.fr>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/pocketpy/Config.in | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/package/pocketpy/Config.in b/package/pocketpy/Config.in
index b972348dbb..f66d6a199b 100644
--- a/package/pocketpy/Config.in
+++ b/package/pocketpy/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_POCKETPY
 	bool "pocketpy"
+	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2)
 	depends on BR2_INSTALL_LIBSTDCPP
-	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2)
 	depends on !BR2_STATIC_LIBS # dlfcn.h
 	select BR2_HOST_CMAKE_AT_LEAST_3_20
 	help
@@ -9,3 +9,7 @@ config BR2_PACKAGE_POCKETPY
 	  written in C11.
 
 	  https://github.com/pocketpy/pocketpy
+
+comment "pocketpy needs a toochain w/ C++, shared libs"
+	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2)
+	depends on !BR2_INSTALL_LIBSTDCPP || BR2_STATIC_LIBS
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
