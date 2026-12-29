Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BD6606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 06:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WppvOAXS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXtwaLUV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7C10403F6;
	Tue, 29 Dec 2026 06:13:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPEbytqZjH81; Tue, 29 Dec 2026 06:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1584A40402
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798524834;
	b=oSW1rLzSoforJYOaMDAcJaoYe0Byskgue3TBvT3ZyQB8jkUw/M257WlWxJQ/n2jmRjk8
	 TdAYk2JW+8E3Eo7s/7tFXsGfPFpNAxiVmYecedls1XSMciKVW9I9RvgMbdjtIVLOf8mpv
	 vO7YHqGBXVg2duPf2UlYS0zGWIO+LyoOcisqmz+TgTRNB4/gW5hhmznJiy5wZeRw/tAIU
	 LleS/JQVPn5QsFyFvXAIqzwhjxBSgc00VNb7ItxLC9mH8Acgud/48Db0fMyvH64AuhcW0
	 LfrmGTWlOO+Y1uXr7S15ju6LTodtjUKOG4/gKWQeHftAA5sm0Qp/xlvAMazCNmfIa9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798524834;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=w7psxkOzPco46m/DnBl08AeJj1QG4iqa3wSUryslrGs=;
	b=TTSi8qGx8/HzTiWRKCve+EWdbpG9CD/0mW8g/9nGN53rTCjafq52Uqb0CMXvXBw2eBbl
	 uhOLleIynA1uPMtvKGR5TgAbpabMozb5qFBbUyK3axtmQEJZraebKZoKJCk2Lx7rRXzmJ
	 mCS4xOUOCvzWn1MgyYzmXgPUveND1PUWZu22/DzfLqNzs7AnpqzU2M3RCY8x0aTXOjfsw
	 TDLrT5I08GzVuGt0wl/+lhVQwbaAG9NlQNb/udpuA82uY6bWwkLfoO8Bbn1s69SAxGATZ
	 wOMIEtTNqah+8tf/6A3qv1ClOi71qT3aZx7Dhrj95GMQzoC3uxyVCytLskWqWNGfU6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXtwaLUV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798524834;
	bh=w7psxkOzPco46m/DnBl08AeJj1QG4iqa3wSUryslrGs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WppvOAXSUzwqGveYvw7alb7TRm1I+MeL+0Oaubp4R0bZW1/Asa8HykDP/pyEv2RqS
	 QHNVw067NEa+4Y14ZMNFrHeKGOqbUJ4871e3ef493kcwPEXx+NqZ8yVf8FkITRY6oc
	 pdYNgiRMZEPEmfthA7X71t1yndUCg3OnlXT5RkoSUbvlJ1aiKa/EyE3zzQaos+Si5s
	 DidknqVh6dSW9YYG7f9XfuFFSQBqbWHVRn1IBNAN/cC7Ku9fQEPPo5NFohxUnUXx5N
	 ZeEZGDHFAC8GLwsjYOzOyZchU8mXiMZ50y7IUSp4CjyYvIsLqIQZRrtueZRJ5KmVoO
	 8s7pNXVq3KsPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1584A40402;
	Tue, 29 Dec 2026 06:13:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 87EA8A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:13:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7990840402
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:13:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gDR-E6kEa8Xf for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 06:13:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9870E403F6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QXtwaLUV
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9870E403F6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:13:51 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8f156ce1844so3379573b3a.1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 22:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524830; x=1799129630; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=18ChPEU/sdTDzMRBoRy9toFBviQkWaJLqD05TWqDRY4=;
 b=QXtwaLUVg1NXOBtxzXX43GpouKVqthO/SIA2AwqrbU6GyHDzVScM31+yfxa+13X22B
 LRaCywVJPvV4xM2c2EO1BNYJf7WlsGClaG3WRJ3CE6n1Hh/WUSgerobFOGwtnSv7vWx6
 W8SF2+KV3hjekvslSuY5MQtopnD86WOgxh0NdvMmxNcsHjCEU0xiCtURkbFC2/RWLR8Q
 TL0RtfQLLo2CRySRh34Smb7PFUYmr0StI+TSd9YGEqBjDYiSgpaNRPi+ginev6FcYEPe
 9lWN3cZz7lwNQMsh0zO21H1eJJ+asWbYrPEvw4ItDnQuhtOVkcm8M6fVseqoJ2rbA4WX
 hbYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524830; x=1799129630;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18ChPEU/sdTDzMRBoRy9toFBviQkWaJLqD05TWqDRY4=;
 b=MlsKjWWYQM5QfxXM6GKKqlgFhCWC6v+0WIO0ChINFk5vo1j2ijaC/Ae6dBWm5ybFIc
 WKX3xZ4TZEPGoTKGDP43jXCHxm41sWMtzJHCIomr064xr44zWggybpIr3GD9XLdECLP6
 ORSPiOmxva+PqZ6SuPfh1IkPs20dtXb5n21f+fyv7EZWPEUPt8qXitj2VWSAxIs+hdez
 I/t7f0zy6dAIP19J0zTSg1gPciZAwKigu4T0j/sgShRJW0hBURprnfSnJFlUqoi+lj2f
 YmwI5yMJVcLakAYJJcGWs8Fdj7yspdhnt+f+r60Vx3pDbwodVnST88u/WM9dADOzvOsn
 3MPQ==
X-Gm-Message-State: AB4q+uF1DkRePct/kcVqHZE4iVvDInsp8V/EnBiRXH7H/UizCN25Txcz
 5Z0M81+JaWH+vOq9GzRvUlGHqyVgTeie1NGdi2TkJFjqgVZ3ywFdTgBvSt96KozgPGFZWQ==
X-Gm-Gg: AZFdTZdXZ3OdbJwDkqRDTylh6zo/iQEJfA+mbwZ9pXzrBLPvdFkMY/XeBYCZVqT3hed
 /x8ag50tcq0d+Yok+vzgaXKjLf4M69SC0oKdK0zV0edjL3trS+NfSG+t7W0r943BpkcQjn7TIOQ
 RyuBdoY08dbh4aUMtOek+R2C0HOIfbiPehUfUzFxeD/XAGUHxx9DMknaDCnNACTvM7HaOf5WSFx
 2aIlD+HsUOE7uBxAgBh6ixxJmIlZ0W9OBsn6hE9bGf4ahyMdvtzYhgBkZiJ4P+c4q9BdaHZQi7G
 gF2GzBUsj84EanqTMkeyBgZWtjh7aGGLEIMjuZBg2TldhFa6oF6KM4nytX4P+EsCFk9IY9gpAr+
 x7GuD9EDZYXCh6Pa+CDYWv+4zlsTAYN+2EI5t8gBT7Lo/IxbMtcxMA3oZPKT30lAClux/iIv5xS
 w2yxC8qkmzh8qn5tWaipWlHe7gf+WUVyzVnsLFXFI2ee7c0EAsytAHC0JdwcCONg1AMpBCmmxEW
 gouvSxVSKu2xbYpUyLWhraZS0zzxRqIsWSU/BGbNqgiKFMK8DmXyRFk1BE88wQYakjqUCK8dkrD
 De5/VEx/3po/IWiNlPlcM4znIHqzGHdTMyfU4a96UL9NNunif30XntY3wQIml8hJvY7dh4AZVQg
 FBGd47GEyOTZzR43CK+pmsKydBcDPQBF0LvV1RpP0ZtublymGJU/cPw/hNyTCjlfNzyZRZstKXJ
 cI
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3bbbb0e7e96mr16898992a91.11.1798524830340; 
 Mon, 28 Dec 2026 22:13:50 -0800 (PST)
Received: from arch.localdomain
 (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcbda8ac21sm664896a91.1.2026.12.28.22.13.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:13:49 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Tue, 29 Dec 2026 14:13:23 +0800
Message-ID: <20261229061344.1472090-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: needs wchar support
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

fastfetch builds src/detection/gpu/gpu_windows.c on Linux as well (for
WSL GPU detection), and d3dkmthk.h includes <uchar.h> on non-Windows to
get char16_t. uClibc-ng only installs <uchar.h> when wchar support is
enabled, so the build fails with:

  src/detection/gpu/d3dkmthk.h:13:14: fatal error: uchar.h: No such file or directory

Add a dependency on BR2_USE_WCHAR and update the comment.

Fixes: https://autobuild.buildroot.org/results/1c721c1fa06a5e1c80e13bd3541be4dc6e29fb93

Fixes: 2c25aaddc430 ("package/fastfetch: new package")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 package/fastfetch/Config.in | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/package/fastfetch/Config.in b/package/fastfetch/Config.in
index 76ebb79dae..6d984c2b97 100644
--- a/package/fastfetch/Config.in
+++ b/package/fastfetch/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_FASTFETCH
 	bool "fastfetch"
 	depends on BR2_USE_MMU
+	depends on BR2_USE_WCHAR # uchar.h
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_13
 	depends on !BR2_STATIC_LIBS # dlopen()
@@ -11,8 +12,9 @@ config BR2_PACKAGE_FASTFETCH
 
 	  https://github.com/fastfetch-cli/fastfetch
 
-comment "fastfetch needs a toolchain w/ threads, gcc >= 13, dynamic library"
+comment "fastfetch needs a toolchain w/ wchar, threads, gcc >= 13, dynamic library"
 	depends on BR2_USE_MMU
-	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+	depends on !BR2_USE_WCHAR || \
+		!BR2_TOOLCHAIN_HAS_THREADS || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_13 || \
 		BR2_STATIC_LIBS
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
