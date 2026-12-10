Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CAE606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RS93GYPd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i36VbSI1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F28981F82;
	Thu, 10 Dec 2026 09:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKTHSgUbl4e8; Thu, 10 Dec 2026 09:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0575C81F80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895304;
	b=G6ujO/Lz17Igja7pokdF650gqmNgC6+BM64FqDtfufuesp5nnU9BPs1IsCc2ejyeWoTi
	 6wwxYxnFcsowBMHvxUgcoetm77D1C2EMyjLLlmjXyGiJpTH/hwGnkmYUOaVGCeeSphweU
	 W/WSFzAPBno2AwEkkytZ0Ny/SjvC6gRh0yKOOCI+Tqmpm5a1Rm+m4FAIsk99SJMdCg3O8
	 snt4duTz8gwXEM/p3v4Z1G4Gth9G2GpuQ5ENMei3mNmaJftwKWjQx93542CGgntiZQq8Z
	 nveJMTfVOUWgqrJoYkbH0+tscIwl9ma27GANDF5ESHRir/mcxvEZhpCQXqfkQZwD7qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895304;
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
	b=tebGgHHWMjHE7RgAWVZC1v20LHYmLQjXLgUoieV/Tk4K3VcS5aWDln5FBmRqhRRYrp/i
	 3LViX66kRQUynd4Vgg6bw9wMyDVrKEU0zRRD4IjDxAsOqWoR/hHsSKrazTW1AXD0R4bVF
	 RWHxIWhmCRAVBNzJ9iVjTBkl6r7bAs5YqEr9WzKNBsoj4VbWeckq37ZJi/ogSTvuXfRfe
	 nQWL6zmMSQsnWrVdZOpsLA09VHSqqRKvkqSyjN8ywPO8o7FjueX3tkxJhShbVQgeP+7R8
	 A0KJgvURKR7v4RpcDhMfEmbjsVQUdB8drUG+xL+5YY4FP9MvVcorTAZLBdOm4Sgn9bg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i36VbSI1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895304;
	bh=5kvpMHcn2Dw8RmICfpMH3GFupUaoYV3BUexV5JxWOuA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RS93GYPdbAqmLSvOJ1pjnVL7wGPZMkTKFv19hyDcP7+EdSRlwa7OHkHZ3lKkDcmUh
	 GBDHH7ima01UNMF20+if7RkIOG9eOJgcFfHYqxuQT63NefLiPDFgm9jo2NM3roinoi
	 l/jidZXHGMoYJT766/PR5CI1qPZwwmKHJqetN3cxKUaLL7MncAytwlMM4WpiAicYzo
	 TJkfC1AKhGFCPKmsyDyVDHTv/MUcDQblakKKzkJV66lvD6RZNklBdhlMWO61zwoKaO
	 l7arm8ZIBx6hQFK8wtOoH++95kHcoz2gqjXUyZR47D54u3LrNulKO4QKHLpLB6pl5e
	 DZkX2OFOKx8ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0575C81F80;
	Thu, 10 Dec 2026 09:35:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 28F81762
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0FB4081F5C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eVCsW01kEczE for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB13D81F5B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=i36VbSI1
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB13D81F5B
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so12530465e9.3
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895294; x=1797500094; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l2sKgNfXk4zPJK7xaNPFdZvei9x+CVcxMHfRYDoGuuU=;
 b=i36VbSI15bw5Li9fkT/67vUKVJ6ggDUaWyQ9KTZRFtYlP9UKY3JbY3QcPBMv0kWo+1
 jR9rNt2G7slfaK85MH4OBGkGnHbiURCjMrw6UHoyZPeY2Q0Ve9ZxHewJ/5S/MwH5vitq
 Nmz55ToQOHHAkjIzpJN2MSAxJaslgAwgO53aT52tl1xFWwmUATfRQf+f6MZhP9IoL64Q
 txXBosjSky0x26JJY0fdTqniCX8AW8FeSk+f5hXGeblAUD6kBMZateQNPjec1pB1ACNS
 5sQV5nyu0uT3/DpRlPjxtuGcLE90gVFGk4XN6oWtMwSvHirM75CCx3AwvlVzCF3/Vpi6
 bidQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895294; x=1797500094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l2sKgNfXk4zPJK7xaNPFdZvei9x+CVcxMHfRYDoGuuU=;
 b=ZSFNr3FfDjgj3sp02iLUGbcqqGQQpRGJHW9Pj3bqEZsa0YkM++K7UojvHsYO3Eam9K
 CkaERKZxWkUK10fQJ3DI19M36G351hT1B3+30B3R9LmL+yzq6x7f3h1POybgEmf8Thqu
 3LXpnJzphntcN+MIOecARjfC3Qwz8k3t7Yef8zxJt77PT3KgPGJXOvCB67C4k+2H1gal
 B0E10R+CkCvMxa1Kzj5LWATNwOUVdh8nNxYJpAwmcj/pq/74AgRzBEjnfwjgzr1qUZ4s
 BnM1rmLtzwlz7xLdzInLAROLrWAZLCs2XEKS3xEQHvzuS+WCBmUJITRoWcoL/LjH86dF
 o2dA==
X-Gm-Message-State: APuU4Z+aiZThGeZYtn1t7lw2IbxlS2pTlEHA6AYA6kbMugV1vH5t/LPq
 bBt4c3kx3Qb9htPyhb1JM1Q8jdZO88DNRwQptn4FofeAAFQQV/4NLH7Yo/u9Ew==
X-Gm-Gg: AZFdTZeXLMyuBy9NPIM0aPP0hgD1jpsI8L2azu3ZSEds3+Xdiyw761dtXRJrTCPG0+E
 +deMbG4W+ixOYVIWn89V0QXv2NRqcSLP2oAyT0ZgYwX/dCI4c0XW+soo6RciaZCwbcKr8bpiAT+
 eLdroNChNvD3ZXrgjLGnX/mnrLMO1Bg834VYAtZ/E2+PBGIcVBECAjCiAof9j47ubPieGjQhh8z
 vLGrHIb9oTLgPmCy5GmlSPpBvF0tvnj+h74Qr7JPrU0HKLDe6I2vmml8lhk2nRHuUXHXt5lq2dy
 wofA/Apt8NooJvobdEck4AZ4tldhFUQKBlpVqFVkGHusxDcwAkppvrDSP2/oRWJVL+UpM+Q1B9R
 g0IsLU3ePqF2Be5tog19SL/Q6LrW+VrVn7+P6Pv4dO+QwLca4gYDAzc0WBk+B6VAAy+lyFuINgD
 CB8R42cnaBsfeEX9nXRCP/YEcQ6tyqbYzleoiG/gnsZnsp6epCJvi/xmJGxfjt9yPDgLEkqD2Pq
 usdF8jnDzW/qeLyECAYPh22g+Fn+V93S6kN3smAVRxS61TvCoZk+KcwEM3tV8yhh/ruAxdrrttI
 KkBX1GA32nCX2A7PJhRtMm8HkauzNhByYZF+ZtaOss6vyib2UOZJu5vv0LVXrS08mgAYDOay/RO
 6Xbicp1lS
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bc0ed294d9mr102770155e9.22.1796895294342; 
 Thu, 10 Dec 2026 01:34:54 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:54 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:39 +0100
Message-ID: <20261210093442.2993-5-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/6] package/civetweb: bump to version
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
