Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A1F606A325
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D0bu8a/k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXyw5BHE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E88D40B1F;
	Fri, 11 Dec 2026 12:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i296s1zDt-iH; Fri, 11 Dec 2026 12:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DCA340508
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992693;
	b=s0tDlahQQRL3a/6ot4WcaQBK9ML5DtEG2+/4wft4TzsHVz+Crvw16j1HjlT8cJqgtzlJ
	 0dM1J/4xs9eFYlcmEv9/cbQ5a03CwP+nN7vQMZVQvikx7AQJGpvQl8v7uVcoFw6rOlrXi
	 Vl1eitW9x6Hk0Szk7TCx2VRSXm6z/pNtaO3YIyiffrTmrCnNDwlYPQ8uoXaI4TjagzEOp
	 4GYSn2+MvdOh6FX+oXO6zyJqQXchAK2s6213gA99ZkIdTmCSqFPBWH8XIIKUzncGd6All
	 BZNnsfzu8ct3pqBv2nSJHWYMM58iLFKQCY+IysCzAzo40iyhwdQrLU/q4/kKik054Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992693;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wMezhonDGLUFYzpbxEIoZSichHz7oiYPKBXI+ucVH2M=;
	b=h2UnmIE28EaA8/P0cYpXpdl/xa9qGA99b3WKqaW1tzZha/qwWThdlSA6WO6tCkwvSy9r
	 ARhMTsCRFxcJ3IvI4W/WIC+peJNtHvAv0fSsjeMluH9T1Fnb2sJqCVOOL7SgYbCWLEKSn
	 ouQxkvh8KUe4SvGBVqD+HlBO9J2HFVtSj44At0RoJDOR8bOOYUfsfo+5Jk2IZiqlWggwF
	 ILwg1ikXSs5xp75eB1tFULr7mBjWyBq4sbhVtsNN7DxMbSMxqCpmwmDwTIHPmJ//cVrdC
	 O7Ou1wfyVf4J54ZpsUdPBrNDywPBIBXPoyEzqLm8oCQayqXj4IXZQ4ka2+s7lh5vJ8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992693;
	bh=wMezhonDGLUFYzpbxEIoZSichHz7oiYPKBXI+ucVH2M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D0bu8a/k0DM44uzWQSjCO1sMr6ETgGuvi+MkD7LGNzQ2GTe+aFA2foBMbm0yclYXM
	 2HgQHv2juQtH070WhzdkGnD93DN3L0F0x/eKfw4xHzoDmDqOmPkPOqXaReFWnvaCT1
	 8OE/lzI6hU9NEyfkp7TYrFBYLvQ9WOjsX2CZ76mpjjjgYkZ1M5n2qG0bI9MDnH4CUZ
	 39G4qeNvp8/X85OJis4fZt1BRenVxL09AtRDHCCqaj930hkOIhAI2mCXm5OXOhKWk3
	 mk0zXIG+3yzQ+bDWvdKBY894sVg0+Ohdij1U4/GOZGpfjv2fuKnr656DVP15vK4WJt
	 OqqT7WrTd1M1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DCA340508;
	Fri, 11 Dec 2026 12:38:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE907111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9534680C75
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cT5KMCmaYlG2 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9994880FFD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IXyw5BHE
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9994880FFD
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so447363f8f.3
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992684; x=1797597484; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cc63sjurl23G1a2WRAW9xUfz3HzetR8iLU/K+xnZbcc=;
 b=IXyw5BHE5eE+5TOCodQeqyW0R2sQfenY76d7c76VmPY5hLrirG5k+fXAU41Uf16VJl
 1QAxK87HAGZywKqWXa9bVMfHJyj4HXSkErAg7u+TsSwsr2CukW/LCHr0jnShWBnMOH/u
 itYjiv6XuayboTA+GgekVAWUC0ncEw7Ie1TLTP1ZD7VlvlfKv/VIGoC75cNo2GsddmlW
 XI5jYedUgDYmgYR6SOfH6ZV1qEAnCKhbcYQL6zddbcdHfHS6cdY/0lSlBT5/qFp8nOIg
 GCCqEH7LUbUKSyawSUZ5Xq69gmZfRucrTK6Z5OVrlPPBxmbjCuhfhpGnSd+oE7WYLidt
 YSFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992684; x=1797597484;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cc63sjurl23G1a2WRAW9xUfz3HzetR8iLU/K+xnZbcc=;
 b=g7x5PuodO9W7mCJfHo5Y5QR1bol+VItSEvUyIqdbMocCjPQ45/CE3iEGdi7emQwNaC
 6e5+vXc2fnoum5UNA3vCoLI+LblfpBDUjZJJGIWkNrayAi/CpauZ7hWDPlQML095pZdn
 /n/64jV9esd1c53o85CHA1gGuQRK1i/dytrNTkQUWys7hl0VqLaSL12ARS2HXfbNVxPU
 EZjIusrLvlPzhRlEE6Lgfkpgy8u/SGcPWF1pJNSch1AjX4oP4Dq0GxoyDMhzA66ntbc+
 /MvxOzaNJXVLQpx5dxFkDyGIPCbjiZqXZFZ6tkW5qLD9WdLwqrq98P6KyVb0XVYFAiPO
 T4OA==
X-Gm-Message-State: AB4q+uHUB5Svu77dv8kY1TMxCgzDR/olerffpd2HbGQIgc/j5xMqtXG5
 Ii84DQrjlfCiCG3gpZfkQGcqRPOmvYpoCQVsiQwvXQmifqOBDVXjisiUZLIstw==
X-Gm-Gg: AZFdTZf9pZkHoJMftAlSzxez1s47coSZnyIq+/H4bT7oi1imSIk2uR705BU00Lt2KZ/
 ir/KmLrukjEkrOFtmuZ0QmwRFnFrzpI41NCiKV8tN0T8EwAZXMI2Cg3yVXKizKUXPwiA/Tuzfb/
 3odTvlTiWRAl5NmEvPm4uOyHq4Y7YwJ5J76vbki/ROPGEFNPZSge8L+j+zAuZpBnRoNu1TrVbUl
 stR9UJy5zhoNTN8Pss8aq/Uk5UGJ0j8XjTeyxMYmvlwhVDvWlO6TG1QlIyeP0h0BfWOif9+L32K
 gOdQnVfkeEnvHSwrs2vWcDUGrrZtR7U3MHySCOZ3ak2bMh9g//McWbnFmz9KrO1fkDtQPTqwAJ2
 6wzORQYbgD7xLKHkApzCPeknOap7+WGGHCCiSMzLY/+zK4okxAXy4HtYV0JZ7FxE+F0OTnhTlKN
 z/rS5ECNBxSrN4UOmmRETXS3aGkgLLyiPiv02jeLSTvCEstCGzZskdWzNhJ/OaAW0G9qQhXt5aX
 5IAmfb+pl/g2wz1SQUYIVjIB+6l4d0fBqED/oeDPlfWDkOBj+caR5QderCSNhrd1x7hDioicEHK
 x1IzP9sUPXeCTdHCAqxLoWh2jFpUXf64TBKW020kSnj85EN2nFUDi5BsCIXlpaUGhBVF89EzOeX
 AYod7qsSz
X-Received: by 2002:adf:e199:0:b0:4a6:4687:233e with SMTP id
 ffacd0b85a97d-4e33a14038amr4102834f8f.7.1796992684303; 
 Fri, 11 Dec 2026 04:38:04 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:04 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:56 +0100
Message-ID: <20261211123759.15815-4-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211123759.15815-1-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/6] package/lua-lunix: add support for Lua
 5.5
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 .../0003-fixes-compilation-with-Lua-5.5.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/lua-lunix/0003-fixes-compilation-with-Lua-5.5.patch

diff --git a/package/lua-lunix/0003-fixes-compilation-with-Lua-5.5.patch b/package/lua-lunix/0003-fixes-compilation-with-Lua-5.5.patch
new file mode 100644
index 000000000..fb6a84738
--- /dev/null
+++ b/package/lua-lunix/0003-fixes-compilation-with-Lua-5.5.patch
@@ -0,0 +1,32 @@
+From: Francois Perrad <francois.perrad@gadz.org>
+Date: Wed, 9 Sep 2026 19:03:27 +0200
+Subject: [PATCH] fixes compilation with Lua 5.5
+
+luaL_checkint & luaL_optint are unconditionally available in Lua 5.1 & 5.2.
+Starting with Lua 5.3, LUA_COMPAT_APIINTCAST is needed.
+
+LUA_COMPAT_APIINTCAST is implied by LUA_COMPAT_5_2 & LUA_COMPAT_5_3, which become useless.
+
+Upstream: https://github.com/wahern/lunix/pull/24
+Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
+---
+ src/unix.c | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/lunix-rel-20220331/src/unix.c b/lunix-rel-20220331/src/unix.c
+index 2e0d77a..d5ced29 100644
+--- a/lunix-rel-20220331/src/unix.c
++++ b/lunix-rel-20220331/src/unix.c
+@@ -54,8 +54,7 @@
+ #include <poll.h>         /* struct pollfd poll(2) */
+ #include <regex.h>        /* REG_* regex_t regcomp(3) regerror(3) regexec(3) regfree(3) */
+ 
+-#define LUA_COMPAT_5_2 1
+-#define LUA_COMPAT_5_3 1
++#define LUA_COMPAT_APIINTCASTS
+ #include <lua.h>
+ #include <lualib.h>
+ #include <lauxlib.h>
+-- 
+2.43.0
+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
