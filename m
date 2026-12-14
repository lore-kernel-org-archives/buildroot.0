Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02068606A327
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 12:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AouLt/uX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvlvBBGx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEFDA40707;
	Mon, 14 Dec 2026 12:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CjpkOC721mf8; Mon, 14 Dec 2026 12:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D90D240656
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797251223;
	b=d2cPpF+L/51Bb0CjF402iGEpL2kXcCWnVk9ByvAzjYU7y1iDxhc+19p977859oTfJDO7
	 ScRhCl8isox07sydZx/OatEX4BmE1nYqU6OMltOpUvBWeHaaeMg392jfgPJXj8PjIM64R
	 fbpsDK0MEgHDSJCMX6rQ8PeXXezIUk2WE2rH/48dYc4uTCS0Lxas8HtSS4OsJ824SDDdT
	 30pJA5QJPRLLYqQQFPI5bBe7YhCEJZ4c8XmYiWwlzaKo/JvJGM7MXxpQFPdEwOF8fXo9k
	 m2XpR+C8p4aP1gsr6G0TimySkeKE8KDa4cTR1BxEMgTDLvh/f4zb3TY/O3aBeT/J9bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797251223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ukkpNUNrdn1rwJonME/rLrLV9K6DCjacTt+UOq5Ti0M=;
	b=caXbB/hQAwB422oo5Gq7XMSEHWelWTDQaLUBZkMEl2vyjKq0CStFt3q/qLiW7GMU0RpL
	 /qz/V+sL21gu8LbTyR2FZ2l/oiRQbzK/nzMHCngCpZEKLpqHVo51xMpIYulkJfc3NBQUr
	 DLBxz/YwtUxLbI/iIYpefzN6mKKONrNZAg/G61ATX9pxSEJo/gUbUDzB3PY5+3H4yzLhc
	 o0zsyl4iuf7fi4nb7GwQuNbeiRNM0H9Kp/pQyXgTx5brn3IizNfXrpxXP/ZKyiLiz98L8
	 RH8p8ia8O/SKi7ekoAvyRB3RXZHW7acm1imgz7RulhGwUWoFVZ2HZQpWC5InmTI6lsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797251223;
	bh=ukkpNUNrdn1rwJonME/rLrLV9K6DCjacTt+UOq5Ti0M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AouLt/uXZksVmfGqIpwu6MOTukfGysljs+7A5IqZxsS4POYbzCPrMxveHZmzS3cH/
	 YgjyiIvbLetjvlHjzG1lFQxIbxIVj9ZkWlUv/JzuZv+dZtkfD2EkWl8KukcQZmxQfG
	 kuuKSWW3IzcmPc22WUB3EGyPrKGB9rtOrTQsRFzOJs5+aWeupEogRUHEAAxqBRRy5M
	 9PguJ3Q8KTHdRfwU86/9rVWe5IJpYsKFs6y0xnj+533W9Mvd1rITrkbfUr07HoqTUA
	 5V4eB9GYNAul6uimtFwJA1kvskfSaHoGf077+mehwog0xaZbemjlYEsMsEcFfIhBnM
	 3dq7x90xht4SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D90D240656;
	Mon, 14 Dec 2026 12:27:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE43C1BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BA03560727
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IenmawK7hLeV for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 12:26:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D57D4606EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EvlvBBGx
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com
 [IPv6:2607:f8b0:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D57D4606EF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:57 +0000 (UTC)
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f47a86637fso15347035ad.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251217; x=1797856017; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8RQb23DhJeEMJLQzQikQ3vs/hsJQLNz+/Ivlfqlm17Y=;
 b=EvlvBBGx44rOATs8rTDp/CPVHKiBsUpSm61qcs/zujqGG/i0M9CCRFnk/c8aiQxJna
 bPHY8QkrihgJQZgLfViicQGVPL0A4cXagXKej6EILNYmNbq+IAdDB1w0U4AacYR+dJk+
 4oXxjn9mv9XDwFVSRwBHKN5BZckc/oWg6FO7jWsUMfC7oWxeKNUO19hX+Svh/r6mgXIy
 TruYl7GtySUYXvHh/V/XnnW/cGYEzReYCBUE+G5Xs7aXX9iYDBb3XX3akcI0izLPkN33
 CSo+XSZpFGlq7vXviOeOHKFhNbD3w8vedBU8BjXr2xzHgDPt/i5yE4Cy0ya+b0f1Fvg7
 g8Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251217; x=1797856017;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8RQb23DhJeEMJLQzQikQ3vs/hsJQLNz+/Ivlfqlm17Y=;
 b=mMvzI/TSSj7UJ8FmWOB34pJ/a+qBRklowxXs2dcRQcTLP/riM4pj+xPVhJvjEwv/Qk
 gMVOn+8MmpTlKOn4vZ9w78bjyOpr+iLk7euFxUgplwFCtQ++YsY3MGcztAG2VpuV3DDo
 vlNny4x0l/2WpO4AtVmV4eQ0jhnSu7CI7Qml2INNYFI4/9/KB4AlblA+7DxHjNj8KqGM
 f8aXxgNfCuGSacQS078G6gkbyOjeQnnOG5A0r7u8GcOx8EnF9U56ixPXAy/QqlOaZKdV
 3KiJNnuTGKaFuwJkkXK1TEm6GOm7ZXiyVwG0Hp/cgLZTmavnT7WesVuKx3AHCYq0GQJE
 ZIGQ==
X-Gm-Message-State: AB4q+uFyZur2yPFnfX6HYWPBGaTvjXyCHBwY/OPAN/tJTSodocXjPERJ
 7ui3qEaMFXPz9f1JvyEb/1t37P+aqMhDmFFZihZu43bRrW/oAiWsWpaeuE0bsg==
X-Gm-Gg: AZFdTZdOMLPaADbodNnDxrq/dhXCKRv81SJIH4JAKbTLqCQJrLZpXG8Zlzg7IZEqYFl
 agQDvScpmz96LBmF3LzDpLLK7yamOuQp5H62S+ExRD4rSfWlISAT9oRo/iiNM9lM71JaCISnv6x
 IMv3aVD4c4vmsmQRcpzieMyaEPowSNN4nL6Y6JHP690nq23bKyHNJ8IhOSeB6Gt4KIGSehdk/+k
 hMPHZ2TJUrDMAC86mql9u8Ppt1AXJ5TiIxBV0blmUIUI1NJykT7igMbpYgIh0PXwyn8KhEH1gd6
 tptVnl3zhPi3IzTALTrfbe6teozvNX3+Yw7owRQ3TKveeDnR/GvEwvd6bpkpBXo4HUd6gRBdrJS
 9ZPZT0Eiw4BeHYxxoR1FocQwY4ZMzYg6uoVOZ50UZMDDOYJ4Y5fMb+8iKnl7XmYTVTJbPb/fxMK
 OCLXp8Bq7yDWUifucHp9br8B2A1FQoiJKwIDNi5R87MB2sJwsbCVhFjAFeKnewLRkkX3zAGBnj6
 Z8SwAmczf0KIrFj5t41o4e2zPYwPp1jFq8sGcsVbLpC2kQ7HuIHdK8gnoV1sjuYJjNrxu7KcPBL
 7no7vZIgWox/hMGOKGGDrdJiPDGUAsHc1S//wbxo7qnPnpkFZBBXA1cpXjMDJ+mdOKvr11+KQge
 xTXukp8Y=
X-Received: by 2002:a17:902:fd8f:b0:2ed:4456:fb2a with SMTP id
 d9443c01a7336-2f49f5abd70mr53648185ad.36.1797251216922; 
 Mon, 14 Dec 2026 04:26:56 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm43474225ad.44.2026.12.14.04.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:26:56 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 14 Dec 2026 17:56:30 +0530
Message-ID: <20261214122633.2293302-5-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
References: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/4] package/tcl: use system libtommath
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switched both target and host tcl from the bundled libtommath to system
libtommath by passing --with-system-libtommath and adding libtommath and
host-libtommath dependencies.

Selected BR2_PACKAGE_LIBTOMMATH in Config.in, and left $(@D)/libtommath
in the source directory since tclStubInit.c and tclTomMathInt.h still
include private headers from it when linking against system -ltommath.

Tested using:
 utils/test-pkg -p tcl
 (Result: 6 builds, 2 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
 package/tcl/Config.in | 1 +
 package/tcl/tcl.mk    | 9 ++++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/package/tcl/Config.in b/package/tcl/Config.in
index adb9f22488..115825a80b 100644
--- a/package/tcl/Config.in
+++ b/package/tcl/Config.in
@@ -10,6 +10,7 @@ config BR2_PACKAGE_TCL
 	# See this mailing list thread:
 	# http://lists.busybox.net/pipermail/buildroot/2015-March/121198.html
 	depends on !BR2_STATIC_LIBS
+	select BR2_PACKAGE_LIBTOMMATH
 	select BR2_PACKAGE_ZLIB
 	help
 	  TCL (Tool Command Language) is a simple textual language.
diff --git a/package/tcl/tcl.mk b/package/tcl/tcl.mk
index 140bbb9fe3..326015ebdc 100644
--- a/package/tcl/tcl.mk
+++ b/package/tcl/tcl.mk
@@ -29,12 +29,14 @@ TCL_AUTORECONF = YES
 TCL_CONF_OPTS = \
 	--disable-symbols \
 	--disable-langinfo \
-	--disable-framework
+	--disable-framework \
+	--with-system-libtommath
 
 HOST_TCL_CONF_OPTS = \
 	--disable-symbols \
 	--disable-langinfo \
-	--disable-framework
+	--disable-framework \
+	--with-system-libtommath
 
 # I haven't found a good way to force pkgs to not build
 # or configure without just removing the entire pkg directory.
@@ -90,9 +92,10 @@ TCL_DEPENDENCIES = $(if $(BR2_PACKAGE_SQLITE),sqlite) \
 	$(if $(BR2_PACKAGE_MARIADB),mariadb) \
 	$(if $(BR2_PACKAGE_POSTGRESQL),postgresql) \
 	host-tcl \
+	libtommath \
 	zlib
 
-HOST_TCL_DEPENDENCIES = host-zlib
+HOST_TCL_DEPENDENCIES = host-libtommath host-zlib
 
 $(eval $(autotools-package))
 $(eval $(host-autotools-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
