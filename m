Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09C0606A32D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kQZDA2qp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHel04a2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD2B460A72;
	Fri, 11 Dec 2026 12:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sCUS2WcqCijs; Fri, 11 Dec 2026 12:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B11D260A87
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992690;
	b=bCW803ey8Tfv5sKehJwwnvY0gM6OaJUnx2BbL5sP2xIwzR9bwXj9eesiblct4lkIVYW6
	 88DL8WOSvFaiflLlyflhKpPj96ucHaDcPXa272uyRY0Ua/eo8HT+Z7S2+wnF+Xip26gda
	 Z4d8RPhM1DRv5P5TwI2fxW8B8ALe0XVFM07hz3UPuVimW2QwcOS30w/E69FwGs2BE+Uf4
	 JxMzja4IAjr48dRTwcBjeL6mcwrAnIvmOGsw3FQ026T2PbduksQM0Gq1gq+Lol987Qj52
	 C3+CJFK6DIqyKwtQtg7O9UAHOEqEcgQ7PBttNjrQC9MlanahGX+geG7/7Id2xmEr4cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KCww1Lb0gUZkCO7+opM5IOC/4i7et9VdLJV3+hiGWLc=;
	b=YiPm3Gof9zXpdmgBO4Cd6YmLuAD1gg6iHOoXs4TJgoOqT8kWcO2QyxoTQOxwf6zCPnzO
	 y4mN6r8Qs1msChU+ziDpPVnmBn/4LSjZa9eV+1k+VXrvgRAJ1iX6Ud2BE2eYRMiOSH4wf
	 RR6GjZXwpfkzWbgG+P4GKphYKq5gnQHGRoLw8GyVWEKJ8+71qEjOsMQ9O1zM8/n3jhpO3
	 DwXNO+xsd6M+PyphFWj+hlSntdO9LDJylhACkB6RArxmbhbF6oQt9YtVtgk0JJ4Mjk6oN
	 ZNcd8Dn3y9k7o6doGC+gs0gzE+u9lMY5kuym+AGqK3qYPlNYk+hwvx/OIX1YIrBYscQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992690;
	bh=KCww1Lb0gUZkCO7+opM5IOC/4i7et9VdLJV3+hiGWLc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kQZDA2qpWbwhVrCJZtNo5fK1yT0SXlNNzVGqypUN+kfU3N9N8CPoEQUS085G5MlrJ
	 hpyIfb2VqUJg0jQfnjRl3mVTYI4uMZFEyFd2BmvudI/Hl14h+Keh28al/nPCAFkPCp
	 p1bJFy+2F/sPYWLVvZWZsHV34jvALF1xu+3/Jduk9YsKLnVxbbR/CV4b9X3uV1saZ9
	 PnJLl+70ZtErlk5WQil3qeEnR2oY8JhuRlnQjdyQZmHrHcS+Thrub3snwNuvYlURjX
	 bbYIBHULs83zLZ+pc0+1Eh2VTnPcRNdLwnR7m3iiiW31ny0vaMho/TV3Mdgvt8OGka
	 1tnVMOb+l+yfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B11D260A87;
	Fri, 11 Dec 2026 12:38:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63E21762
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 61D9880C75
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyt0R53Ruvlf for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3247880F5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rHel04a2
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3247880F5F
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:05 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so6613935e9.3
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992684; x=1797597484; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZPPn4Yl9YU5jAUkSZBm9pwppeO4vKik+fbwQl8yMwpw=;
 b=rHel04a284bcbgHrLEgFXkIaCvYKp9gm7ln3TSFoNSM5aZI8OL+eqhdiz6rNVJKtxY
 HeculmkyQR7iF8t/7JH2XmQ2a4+V6Z70/U+qC59wXRHR+peQLj8vTNlrZiJKMa8CwvJ6
 Odrh6Su9X9cbTJf6Z4Buoen38L4pBok2BMqry+dza2p6iwcPdOAnL5yAW2zBXqGG40vq
 GbWXkz4cPNDBwvwRVcXLjenWq/PiBfx9NEJarvTg6IleNi78Nz7ZBAQdfJMCLFJXdW20
 CmF4sGSd9iCbAnTOCUxbdXGdLHmzpGU6mq+R2UZBqOpuWQLtyKAcZMcH9Gf2+W5XPSSd
 qMwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992684; x=1797597484;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZPPn4Yl9YU5jAUkSZBm9pwppeO4vKik+fbwQl8yMwpw=;
 b=qzv7KqJUAXkCkyF2Y8Y/W5Jnc6Op+w+Bm8Dy8ToJzfE8WN9b00w47n+exqiJRV7Zuv
 0dz2DRCXkejX/ThNV2HyOBoiI23mVMPh7aTJBdmCLdvvmZ3Armarx+mx9TiekRjbl1N8
 l/JSWyb4N5CFNnchRNiVWzGro9t0t2EblwV5ODu64m+Ebv4cnb5St7yXZFK/68UPCLmA
 emN+aVxcrL/qaFUCvMTLaQwtSl7li46jdnjS3K2BayfuBNLOw20DkTMHvnZLqmdd+1cH
 zUtkk6kP30B3+H3Chaw0tTOI76K3vFa8CxK8xevEYfu86p9MiG+NPVGiPtaogJlXA0qC
 VpTA==
X-Gm-Message-State: APuU4Z9KFL6e+9o+JGH25T4cC4kOT6XMxgqtmJ41FoQlt2tKj2obADIM
 detYJG20O6sBqHN2B1Qq/vqDivR6nJ/fly2aHG1UMOTAxpldxkCaAZkdzK+FeA==
X-Gm-Gg: AZFdTZfj0bzI1g0X28bWZzbbANqVALxq9EqPCE0wFsP42w4ESwIONrfS/E8OXdoMImo
 nEEPOhmcKmO9ccfmFHN3woSVP/iI8Hj9PPPcoziXXYce6X63p6cbBr2D9pDlpxn1K2VWBY49o1D
 jUBT+6VD+ElScw7e1YjoB+JDT9q7UC5EQrEYsM3Sda9JQRwzEwIGtcGzfQTHS0PKjnXumF1nRHV
 KoOQDm+DBnhOKSpN1IypYmSJVw8UeHZB2wrxmjfQjZlyRGn1OCqSGgsc3ceHcgZzMl0PKtzJw+T
 xsW2cWa4dx+BBk2dTqU1WA1BIbQwuxg7+ULmA7ZJ7PTn/ochvGhaClSHpCZsR3qLhheg3vSQnv0
 5Fk0NZOkXdeEm7O15ia4aLfmiBqWMx7vJUx2qS8O+XkO+sdh83e9zZFwK6wRFR04I7rEfqTaIaN
 PA2EaBTodQu03gGYA0t0Fpjuz6OXXCFdlUpdz0uXKRa0VDzhw3tR4+chx+QIKehCtYQQgaWkUun
 3VylYAz6/PTy6izUZkIw85+5byOTLvXcGL8Cm3+ka8DhXZXg8RHtOW0XufByGAKGg6Mw72gipRx
 qujGoOurkozdwpwaM826gCiaYvGPxOZ9YFWGTqd8Dpgob5my4Qysz/EC6lO4QmAQ35pFfhASu0f
 nQrAaybha
X-Received: by 2002:a05:600c:3e0d:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bc27a06d60mr52846475e9.16.1796992683700; 
 Fri, 11 Dec 2026 04:38:03 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:03 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:55 +0100
Message-ID: <20261211123759.15815-3-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211123759.15815-1-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/6] package/lua-bit32: add support for Lua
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 ...01-Update-version-checks-for-Lua-5.5.patch | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 package/lua-bit32/0001-Update-version-checks-for-Lua-5.5.patch

diff --git a/package/lua-bit32/0001-Update-version-checks-for-Lua-5.5.patch b/package/lua-bit32/0001-Update-version-checks-for-Lua-5.5.patch
new file mode 100644
index 000000000..e375410da
--- /dev/null
+++ b/package/lua-bit32/0001-Update-version-checks-for-Lua-5.5.patch
@@ -0,0 +1,57 @@
+From: tobil4sk <tobil4sk@outlook.com>
+Date: Mon, 16 Mar 2026 15:24:15 +0000
+Subject: [PATCH] Update version checks for Lua 5.5
+
+note: lua-bit32 & lua-compat53 share the same repository https://github.com/lunarmodules/lua-compat-5.3,
+but they use each a specific rockspec which acts as a compilation recipe (in bit32, only lbitlib.c is compiled)
+
+Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
+
+Upstream: https://github.com/lunarmodules/lua-compat-5.3/commit/9c6f75a88db1462ff655dc006588b25d3bc2a5be
+---
+ c-api/compat-5.3.h | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/lua-compat-5.3-0.10/c-api/compat-5.3.h b/lua-compat-5.3-0.10/c-api/compat-5.3.h
+index 4f8e58e..64b3a8a 100644
+--- a/lua-compat-5.3-0.10/c-api/compat-5.3.h
++++ b/lua-compat-5.3-0.10/c-api/compat-5.3.h
+@@ -398,12 +398,32 @@ COMPAT53_API void luaL_requiref (lua_State *L, const char *modname,
+ 
+ 
+ 
++/* declarations for Lua 5.5 */
++#if defined(LUA_VERSION_NUM) && LUA_VERSION_NUM >= 505
++
++/*
++** Internal assertions for in-house debugging
++*/
++#if defined LUAI_ASSERT
++#  undef NDEBUG
++#  include <assert.h>
++#  define lua_assert(c)           assert(c)
++#endif
++
++#if !defined(lua_assert)
++#  define lua_assert(c)           ((void)0)
++#endif
++
++#endif /* Lua 5.5 only */
++
++
++
+ /* other Lua versions */
+-#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || LUA_VERSION_NUM > 504
++#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || LUA_VERSION_NUM > 505
+ 
+-#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, or 5.4)"
++#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, 5.4, or 5.5)"
+ 
+-#endif /* other Lua versions except 5.1, 5.2, 5.3, and 5.4 */
++#endif /* other Lua versions except 5.1, 5.2, 5.3, 5.4, and 5.5 */
+ 
+ 
+ 
+-- 
+2.43.0
+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
