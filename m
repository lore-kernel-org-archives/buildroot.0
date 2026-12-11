Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39158606A32E
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FrundYZm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aR6QywyR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F036F60AEC;
	Fri, 11 Dec 2026 12:38:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TUtMwIiOmVV6; Fri, 11 Dec 2026 12:38:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD1FE60AA2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992694;
	b=sgQT7lgQeltoUljVd2HC44o/dvRWEveNwomnFoGUNriCLz0TRCMJFNnXR8Hd+TIjdVPT
	 n91pFgjC9XpnhVr5gFsqU3abDZV/quX2cSJJnqO/cV+8SAxF68BkjgIqJpBXW6XznuxdI
	 Mnic1MJlTflfXEWsmLeM1YQ+xg8kI+//+n61KBgZ73qqJHKWMpBiL+u0EiyCt6exHAzC2
	 Xeg+Wg3RKx8y/NYUB33VSxEgeuScxrxyFfaKaa8k/KK2GxBpENuScN2pwMDJgIE6C9Dqu
	 NjfugQU84ou9EI3rd3A5+SxhXGkyKRLdr54s3k3WjjW+SwLq7A2bn/t0XhYvgi+p1Ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992694;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5kvpMHcn2Dw8RmICfpMH3GFupUaoYV3BUexV5JxWOuA=;
	b=cgryyTNZolUC9EziqWhfF9LxXq3SPgLWGwXEyt+2WIkonA12oPz1mbGSyeFUQfFpk8uW
	 LrqL8TqrNOxkiq4uhTmi69Hul24FmLbPIeShxdTNXaIEJivKkZQTvjXWjHx9EdoQG2uhC
	 jYCwBHwOKO67XHo5shbqcIZz1OmvvOc5MwesSldH6rW6KfiOR6Kqnxn+X4JDpCT7xv+oq
	 jCIJb2DYn9gtBqWRBcQiUVMICWkgsjFBYVEyxs9kwGHyfDoCmF8M4wO7k70K68L1ZZ8Sa
	 UtOKlFAUyA01ynr2nfP/SioBAPAu9GEcz4BHAR83KX6fqPh1wjju/+5qbh8TSAUjxTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992694;
	bh=5kvpMHcn2Dw8RmICfpMH3GFupUaoYV3BUexV5JxWOuA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FrundYZmuKU0EorIr7YXCpZU8EFzcgCeu9lfR22xKwWBHUGv3Y1IdEiFMmhCTToz4
	 znBdPdzVCrxqx3Z/jVRvXz97ercj80v9GBaqN5dyBbImlLqPzToU/WLrpGIGN9yJGZ
	 YGBg6H39UKaE3zhN+FWPPo/HJDqLvYeMmFh8BSP8H8INI6YmeyZQOucTXWhbbNl94d
	 ucThyvQosTHpn4bxcmGfrOQP+ci4IDBQIWBy7+TUs64rWAPK8HrkqUDXXLXfLEFcH5
	 m5PVQ8FcymJX4enYBTdgUAJB+uhfMN+NnX6m596C3nIAV+tzOHorvXaxgzirnZJQVT
	 QNDRyVoVde/nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD1FE60AA2;
	Fri, 11 Dec 2026 12:38:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C8C5111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12EFE80F5F
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Ig7aWukBdpx for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF1C180C75
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aR6QywyR
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CF1C180C75
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc2ca6bc6eso3157195e9.0
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992685; x=1797597485; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l2sKgNfXk4zPJK7xaNPFdZvei9x+CVcxMHfRYDoGuuU=;
 b=aR6QywyReyR1qBjmVpsFk0hdDTF+EZvci8QNCeeilEkCwlOT5g+IUqXW04xyGdzBl/
 0ckkbvw1HwlsV8AzTui+uPNJz6hitUCvH51+ueButTzX4qP6wYTfy2C3wpkdztWH8PRx
 8mnmwAp6+9k4b2ks4/P4U7pCGlii9JNSbi69tQ63fnvt/536KKOq7RuXXIyjgTHkkjgl
 +uA95xfWlDg4x9vxMmCAVI+iEc+tYGBgvTs1m+9YobaErFGiovdGbsjcxS1QHdGKInSj
 WTR6TaKi37rPBlmxuYdxdkiR2AjG35IusF2cm2oEy1Ovl2o7tnlDGOb6O060Xso03/0N
 vuoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992685; x=1797597485;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l2sKgNfXk4zPJK7xaNPFdZvei9x+CVcxMHfRYDoGuuU=;
 b=r2t3k43j4VS5lTVLujbDgvA4rCddQ64ohQfTeHFiP+DXQbB6QoH65rfwEL60ctOrR9
 98aBegVAg5NRO8DM/7vFB2l85Jy6ryBV1XaxDbE8sptBocSNptCO1kinY4Keyk9ttY3d
 UIlXf++vuFWhoiNS/JjS+wkuT1FARpc9eEBCQS8mSIRqsmZaXhNb4h31T08Zzrj307I2
 S9kuf5f6MUK958WjKzpr2pXy1qWcFwStyKqJBW5c2egpsdTqrZCDqAmY31TSt55AXhAu
 DCkX+HLBwOBGpDbhzxyoBJhBMtkwENgA2bcMXkUOF9D8yzQkCagjQ9RkRgCPfNXXm/2k
 tDdg==
X-Gm-Message-State: APuU4Z9BK5Q/YO5BwWcKpRHGMcejHxYUhhC5qHgF9kh3XyYNjD6UHaaV
 ACFxU+B4s2Dkq/1aK/6w/Vh6wGFJ7ZGreqSopNvSctiEtAdrgV4S9ureGlbs4w==
X-Gm-Gg: AZFdTZexHk/AfkjUi70k3x5zYDlanK4zmLyx4Zpj8aZ3zPDnjw7zNplTo7DDy2YwtHf
 RwXDm3iBhIGJ8Er1mDv6y/FIf3kVk0Ex7c0woO8O2u5nLU1E7CDUOwHHpsTsugQlBppiCP/v32+
 trjRG6hioPcKjzI3dXsRoS2RHFadrxwbXG0uzLl4zjPFLRr6AstefMVluPRu581YNK64QRp3jLM
 SwQOdUVbSZL29hahXXM0wFzYrGj+GyPITFammB1O0+07l4DVjCOeaCErBGJAQ0C7McwiOgL26nd
 iRwGm2KeVQ5YQY/+wBw4jFQG6X25p4ppQuBHf3mC0J5slm8ZsJit1KvYp280fhRonP3d0q1z3fP
 U9OJc6ucdEGfkNYmz3lyVmFv3q2B+ZFgifNX3ZaNuVcD22xoQMgzt6cQeDErL3ONIbzA+M8VL6m
 6inrtDwTEd5nMlcpxgQr42j8homJGxXnaxliwBc6g4469rueRJy97snwHDDl1N6tXt3lomgJoZ6
 cwYoCbeTCxWd0fMc4QBVAmYfg0BVNITTdcOXIV9bqvB87HsVXnM0h61eiYmCdRqblj4Zd1E9oHT
 9PdVGyK3IICziu5mpPThY3ywmAz1EQ0opqLWF6CuglGp+WrjNJL6J0C6mM6i8qg+2uTnKgfHKZ0
 SXAhvIwKR
X-Received: by 2002:a05:600c:c44c:10b0:4bc:1ab0:3d4f with SMTP id
 5b1f17b1804b1-4bc2c0632d3mr20299205e9.11.1796992684951; 
 Fri, 11 Dec 2026 04:38:04 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:04 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:57 +0100
Message-ID: <20261211123759.15815-5-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211123759.15815-1-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 4/6] package/civetweb: bump to version
 3309a6cac05335aa4371a0c3750b42fbe05d3cb4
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

this version includes the support for Lua 5.5

remove upstream patches

update homepage

diff LICENSE.md: update copyright years

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 ...kefile.in-lua-fix-build-with-Lua-5.1.patch | 44 ---------------
 ...w-in-directory-URI-slash-redirection.patch | 56 -------------------
 package/civetweb/Config.in                    |  2 +-
 package/civetweb/civetweb.hash                |  4 +-
 package/civetweb/civetweb.mk                  |  5 +-
 5 files changed, 5 insertions(+), 106 deletions(-)
 delete mode 100644 package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch
 delete mode 100644 package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch

diff --git a/package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch b/package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch
deleted file mode 100644
index ac9655caf..000000000
--- a/package/civetweb/0001-resources-Makefile.in-lua-fix-build-with-Lua-5.1.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 3afcd237e509a6700c449056dcc5b9092af31e6a Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Mon, 6 Nov 2023 21:38:02 +0100
-Subject: [PATCH] resources/Makefile.in-lua: fix build with Lua 5.1
-
-Fix the following build failure with Lua 5.1 raised since version 1.16
-and
-https://github.com/civetweb/civetweb/commit/82ba5a04c9a1ca980d8dfe00c18e086017e8ab25:
-
-/home/buildroot/autobuild/instance-1/output-1/host/opt/ext-toolchain/bin/../lib/gcc/sh4-buildroot-linux-gnu/13.2.0/../../../../sh4-buildroot-linux-gnu/bin/ld: out/src/third_party/lua_struct.o: in function `luaopen_struct':
-lua_struct.c:(.text+0xce4): undefined reference to `luaL_newlib'
-
-Fixes:
- - http://autobuild.buildroot.org/results/7459b504e52f473c5830c0f3c7bffd037f6e1770
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Upstream: https://github.com/civetweb/civetweb/pull/1211
----
- resources/Makefile.in-lua | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/resources/Makefile.in-lua b/resources/Makefile.in-lua
-index d3038f66..45f80181 100644
---- a/resources/Makefile.in-lua
-+++ b/resources/Makefile.in-lua
-@@ -150,6 +150,7 @@ CFLAGS += -DUSE_LUA_FILE_SYSTEM
- #SOURCE_DIRS = $(LFS_DIR)
- 
- 
-+ifneq ($(WITH_LUA_VERSION), 501)
- LXX_DIR = src/third_party
- LXX_SOURCE_FILES = lua_struct.c
- LXX_SOURCES = $(addprefix $(LXX_DIR)/, $(LXX_SOURCE_FILES))
-@@ -159,6 +160,7 @@ OBJECTS += $(LXX_OBJECTS)
- CFLAGS += $(LXX_CFLAGS)
- CFLAGS += -DUSE_LUA_STRUCT
- #SOURCE_DIRS = $(LXX_DIR)
-+endif
- 
- 
- ifneq ($(WITH_LUA_VERSION), 501)
--- 
-2.42.0
-
diff --git a/package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch b/package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch
deleted file mode 100644
index 399fafb4b..000000000
--- a/package/civetweb/0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 76e222bcb77ba8452e5da4e82ae6cecd499c25e0 Mon Sep 17 00:00:00 2001
-From: krispybyte <krispybyte@proton.me>
-Date: Sat, 21 Jun 2025 23:33:50 +0300
-Subject: [PATCH] Fix heap overflow in directory URI slash redirection
-
-CVE: CVE-2025-55763
-Upstream: https://github.com/civetweb/civetweb/commit/76e222bcb77ba8452e5da4e82ae6cecd499c25e0
-[thomas: fix offset]
-Signed-off-by: Thomas Perale <thomas.perale@mind.be>
----
- src/civetweb.c | 23 ++++++++++++++++++-----
- 1 file changed, 18 insertions(+), 5 deletions(-)
-
-diff --git a/src/civetweb.c b/src/civetweb.c
-index bbc9aa8be..e969c939f 100644
---- a/src/civetweb.c
-+++ b/src/civetweb.c
-@@ -15242,7 +15242,6 @@ handle_request(struct mg_connection *conn)
- 	/* 12. Directory uris should end with a slash */
- 	if (file.stat.is_directory && ((uri_len = (int)strlen(ri->local_uri)) > 0)
- 	    && (ri->local_uri[uri_len - 1] != '/')) {
--
- 		/* Path + server root */
- 		size_t buflen = UTF8_PATH_MAX * 2 + 2;
- 		char *new_path;
-@@ -15254,12 +15254,26 @@ handle_request(struct mg_connection *conn)
- 			mg_send_http_error(conn, 500, "out or memory");
- 		} else {
- 			mg_get_request_link(conn, new_path, buflen - 1);
--			strcat(new_path, "/");
-+
-+			size_t len = strlen(new_path);
-+			if (len + 1 < buflen) {
-+				new_path[len] = '/';
-+				new_path[len + 1] = '\0';
-+				len += 1;
-+			}
-+
- 			if (ri->query_string) {
--				/* Append ? and query string */
--				strcat(new_path, "?");
--				strcat(new_path, ri->query_string);
-+				if (len + 1 < buflen) {
-+					new_path[len] = '?';
-+					new_path[len + 1] = '\0';
-+					len += 1;
-+				}
-+
-+				/* Append with size of space left for query string + null terminator */
-+				size_t max_append = buflen - len - 1;
-+				strncat(new_path, ri->query_string, max_append);
- 			}
-+
- 			mg_send_http_redirect(conn, new_path, 301);
- 			mg_free(new_path);
- 		}
diff --git a/package/civetweb/Config.in b/package/civetweb/Config.in
index 6bca5ed8f..afa6a1efb 100644
--- a/package/civetweb/Config.in
+++ b/package/civetweb/Config.in
@@ -6,7 +6,7 @@ config BR2_PACKAGE_CIVETWEB
 	help
 	  Full featured embedded web server with Lua support.
 
-	  https://sourceforge.net/projects/civetweb
+	  https://github.com/civetweb/civetweb
 
 if BR2_PACKAGE_CIVETWEB
 
diff --git a/package/civetweb/civetweb.hash b/package/civetweb/civetweb.hash
index 0daa6efee..116066ad2 100644
--- a/package/civetweb/civetweb.hash
+++ b/package/civetweb/civetweb.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  f0e471c1bf4e7804a6cfb41ea9d13e7d623b2bcc7bc1e2a4dd54951a24d60285  civetweb-1.16.tar.gz
-sha256  bc24af9ffb777f4842f8556ac752efd5ea212c55d2eccfae58cc2c2a24ea1f03  LICENSE.md
+sha256  b99ad9a02783ae92f6cd17a335fbd07547ac80d195876d348fe1c14d4e12533e  civetweb-3309a6cac05335aa4371a0c3750b42fbe05d3cb4.tar.gz
+sha256  bf567777c38932fe77d76ffe23529e2f415ae7a5cdf8ed6200a2a0236acc8440  LICENSE.md
diff --git a/package/civetweb/civetweb.mk b/package/civetweb/civetweb.mk
index af221e913..8bfb95ebf 100644
--- a/package/civetweb/civetweb.mk
+++ b/package/civetweb/civetweb.mk
@@ -4,13 +4,12 @@
 #
 ################################################################################
 
-CIVETWEB_VERSION = 1.16
-CIVETWEB_SITE = $(call github,civetweb,civetweb,v$(CIVETWEB_VERSION))
+CIVETWEB_VERSION = 3309a6cac05335aa4371a0c3750b42fbe05d3cb4
+CIVETWEB_SITE = $(call github,civetweb,civetweb,$(CIVETWEB_VERSION))
 CIVETWEB_LICENSE = MIT
 CIVETWEB_LICENSE_FILES = LICENSE.md
 CIVETWEB_CPE_ID_VALID = YES
 
-# 0002-Fix-heap-overflow-in-directory-URI-slash-redirection.patch
 CIVETWEB_IGNORE_CVES += CVE-2025-55763
 
 CIVETWEB_CONF_OPTS = TARGET_OS=LINUX WITH_IPV6=1 \
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
