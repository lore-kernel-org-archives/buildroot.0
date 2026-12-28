Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D86606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 05:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RD3F+Nui;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXdz601m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 046A88070F;
	Mon, 28 Dec 2026 05:26:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C0vAvAofu8qy; Mon, 28 Dec 2026 05:26:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1947D80868
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798435566;
	b=Ty3/9yqSw1n3jsn099xfE3lfeIiTXar4bdkJ0/VZeWrkXJAzWOYJAE0VdjLihwiXifH2
	 x2g3fp7a88WUduqSR+fls/BT/PCmaHyWdUB3Hhto6piPMmZ1Q+ii8+wFGr1TIy4+icfR+
	 lUL8dqHThVeAxAZj23BuJTIY5znmr08tqolcwqh5AB0mpXZveyMS+yweNZN6BsHdYW4MR
	 XFNu7YJA5H6LfR5n1qJGeNSi9xgdq/ZRd5tNbQBh+EKFQUfRw8jBJ5xSiBSqwLhlXgY51
	 rdgWoyVvSZUGiSOAaV/bVsSo9DPqB61JnvsmkE5LAasTBbO9HT49EoZVcBCpu3/bDpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798435566;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pmwt/Sviv8QT1XkZtXAnDIwg/ecFjeofJbRSQZ9pM4o=;
	b=oNzJkrMWrvuWLqLfkY1L/P3ilGn9YpX2DuQAOqNYWic8pz9ygUTVk5VUWscm0Skn0Tam
	 vWhPoxennnyXwqbVa5LanJ4+10OPJHnvUl8fA8Rq6aqRr8g1BfcJjb/qtz7X248VeiaHc
	 iJvDyB2UaVxoyXiMTCu9vUHLf+8KqLg6ZrrnN4db6m2aBhyU1p6aCxqwuQEIiVF1bz+pu
	 OS4jO5MAVaisQOeCpBT4R+opADSjB1VpcEirTxfF6Lvj7F/5F9nmUlAAfmLUh56kNwflI
	 o/u6X9qJ+10ZhnSeNkBW4dQSVxKUkLstXNfIaePESI5mDO4MnOiqq1U5aolJsAhmjjg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798435566;
	bh=Pmwt/Sviv8QT1XkZtXAnDIwg/ecFjeofJbRSQZ9pM4o=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RD3F+NuivXwimV8iNTt/zjtM1rXhFge+2++kC8/d82+yBqbRt6u/KDkBO5fRzIXU/
	 r5js4g3BrgOLmz/2qQVSuqiGNnIqj0LrFpXU8cxcHhctwHbWmLI19AAZ0es5/9g7La
	 j1NhFCRCEKy1x9J2vUZ3L9skcxuvGmxMKSh/W2uPv6as2UTW3ggQ5EmVCGydMaGCL6
	 tkshoE9ASyzIz9gH6iVIBMeFLGZjtBSWG9ZeHsAN6WgonluRRNYkipKhUPT7R5owJb
	 eGwKGdX/FLAdd/FrtIELOnMKlftX1mtVkBT73OiDEOxB2OtshDVMvoiGdws2peYrrZ
	 fDk2jm/TdMVmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1947D80868;
	Mon, 28 Dec 2026 05:26:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E78B43
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 05:26:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3485A60613
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 05:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8I5jbpvZ_PWQ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 05:26:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 67ECA605EE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LXdz601m
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 67ECA605EE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 05:26:03 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so25704105ad.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798435563; x=1799040363; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KBqr9Ya+c7Nl6wTYXWRAwhF8PGFeTa0bcbu1ITq3qwE=;
 b=LXdz601mUpAGQpyN3whvX4/LXFsXn072vj97MG8H/+JAq3n7U8iHh/o97wxj05g63n
 m7yj7SEEMsxpFwhteICadUx3q0MI9Ow6ehJSQmJycFjKc6xDeIoaEx1v2gYCLCM0MK7J
 Nrh7YRPOox0gzBpL4JWU53pz/IFD9hUYHWNAaUzjdWDQYWc3Lya47kSt5DQN5HrP5mJ/
 8sBkxfkvXqwPgP6LzbnUUVJuBoqj3VgvpX3RT8zBVNuCh4hsPG5wfKjng2qwxbadSkVa
 0sMByQvz1A9+MQpvDuEsY1uuJKDEsSaAMzlUEoVZ2aWNVfyHizFsXnIosua8RXtZ76CN
 kR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798435563; x=1799040363;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KBqr9Ya+c7Nl6wTYXWRAwhF8PGFeTa0bcbu1ITq3qwE=;
 b=lCMB6PeByKSSIprgwwRUrqa6LBJLf6jDlAq2XiKU8JO03xtNp8y/O6o6K+Rn/N3WZ2
 c/Tk9R5m6bXe8SCYrnH5QkLcm9mEFgXHSM1VHi0wRqet6ELa/DqHzCOci5Jw013J1caG
 3pTCSH61NGE9zk34n7QYI4otffxbTkgzKmeNKr+QnHPGE+kG5lDPvZajcXJ+Kw08dz22
 vKfbApiUeDlQ1gxaxp5x995Jzlrr9E3DxYugN6h9rwo0+MQ0KNVQMgk7tpFah2VUgG52
 hsqi4thWgJhGdNjG1QcKku5JEQbBbYZLY/ipV183J9mJswSUk5ynptAkLZNubpnYSwbW
 Fqyw==
X-Gm-Message-State: AB4q+uGoEWqKdp/zOFG8US5gFn64kHyZjE7NlxSohTBTsxnO7XKzPnYq
 p/7GW7ZJLC4yVJN72e9bWy8BlDNthgQDw2KkGhJfp9E2PFhQbMUDYPPQ5aY79rdCb/+puA==
X-Gm-Gg: AZFdTZfDaL3haG36lA7JEcWR/plXFLi1Tykugw59ISUMlGXCr+fDXDjG564YMu/38V+
 Vmcvh0apuAsdELHAow2iE7syJcQERdXQPfmRXDQkgI8Av8pQMTXFs7Nrc3LlWp8XqGyFnPM4xM1
 x8RaqlzS5VPBPF8nGRCWkwiPriDYbh2uKVnL2yga2uGNKB5Su5wM79aolQq01uARm6GY77/GLr3
 1PaMWk7Od1TIcv+lj8Yj+9Cwg7MgjnmpTaPzDzSsno8mAYBv6JpazPTlfSOM8VdCz3hdsJUB9DC
 7x3XIiNIYIFmsM6SbPiC15cIhYPxZZyHaRiBfUkjwq3uBxAs3ntcTFe8pP0c7alqEdrjNeUhjGJ
 RSZG/AwhFS5+oAEks/rI8twjvNQlkNU3fxO92N6gWPuoKwefPrF5BWoMynuD79Y+U4Lc+H49HDP
 pv1q5vksY1GnET2P/8bb00hGHWzLCgtbTNlRa+YixwTDuo3z6blhbhlSwuwNHQh8c3xsrXY6ZR2
 EPdWfT9jGDz7tEPAa1nEcW+amBI3nBktTCrw07RpI1+cuXw8QmwGc6kV7YEpULPfT1UULyqHsrs
 nZXTSX57wVFtl27Wy8Op1CCPhYhKW4cC0XqpLTQQ16zxL0tmB9mRdu0IFYRB4rQXci+ZmFwFKXW
 dIolw+T5gaQUhKJUlSYXSM5bCe8o8HVRcxL/nKCow7nlLpQToRsuc/uqOkn85cBdZOLZZ1MhukH
 VT48h8dlG9IYuHSYCNplVUBQ==
X-Received: by 2002:a17:903:2f8d:b0:2f7:41d6:23ad with SMTP id
 d9443c01a7336-2f7723e056cmr142423685ad.65.1798435563135; 
 Sun, 27 Dec 2026 21:26:03 -0800 (PST)
Received: from arch.localdomain
 (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f722b71a38sm159734575ad.48.2026.12.27.21.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:26:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 28 Dec 2026 13:25:54 +0800
Message-ID: <20261228052557.1336035-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: needs dynamic library support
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastfetch defaults to BINARY_LINK_TYPE=dlopen, which includes
<dlfcn.h>. With BR2_STATIC_LIBS=y (e.g. a static uClibc toolchain),
that header is not available and the build fails:

  src/common/library.h:13:18: fatal error: dlfcn.h: No such file or directory

Add a dependency on !BR2_STATIC_LIBS and update the comment.

Fixes: https://autobuild.buildroot.org/results/90cc8c3939e5bd3b1af5f831b49a4bdfb1f9bc29

Fixes: 2c25aaddc430 ("package/fastfetch: new package")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 package/fastfetch/Config.in | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/package/fastfetch/Config.in b/package/fastfetch/Config.in
index 861c530435..76ebb79dae 100644
--- a/package/fastfetch/Config.in
+++ b/package/fastfetch/Config.in
@@ -3,6 +3,7 @@ config BR2_PACKAGE_FASTFETCH
 	depends on BR2_USE_MMU
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_13
+	depends on !BR2_STATIC_LIBS # dlopen()
 	help
 	  Fastfetch is a neofetch-like tool for displaying system
 	  information (OS, kernel, CPU, memory, etc...). It is
@@ -10,7 +11,8 @@ config BR2_PACKAGE_FASTFETCH
 
 	  https://github.com/fastfetch-cli/fastfetch
 
-comment "fastfetch needs a toolchain w/ threads, gcc >= 13"
+comment "fastfetch needs a toolchain w/ threads, gcc >= 13, dynamic library"
 	depends on BR2_USE_MMU
 	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_13
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_13 || \
+		BR2_STATIC_LIBS
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
