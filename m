Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0331606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bN06nfK/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya/8TDRz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F77F60884;
	Thu, 10 Dec 2026 09:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f4ikKPN8JfMQ; Thu, 10 Dec 2026 09:35:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 939D26087E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895302;
	b=T7+BvEGjKGMSIlsVt33qsJaIMQt2k1VJH266KYn2cKEDJLVn2t2OMb5jDMwNF2wxIdrL
	 3PLVF8dYotsCa03qa82gSX1tUXNT28eTS0dT/ruplnCr3zHW2UyPClRjO/vWlX5o3w8LX
	 m1RXMoIh6YC7sygTl2fngal4CuzL7eCrN0uQioQLPHLpui4pw2W63kAqzmrVvHU8k7bTe
	 irnV2MrjaiVSd2X7xOf/NHBGp97W3rFe4pPoIMnw1hC5sWrSL7mN8Ky3NCpcqr/2hcUPO
	 kPAuSu4cwmdKN73JNFOyhAa7+TSWJFGHljx67ivukVzfHvPDnj4lM5vf0z3kPIMt21Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895302;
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
	b=M3KquRLg5DqEiUXVCd3emOdchv9Na1BVjQAv5Y4/m/Y61S8GKAzfMxi0dvuAr5lJGnkr
	 A1X+CQ7rj9GtS2DJqNUpkTc58GY8E2CSJQz1nyOjJ2NOQMpVXuakRaZtxBK97Jdm1Q545
	 m6zCGvLv/uWGyZrgLGOdUm3XnfefNZo1Bg3G5qszemZTfknsT2djAvy6vnRmVwbTA2Sew
	 RY1p7kZqLri/yHOrrNxHvkZe3bsdrZIgxqZ1KqC6qAt1IEzIwNbg/M09K2ADz00O3Pact
	 2T8OCqGZo+oEiwFfi3nnd3XTbb9RH7OHGUvfGWO+PluPPr0wcgbYotVpmeme3t5qYmg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895302;
	bh=wMezhonDGLUFYzpbxEIoZSichHz7oiYPKBXI+ucVH2M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bN06nfK/2ezkOSa40wC6n6R3hfD/8s92CMFWC2SqR32vnd7wfaQAvUSF3OzHL94w+
	 1vmUJGS037R79j8CujtN543KoOmNPTTD3gxWUa0HT7lRFH95BWY1teYsNrx20SGSbE
	 ObTBlDe8o6Lb1CaHmcVo7ba0uGJRj1oX55Wq8VuoZpl9lmzhRJBH+rze8Qe8ttEtaR
	 oct5pwqedBaWi4lJjyuPv9gr5kc2OZNLDl643eTIUfl9HAzkZ/WcddSl3Zbn6ijH2z
	 9ES9zYawY8o91yGTpoaQcjzU3s4BvqjmdwlBqr36gFdaPkuj1UW1vCEOTl9J5wHweh
	 kofELs3v0ws3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 939D26087E;
	Thu, 10 Dec 2026 09:35:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08F5236A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF31781F5C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3lBDEx-Ag4R1 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E03F681EF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ya/8TDRz
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E03F681EF5
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso6283575e9.0
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895294; x=1797500094; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cc63sjurl23G1a2WRAW9xUfz3HzetR8iLU/K+xnZbcc=;
 b=ya/8TDRzimKHCXAwQbUIvN8zwh5pJ+0FuJHK0jlnwwC4Et2+U0Ye3A1PWZJP7PFb/C
 5grL+GJ+VzWvRnUDBjtEEMrFqQMH69WyyNGZW8q1loHGFAwNJOfoyk6Rb8wtk3ltuLYE
 gEsg6t1KXtmRV+pCF5Kztipau2atZP8+ajssWVmqEhUy3LveRCkFEH1l7o0m2/JYGVq3
 p4mMB3gl3sH8VinCp2IduHMxdqDm7u+Kj0nZHh8sWf5VX0ik2Wyv8BFS8Ytado2XSQ/p
 Y2LbVdETZX61M0h1RuMHjHv0l/z9CaXfOMmc9M3JuWBft54ZbY62A1hLZiYzkcc7JfWX
 jmFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895294; x=1797500094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cc63sjurl23G1a2WRAW9xUfz3HzetR8iLU/K+xnZbcc=;
 b=jUIIoQ2p5nY+ygMPFotRMkJTiGWOUoFlVRGcSLReORV4YmWy1hf0XDGeIZw+CWDxZp
 /SPg3zXyfIYZv7FE596mG+JrDjtwX1PaJrlv4g3k8Aa/3Q8HsW14jqWpCCdsMkQvbXR8
 fVxsfHyF1I8t8ktWj8xG9eX+wod/vbQVooG3RrreppKcXyvwWanQWG7lAmAxDf7UAseP
 D9qsFFeDaxF/DtsHWtpU4g1ELzpbJ7xM9UqAzufZXZ+ua0+YZviN68w7zSP/WaOAbhEC
 xFVvAZH8ROTHbqpxKwMaWMBqDl/UfeLnSikdwQbDSI1s8ilAFAjt4JoDH3WUeky0K3Zc
 4/5Q==
X-Gm-Message-State: APuU4Z9CGmAgKDkHkq2Eh+r/g8CsrySWXeLYbdv1O9lJxQAnIdgAK0Nk
 DXwPQVEjIsvEBsniJ2fml+ymzmBhHrkCMPOyYq/bYgYQC0Vu6ENoT33eR/gpkQ==
X-Gm-Gg: AZFdTZeAOdcI6bleeks2egoIRXjEB0XEPLZpDe+HitIF5oeYKrI/qOQxoa0YMlx8Ve2
 VRj+k9lJ2CNeIGbNYjQDgHiy48ntC7t+bWTj+5ncM1CtBQ+PeChvGHjknMQTtsmY3c9D83KjMDG
 kvEfxfUCFuHUkPch1PV7bYJs522XHo42ZWFEZ6EckSpwmqU4NIauq1u1eJKgzn0tmj52353J7Xn
 gwl8urWSfQjR5mqFOroC1Ao3TGw5JKkdV1sQgrDHh6Q7+rP66XjL1vNHreEvqZX4ZwD0s6YKTCK
 nL+Uk/0IBktBCnMKzPn01FGojChpQxybs1cuJOTs3w1OWqldzOp4UaaLNwlDASmkDjbwHEm7TF0
 mBJOrKzmIzQUUxo+9JQyzTplbkYt6qkhI6vAICVzAtGKySt08LkyJc9YmsqZrk2WrpvtMMAVfyU
 tf+E0LwGcQyY8V2dZopdPub5fthalft5vsgnCD+8LVHUCdjOP8Oz6WkT7TIta7FkZztYTLaOJpA
 Qc9O/eXSl9hf4acZp7d5EpqTKHDBowM2EkccNuTH8PTzxL0nm8wMSzYpO5fs2/vBNQbAnbZANhZ
 rRw2/esQhjQWKP3yiSohPqqj92Q7oFhryCfA4dfzQ2XJt1QYqlg7yMufOo+88o3mj2ED8nZikqi
 NJdMvmeQX
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bc19d0b4fdmr39048095e9.0.1796895293736; 
 Thu, 10 Dec 2026 01:34:53 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:53 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:38 +0100
Message-ID: <20261210093442.2993-4-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/6] package/lua-lunix: add support for Lua 5.5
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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
