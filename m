Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB3C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WRipWlFa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOVGabP7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3964A81F5B;
	Thu, 10 Dec 2026 09:35:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t7ltiX7ASb6W; Thu, 10 Dec 2026 09:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4E8E81F64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895307;
	b=LSFN5Q7/TC97B06fG5/Ws/JbprUAyIAZgRZ7W7jn+irhMIUfe06uEZ9v55jWrYCpNqr0
	 rbghl0G6asTZcdl089RRxL2h+gRARt4V7g5yKcYe8dpqcqgSDNfBvVg3zWBLPFOw2YNOr
	 1rtdznC9mnLuKZlcn1sDT9E6K8EAWNj1dEDD+oitpCCMi4GYSMsvAx5aqL61DxuJ1AcH+
	 L+ruEaTGaWryX+qWGekz56cFKNO1OSolSEF/TcCLm89svkQKyAVViCg3SoUdUW32rMGuZ
	 /NNURKJZuYgg2ZoPKU9zQwsYX5DOKPZXy6ca9c54aTrrTNCD+erw5KDimAFEi7X26iQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895307;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/I/pXWwHj2rBh/5qRXa6jlNboulyYJX3EUBPghjXzz4=;
	b=Qfd+LJbQysG6pPQJYIDCQZNiF8cnEBe4b4ktQ83i3Oxex0CkE7zA3o1f1ExJxcPxF0gV
	 ISgfyKen/fgD5PjAL3HjrS5pU2IDwjfo68Dsdm153Na7MXD1+HUR6A3DywFUHlf2cr+yZ
	 i07lqDv2Lp1XTB3PTZGVkhY3SBPuUDVufgb830wc4suu2e683EWhT4Mh5mst79gQ+r6fd
	 2lKUnQEhEj5IlMCKT2wD3ON4GJkx5zhyZLJxsPOSriJsiFCskk3Tu1X98JW13rfaBXdQP
	 rZwQDZyvBNY4U6bWm64e0mvEWsrg8/kiEj6/8k6ricXviFpPhgKbyQpP1Xv82D41lIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOVGabP7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895307;
	bh=/I/pXWwHj2rBh/5qRXa6jlNboulyYJX3EUBPghjXzz4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WRipWlFaXkY2iSNWSDQiq9VSdsRK02NeQTy1mUmCN9r6CF4/HiOT2U/4w7t912O9o
	 +oXe3ouyWumzKLieejJsrUfVt4OdrefDSMbkevVrnnV3hk8XLCn6LpOhfv4BOeMKrN
	 Y9VFzV4XmIBxupExuTle2uKN/UxrtVQtcQDeGJXih1V0WeIAi1iMvoFYZFIXJcEDz+
	 5c364m4KoUbdxWWTOi1m9Cbi/e84zlgatP3a/sf/NzgpPL0M5lLe5grHXy0YQohjhe
	 oc0lpqJLauGbDYoIF8U6dy3h5FPiQiUj4EafS/FluSKYxiTFYbebYsKKMImtGfPfhh
	 v+EDOSQAmnr6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4E8E81F64;
	Thu, 10 Dec 2026 09:35:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AD0F36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3CCE081F64
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yDkrPLLYh1CY for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 64CC281EF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yOVGabP7
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 64CC281EF5
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc1cb35093so2755055e9.0
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895295; x=1797500095; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yU1dcYGahAayOj5i6+4cO61cSEUt4CbmOjWtE9eBSZA=;
 b=yOVGabP7MI6RyjbqbWrrNir+l5CE9JIcIyp4EpSmO9s70XZLHoG6dwJMVSyQeaRd9R
 hG/jTjJUC5GPq5pqWSNiZrHhkubPUp/W+eiQGuHE/P1+m3Sgj98zjM/RN0f4A7SpsCgk
 mkOK8Cu2KJz1jMfoWqBJIozChzc/8AbHgrD3sxQwAmRxehnnlG69WKuBtSY6+SBbbr+l
 8YR4jPXyOCyv8zXhcJurN/u/Jq70YY46X9IqUARsKkDaoPerLwxuk26UssLL0eZvZTha
 FLF6neeko9NIZrSslv0hfKuX9E4WwRDbAzK/5DsAB3zInqVcHkGCEXVK4KrPJbqjxt+7
 qD9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895295; x=1797500095;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yU1dcYGahAayOj5i6+4cO61cSEUt4CbmOjWtE9eBSZA=;
 b=zhZ+U48MwahnUircKwQ+SNgd3mbSAoucURNnOdA2Vs8E55cCkj1hEaY7V5CJZWbkBo
 Fqqcc6spjJGdcKDcNMcDjr1SmySz1251cv1MEfWYRE0qONUf6UzI0WwnaW46DI1hBDH7
 LxmxNKqtq/hGkZHpLDCEVorTH9LMf8zV+MX0VOa8xWn/KhyiWzgH/w0RI5Rjk2LUuNi2
 N1kDUNkgwGcnonXIoFZAhIjLapB0BOHai4NcVsmDRrhODVot+kgXAy0AhnYi4IZgkOo5
 wQJTyM4vMq9wUommpGXmkKrW7UR5rTut1SRaSB++SIWEoi6olADHKzmIh1Jj6+sH5bEg
 006A==
X-Gm-Message-State: APuU4Z/HO0SrpGv2T2nPDBq/xK9R8TadGoZHi9oByHC6G0tZ/dQ7y/Xt
 eUR7QcrsUr4M+zRXh5hJPsJ0yxNV6vrieJdxyjTkLBV23QoDImsIRP3Le7caQQ==
X-Gm-Gg: AZFdTZd+P/cXFv5TJJfxzrcZVHr1cqrR4rPV9UXhmVPeuM9QzKsp/U6eync1FpdNQeq
 53cwEpn0tPLPLaivMddudrUt6RhYsF44uqhNztiDqPRwqQXxsaRnhZ/0+qTFeLeLUm8E75Xi2lV
 E5AoRNP7En0+FxSIQP8NOEf0MHxjC4+9Dw2Uf7uhReNI0a5B9ZLi1rnewgghkMlDcK6QADxUMbE
 hH6pGnuCMcQBZLx/jMLF7gupHCUoz/7cD3W0Fbllx9D3ugVQSGFomjuSZv3Gu6WUDqXtqC9lgPu
 upU9jJ+APxn+wgqFQLvbNHQJSWdpYEMSq0WzxYTY905hXnJp9i9UE3rrLQmeIIJ2R3/FvnnLQ2E
 CMGvBu/LjrA/Ms+AFoXdOOoUel28sK6yhS2kbTm57F9grliiBRMHpf/wai9fa0M3LHydn35TJfC
 qmjbgY05HbXt9smLEz5yD4/ynXcSbJTrZS3a8tEmmsw6aC74g0wtkCso7ipA0UveaBKeRIa5KG1
 oGlSpCDTgc4PjOeBFOaLzpRInZCvLVWXuIz9cEiYs5vQUI51m9n0FlDevOA0lHW8CV2MO+DGhow
 LcLO7j9PJh7qC7k8E0TM6kbSy48bAiEiGGSkVZZKMuvpteHRM6wOmU3r/lyAif2eeCeCs0T/oes
 KFJOYHWAC
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bc0ecc557dmr84031425e9.2.1796895295041; 
 Thu, 10 Dec 2026 01:34:55 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:54 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:40 +0100
Message-ID: <20261210093442.2993-6-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/6] package/lua: remove Lua 5.3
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
 Config.in.legacy                              |  9 +++
 package/civetweb/civetweb.mk                  |  2 -
 package/domoticz/Config.in                    |  6 +-
 package/haproxy/haproxy.mk                    |  2 +-
 .../lua-conciseserialization.mk               |  2 +-
 package/lua-flu/Config.in                     |  6 +-
 package/lua-lgdbm/Config.in                   |  6 +-
 package/lua-messagepack/lua-messagepack.mk    |  2 +-
 package/lua-mqtt/Config.in                    |  5 +-
 package/lua-sdl2/Config.in                    |  6 +-
 package/lua-sdl2/lua-sdl2.mk                  |  2 -
 package/lua/5.3.6/0001-root-path.patch        | 18 -----
 .../lua/5.3.6/0002-shared-libs-for-lua.patch  | 79 -------------------
 package/lua/5.3.6/0003-linenoise.patch        | 23 ------
 package/lua/5.3.6/lua.hash                    |  6 --
 package/lua/Config.in                         |  9 +--
 package/lua/lua.mk                            |  9 +--
 package/luainterpreter/Config.in              |  4 -
 package/pkg-luarocks.mk                       |  5 +-
 package/wireplumber/Config.in                 |  6 +-
 package/wireshark/wireshark.mk                |  2 +-
 .../testing/tests/package/test_lua_sdl2.py    |  2 +-
 22 files changed, 36 insertions(+), 175 deletions(-)
 delete mode 100644 package/lua/5.3.6/0001-root-path.patch
 delete mode 100644 package/lua/5.3.6/0002-shared-libs-for-lua.patch
 delete mode 100644 package/lua/5.3.6/0003-linenoise.patch
 delete mode 100644 package/lua/5.3.6/lua.hash

diff --git a/Config.in.legacy b/Config.in.legacy
index 8efc47688..4f5ae45a9 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -144,6 +144,15 @@ endif
 
 ###############################################################################
 
+comment "Legacy options removed in 2027.02"
+
+config BR2_PACKAGE_LUA_5_3
+	bool "Lua 5.3.x version removed"
+	select BR2_LEGACY
+	help
+	  The Lua 5.3.x version was removed.
+# Note: BR2_PACKAGE_LUA_5_3 is still referenced from package/lua/Config.in
+
 comment "Legacy options removed in 2026.11"
 
 config BR2_PACKAGE_PRBOOM
diff --git a/package/civetweb/civetweb.mk b/package/civetweb/civetweb.mk
index 8bfb95ebf..85919108a 100644
--- a/package/civetweb/civetweb.mk
+++ b/package/civetweb/civetweb.mk
@@ -38,8 +38,6 @@ CIVETWEB_LIBS += `$(PKG_CONFIG_HOST_BINARY) --libs lua`
 CIVETWEB_DEPENDENCIES += host-pkgconf lua
 ifeq ($(BR2_PACKAGE_LUA_5_1),y)
 CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=501
-else ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=503
 else ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 CIVETWEB_CONF_OPTS += WITH_LUA_VERSION=504
 endif
diff --git a/package/domoticz/Config.in b/package/domoticz/Config.in
index a12f2322c..7b729a126 100644
--- a/package/domoticz/Config.in
+++ b/package/domoticz/Config.in
@@ -7,7 +7,7 @@ config BR2_PACKAGE_DOMOTICZ
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # mosquitto
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_USE_WCHAR
-	depends on BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS # boost-thread
 	depends on !BR2_TOOLCHAIN_HAS_GCC_BUG_64735 # exception_ptr
 	select BR2_PACKAGE_BOOST
@@ -33,14 +33,14 @@ config BR2_PACKAGE_DOMOTICZ
 
 	  http://domoticz.com
 
-comment "domoticz needs lua >= 5.3 and a toolchain w/ C++, gcc >= 7, NPTL, wchar, dynamic library"
+comment "domoticz needs lua 5.4 and a toolchain w/ C++, gcc >= 7, NPTL, wchar, dynamic library"
 	depends on BR2_USE_MMU
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || \
 		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || \
 		!BR2_USE_WCHAR || BR2_STATIC_LIBS || \
-		!(BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4)
+		!BR2_PACKAGE_LUA_5_4
 
 comment "domoticz needs exception_ptr"
 	depends on BR2_TOOLCHAIN_HAS_GCC_BUG_64735
diff --git a/package/haproxy/haproxy.mk b/package/haproxy/haproxy.mk
index b572a775c..417d862e0 100644
--- a/package/haproxy/haproxy.mk
+++ b/package/haproxy/haproxy.mk
@@ -40,7 +40,7 @@ HAPROXY_MAKE_OPTS += USE_THREAD=1
 endif
 endif
 
-ifeq ($(BR2_PACKAGE_LUA_5_3)$(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 HAPROXY_DEPENDENCIES += lua
 HAPROXY_MAKE_OPTS += \
 	LUA_LIB_NAME=lua \
diff --git a/package/lua-conciseserialization/lua-conciseserialization.mk b/package/lua-conciseserialization/lua-conciseserialization.mk
index a777a4bae..fb7037104 100644
--- a/package/lua-conciseserialization/lua-conciseserialization.mk
+++ b/package/lua-conciseserialization/lua-conciseserialization.mk
@@ -6,7 +6,7 @@
 
 LUA_CONCISESERIALIZATION_VERSION_UPSTREAM = 0.2.4
 LUA_CONCISESERIALIZATION_VERSION = $(LUA_CONCISESERIALIZATION_VERSION_UPSTREAM)-1
-ifeq ($(BR2_PACKAGE_LUA_5_3)$(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_CONCISESERIALIZATION_NAME_UPSTREAM = lua-ConciseSerialization-lua53
 else
 LUA_CONCISESERIALIZATION_NAME_UPSTREAM = lua-ConciseSerialization
diff --git a/package/lua-flu/Config.in b/package/lua-flu/Config.in
index 9b55ce5ab..97a81e0ab 100644
--- a/package/lua-flu/Config.in
+++ b/package/lua-flu/Config.in
@@ -3,7 +3,7 @@ config BR2_PACKAGE_LUA_FLU
 	depends on !BR2_STATIC_LIBS # libfuse
 	depends on BR2_TOOLCHAIN_HAS_THREADS # libfuse
 	depends on BR2_USE_MMU # libfuse
-	depends on !BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_1 || BR2_PACKAGE_LUAJIT
 	select BR2_PACKAGE_ATTR
 	select BR2_PACKAGE_LIBFUSE
 	help
@@ -14,6 +14,6 @@ config BR2_PACKAGE_LUA_FLU
 
 	  http://piratery.net/flu/
 
-comment "lua-flu needs a toolchain w/ threads, dynamic library, Lua <= 5.3"
+comment "lua-flu needs a toolchain w/ threads, dynamic library, Lua 5.1 or LuaJIT"
 	depends on BR2_USE_MMU
-	depends on !BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS || BR2_PACKAGE_LUA_5_4
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || BR2_STATIC_LIBS || !(BR2_PACKAGE_LUA_5_1 || BR2_PACKAGE_LUAJIT)
diff --git a/package/lua-lgdbm/Config.in b/package/lua-lgdbm/Config.in
index 5d8636aff..bf43091ca 100644
--- a/package/lua-lgdbm/Config.in
+++ b/package/lua-lgdbm/Config.in
@@ -2,14 +2,14 @@ config BR2_PACKAGE_LUA_LGDBM
 	bool "lua-lgdbm"
 	depends on BR2_USE_MMU  # gdbm
 	depends on BR2_USE_WCHAR  #gdbm
-	depends on BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4
 	select BR2_PACKAGE_GDBM
 	help
 	  A database library for Lua using GDBM.
 
 	  http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/#lgdbm
 
-comment "lua-lgdbm needs needs a toolchain with wchar, Lua >= 5.3"
+comment "lua-lgdbm needs needs a toolchain with wchar, Lua >= 5.4"
 	depends on !BR2_USE_MMU
-	depends on !(BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4) \
+	depends on !BR2_PACKAGE_LUA_5_4 \
 		|| !BR2_USE_WCHAR
diff --git a/package/lua-messagepack/lua-messagepack.mk b/package/lua-messagepack/lua-messagepack.mk
index 7e5ab006c..b1682d0d8 100644
--- a/package/lua-messagepack/lua-messagepack.mk
+++ b/package/lua-messagepack/lua-messagepack.mk
@@ -6,7 +6,7 @@
 
 LUA_MESSAGEPACK_VERSION_UPSTREAM = 0.5.4
 LUA_MESSAGEPACK_VERSION = $(LUA_MESSAGEPACK_VERSION_UPSTREAM)-1
-ifeq ($(BR2_PACKAGE_LUA_5_3)$(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_MESSAGEPACK_NAME_UPSTREAM = lua-MessagePack-lua53
 else
 LUA_MESSAGEPACK_NAME_UPSTREAM = lua-MessagePack
diff --git a/package/lua-mqtt/Config.in b/package/lua-mqtt/Config.in
index b71331905..b8f040958 100644
--- a/package/lua-mqtt/Config.in
+++ b/package/lua-mqtt/Config.in
@@ -1,11 +1,10 @@
 config BR2_PACKAGE_LUA_MQTT
 	bool "lua-mqtt"
-	depends on BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4
 	help
 	  client library for MQTT 3.1.1 & 5.
 
 	  https://fperrad.frama.io/lua-mqtt
 
-comment "lua-mqtt needs a Lua >= 5.3"
-	depends on !BR2_PACKAGE_LUA_5_3
+comment "lua-mqtt needs a Lua >= 5.4"
 	depends on !BR2_PACKAGE_LUA_5_4
diff --git a/package/lua-sdl2/Config.in b/package/lua-sdl2/Config.in
index d0c1b91eb..dcf8bb69c 100644
--- a/package/lua-sdl2/Config.in
+++ b/package/lua-sdl2/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_LUA_SDL2
 	bool "lua-sdl2"
 	depends on !BR2_STATIC_LIBS
-	depends on !BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_1 || BR2_PACKAGE_LUAJIT
 	select BR2_PACKAGE_SDL2
 	help
 	  Lua-SDL2 is a pure C binding of SDL2 to Lua 5.1, Lua 5.2,
@@ -9,5 +9,5 @@ config BR2_PACKAGE_LUA_SDL2
 
 	  https://github.com/Tangent128/luasdl2
 
-comment "lua-sdl2 needs a toolchain w/ dynamic library, Lua <= 5.3"
-	depends on BR2_STATIC_LIBS || BR2_PACKAGE_LUA_5_4
+comment "lua-sdl2 needs a toolchain w/ dynamic library, Lua 5.1 or LuaJIT"
+	depends on BR2_STATIC_LIBS || !(BR2_PACKAGE_LUA_5_1 || BR2_PACKAGE_LUAJIT)
diff --git a/package/lua-sdl2/lua-sdl2.mk b/package/lua-sdl2/lua-sdl2.mk
index 43fa2668c..e8d9a662b 100644
--- a/package/lua-sdl2/lua-sdl2.mk
+++ b/package/lua-sdl2/lua-sdl2.mk
@@ -12,8 +12,6 @@ LUA_SDL2_DEPENDENCIES = luainterpreter sdl2
 
 ifeq ($(BR2_PACKAGE_LUAJIT),y)
 LUA_SDL2_LUAVER = JIT
-else ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-LUA_SDL2_LUAVER = 53
 else
 LUA_SDL2_LUAVER = 51
 endif
diff --git a/package/lua/5.3.6/0001-root-path.patch b/package/lua/5.3.6/0001-root-path.patch
deleted file mode 100644
index b41df3ecb..000000000
--- a/package/lua/5.3.6/0001-root-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-Adjust installation location to /usr.
-
-Upstream: N/A specific for Buildroot build
-Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
-
-Index: b/src/luaconf.h
-===================================================================
---- a/src/luaconf.h
-+++ b/src/luaconf.h
-@@ -200,7 +200,7 @@
-
- #else			/* }{ */
-
--#define LUA_ROOT	"/usr/local/"
-+#define LUA_ROOT	"/usr/"
- #define LUA_LDIR	LUA_ROOT "share/lua/" LUA_VDIR "/"
- #define LUA_CDIR	LUA_ROOT "lib/lua/" LUA_VDIR "/"
- #define LUA_PATH_DEFAULT  \
diff --git a/package/lua/5.3.6/0002-shared-libs-for-lua.patch b/package/lua/5.3.6/0002-shared-libs-for-lua.patch
deleted file mode 100644
index 082100747..000000000
--- a/package/lua/5.3.6/0002-shared-libs-for-lua.patch
+++ /dev/null
@@ -1,79 +0,0 @@
-Add the compilation of a shared library.
-Compile the lua binary with the shared library.
-And install the shared library.
-The variable BUILDMODE allows to switch between static and dynamic mode.
-
-Upstream: N/A specific for Buildroot build
-Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
-
-Index: b/Makefile
-===================================================================
---- a/Makefile
-+++ b/Makefile
-@@ -42,6 +42,7 @@
- TO_BIN= lua luac
- TO_INC= lua.h luaconf.h lualib.h lauxlib.h lua.hpp
- TO_LIB= liblua.a
-+TO_SOLIB = liblua.so.$(R)
- TO_MAN= lua.1 luac.1
- 
- # Lua version and release.
-@@ -60,6 +61,8 @@
- install: dummy
- 	cd src && $(MKDIR) $(INSTALL_BIN) $(INSTALL_INC) $(INSTALL_LIB) $(INSTALL_MAN) $(INSTALL_LMOD) $(INSTALL_CMOD)
- 	cd src && $(INSTALL_EXEC) $(TO_BIN) $(INSTALL_BIN)
-+	test -f src/$(TO_SOLIB) && cd src && $(INSTALL_EXEC) $(TO_SOLIB) $(INSTALL_LIB) || :
-+	test -f src/$(TO_SOLIB) && ln -sf $(TO_SOLIB) $(INSTALL_LIB)/liblua.so || :
- 	cd src && $(INSTALL_DATA) $(TO_INC) $(INSTALL_INC)
- 	cd src && $(INSTALL_DATA) $(TO_LIB) $(INSTALL_LIB)
- 	cd doc && $(INSTALL_DATA) $(TO_MAN) $(INSTALL_MAN)
-Index: b/src/Makefile
-===================================================================
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -29,6 +29,7 @@
- PLATS= aix bsd c89 freebsd generic linux macosx mingw posix solaris
- 
- LUA_A=	liblua.a
-+LUA_SO=	liblua.so
- CORE_O=	lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o \
- 	lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o \
- 	ltm.o lundump.o lvm.o lzio.o
-@@ -43,8 +44,13 @@
- LUAC_O=	luac.o
- 
- ALL_O= $(BASE_O) $(LUA_O) $(LUAC_O)
-+ifneq (dynamic,$(BUILDMODE))
- ALL_T= $(LUA_A) $(LUA_T) $(LUAC_T)
-+else
-+ALL_T= $(LUA_A) $(LUA_SO) $(LUA_T) $(LUAC_T)
-+endif
- ALL_A= $(LUA_A)
-+ALL_SO= $(LUA_SO)
- 
- # Targets start here.
- default: $(PLAT)
-@@ -55,12 +61,23 @@
- 
- a:	$(ALL_A)
- 
-+so:	$(ALL_SO)
-+
- $(LUA_A): $(BASE_O)
- 	$(AR) $@ $(BASE_O)
- 	$(RANLIB) $@
- 
-+$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
-+	ln -fs $@.$(PKG_VERSION) $@
-+
-+ifneq (dynamic,$(BUILDMODE))
- $(LUA_T): $(LUA_O) $(LUA_A)
- 	$(CC) -o $@ $(LDFLAGS) $(LUA_O) $(LUA_A) $(LIBS)
-+else
-+$(LUA_T): $(LUA_O) $(LUA_SO)
-+	$(CC) -o $@ -L. $(LDFLAGS) $(LUA_O) -llua $(LIBS)
-+endif
- 
- $(LUAC_T): $(LUAC_O) $(LUA_A)
- 	$(CC) -o $@ $(LDFLAGS) $(LUAC_O) $(LUA_A) $(LIBS)
diff --git a/package/lua/5.3.6/0003-linenoise.patch b/package/lua/5.3.6/0003-linenoise.patch
deleted file mode 100644
index 495177c32..000000000
--- a/package/lua/5.3.6/0003-linenoise.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Add support of linenoise (replace readline)
-
-Upstream: http://lua-users.org/lists/lua-l/2010-03/msg00879.html
-Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
-
-Index: b/src/lua.c
-===================================================================
---- a/src/lua.c
-+++ b/src/lua.c
-@@ -85,6 +85,13 @@
- #define lua_saveline(L,line)	((void)L, add_history(line))
- #define lua_freeline(L,b)	((void)L, free(b))
- 
-+#elif defined(LUA_USE_LINENOISE)
-+
-+#include <linenoise.h>
-+#define lua_readline(L,b,p)	((void)L, ((b)=linenoise(p)) != NULL)
-+#define lua_saveline(L,line)	((void)L, linenoiseHistoryAdd(line))
-+#define lua_freeline(L,b)	((void)L, free(b))
-+
- #else				/* }{ */
- 
- #define lua_readline(L,b,p) \
diff --git a/package/lua/5.3.6/lua.hash b/package/lua/5.3.6/lua.hash
deleted file mode 100644
index 74849b310..000000000
--- a/package/lua/5.3.6/lua.hash
+++ /dev/null
@@ -1,6 +0,0 @@
-# Hashes from: http://www.lua.org/ftp/
-md5  83f23dbd5230140a3770d5f54076948d  lua-5.3.6.tar.gz
-sha1  f27d20d6c81292149bc4308525a9d6733c224fa5  lua-5.3.6.tar.gz
-
-# Locally computed
-sha256  2ddff2161e0c4487d744943565538743c0721485873092f6809d072a983b06ef  doc/readme.html
diff --git a/package/lua/Config.in b/package/lua/Config.in
index 7417670d4..512109044 100644
--- a/package/lua/Config.in
+++ b/package/lua/Config.in
@@ -14,7 +14,8 @@ config BR2_PACKAGE_PROVIDES_LUAINTERPRETER
 
 choice
 	prompt "Lua Version"
-	default BR2_PACKAGE_LUA_5_3 if BR2_PACKAGE_LUA_5_2 # legacy
+	default BR2_PACKAGE_LUA_5_4 if BR2_PACKAGE_LUA_5_2 # legacy
+	default BR2_PACKAGE_LUA_5_4 if BR2_PACKAGE_LUA_5_3 # legacy
 	default BR2_PACKAGE_LUA_5_4
 	help
 	  Select the version of Lua API/ABI you wish to use.
@@ -25,17 +26,13 @@ config BR2_PACKAGE_LUA_5_1
 	select BR2_PACKAGE_LUA_CVT_N2S
 	select BR2_PACKAGE_LUA_CVT_S2N
 
-config BR2_PACKAGE_LUA_5_3
-	bool "Lua 5.3.x"
-	select BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_3
-
 config BR2_PACKAGE_LUA_5_4
 	bool "Lua 5.4.x"
 	select BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
 
 endchoice
 
-if BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4
+if BR2_PACKAGE_LUA_5_4
 config BR2_PACKAGE_LUA_32BITS
 	bool "Use 32 bit numbers"
 	default y if !BR2_ARCH_IS_64
diff --git a/package/lua/lua.mk b/package/lua/lua.mk
index 6dbdc9500..488c70268 100644
--- a/package/lua/lua.mk
+++ b/package/lua/lua.mk
@@ -6,15 +6,13 @@
 
 ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_VERSION = 5.4.9
-else ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-LUA_VERSION = 5.3.6
 else
 LUA_VERSION = 5.1.5
 endif
 LUA_SITE = https://www.lua.org/ftp
 LUA_INSTALL_STAGING = YES
 LUA_LICENSE = MIT
-ifeq ($(BR2_PACKAGE_LUA_5_3)$(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_LICENSE_FILES = doc/readme.html
 else
 LUA_LICENSE_FILES = COPYRIGHT
@@ -33,8 +31,6 @@ LUA_CFLAGS = -Wall -fPIC -DLUA_USE_POSIX
 
 ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUA_CFLAGS += -DLUA_COMPAT_5_3
-else ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-LUA_CFLAGS += -DLUA_COMPAT_5_2
 endif
 
 ifeq ($(BR2_PACKAGE_LUA_CVT_N2S),)
@@ -79,9 +75,6 @@ endef
 HOST_LUA_POST_PATCH_HOOKS += HOST_LUA_LUACONF
 
 HOST_LUA_CFLAGS = -Wall -fPIC -DLUA_USE_DLOPEN -DLUA_USE_POSIX
-ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-HOST_LUA_CFLAGS += -DLUA_COMPAT_5_2
-endif
 HOST_LUA_MYLIBS = -ldl
 
 define LUA_BUILD_CMDS
diff --git a/package/luainterpreter/Config.in b/package/luainterpreter/Config.in
index 873fb345b..87fc9cf5a 100644
--- a/package/luainterpreter/Config.in
+++ b/package/luainterpreter/Config.in
@@ -8,15 +8,11 @@ config BR2_PACKAGE_PROVIDES_LUAINTERPRETER
 config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION
 	string
 	default "5.1" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
-	default "5.3" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_3
 	default "5.4" if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
 
 config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
 	bool
 
-config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_3
-	bool
-
 config BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_4
 	bool
 
diff --git a/package/pkg-luarocks.mk b/package/pkg-luarocks.mk
index fd7985587..47100084b 100644
--- a/package/pkg-luarocks.mk
+++ b/package/pkg-luarocks.mk
@@ -20,10 +20,7 @@
 LUAROCKS_RUN_CMD = $(HOST_DIR)/bin/luarocks
 LUAROCKS_CFLAGS = $(TARGET_CFLAGS) -fPIC
 HOST_LUAROCKS_CFLAGS = $(HOST_CFLAGS) -fPIC
-ifeq ($(BR2_PACKAGE_LUA_5_3),y)
-LUAROCKS_CFLAGS += -DLUA_COMPAT_5_2
-HOST_LUAROCKS_CFLAGS += -DLUA_COMPAT_5_2
-else ifeq ($(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 LUAROCKS_CFLAGS += -DLUA_COMPAT_5_3
 HOST_LUAROCKS_CFLAGS += -DLUA_COMPAT_5_3
 endif
diff --git a/package/wireplumber/Config.in b/package/wireplumber/Config.in
index 5f07a7c66..833bd9ccd 100644
--- a/package/wireplumber/Config.in
+++ b/package/wireplumber/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_WIREPLUMBER
 	bool "wireplumber"
 	depends on BR2_PACKAGE_PIPEWIRE
-	depends on BR2_PACKAGE_LUA_5_3 || BR2_PACKAGE_LUA_5_4
+	depends on BR2_PACKAGE_LUA_5_4
 	depends on BR2_USE_WCHAR # libglib2
 	depends on BR2_TOOLCHAIN_HAS_THREADS # libglib2
 	depends on !BR2_TOOLCHAIN_USES_UCLIBC # gettid
@@ -16,9 +16,9 @@ config BR2_PACKAGE_WIREPLUMBER
 
 	  https://pipewire.pages.freedesktop.org/wireplumber/
 
-comment "wireplumber needs a glibc or musl toolchain w/ wchar, threads and Lua >= 5.3"
+comment "wireplumber needs a glibc or musl toolchain w/ wchar, threads and Lua >= 5.4"
 	depends on BR2_PACKAGE_PIPEWIRE
 	depends on BR2_USE_MMU
 	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS || \
 		BR2_TOOLCHAIN_USES_UCLIBC || \
-		(!BR2_PACKAGE_LUA_5_3 && !BR2_PACKAGE_LUA_5_4)
+		!BR2_PACKAGE_LUA_5_4
diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
index afbd8d5bb..fb99d0cad 100644
--- a/package/wireshark/wireshark.mk
+++ b/package/wireshark/wireshark.mk
@@ -103,7 +103,7 @@ else
 WIRESHARK_CONF_OPTS += -DENABLE_LIBSSH=OFF
 endif
 
-ifeq ($(BR2_PACKAGE_LUA_5_3)$(BR2_PACKAGE_LUA_5_4),y)
+ifeq ($(BR2_PACKAGE_LUA_5_4),y)
 WIRESHARK_CONF_OPTS += -DENABLE_LUA=ON
 WIRESHARK_DEPENDENCIES += lua
 else
diff --git a/support/testing/tests/package/test_lua_sdl2.py b/support/testing/tests/package/test_lua_sdl2.py
index b9aad15f4..bcb1115c2 100644
--- a/support/testing/tests/package/test_lua_sdl2.py
+++ b/support/testing/tests/package/test_lua_sdl2.py
@@ -5,7 +5,7 @@ class TestLuaLuaSDL2(TestLuaBase):
     config = TestLuaBase.config + \
         """
         BR2_PACKAGE_LUA=y
-        BR2_PACKAGE_LUA_5_3=y
+        BR2_PACKAGE_LUA_5_1=y
         BR2_PACKAGE_LUA_SDL2=y
         BR2_PACKAGE_SDL2_IMAGE=y
         BR2_PACKAGE_SDL2_MIXER=y
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
