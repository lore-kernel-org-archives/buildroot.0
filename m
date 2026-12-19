Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951FB606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rQtt83B/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Krif/ZLF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 720236069F;
	Sat, 19 Dec 2026 15:33:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kEWY35tbI81I; Sat, 19 Dec 2026 15:33:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4FCE860714
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694396;
	b=i8uFvTyO1KU3mWcsv5gegt0trcjB80mFZ4Y64VQ2X9s8vtXf2EoavJ2uZpxJ+isESrGv
	 5PJvTTMqM92w9bP0lQ3MDgdXyuV+6i8+ZPfuHbKAhvLa/XrdHUOPH4cVdAoB1x3ZVrOsp
	 cjDbGHg2udGsWBQ/CTudO4Bi5GzArV1U3Wv0TRHciB1QsenSEzRri6PAqcU3lRDoCUkol
	 cMfnuovhgCw3aN/RVQdtlsXAaiwpcI8eaB5sRRU+VjNsafRT3M9rxWrmevUVexWVSwY5h
	 1SMXsBYOZZgX46iqW+84tefHr9+dsha1R/cjf3xCbQd+tTZwyaNFciY/Z12zAQNvWow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AZ5N5yfWcblqslIlf+J42PeypOtInCBsCORVbbqb7lI=;
	b=BwAK7xMjELGNbSaBgAMsluqdqMKl7zgE3bRN06sSLACjplA5Qj2S4j399Q1Ip42bwSQd
	 pubM9iGss1dZAHSDEQBwS6k0Vj462qU7Z5DCVC4V+Ea/Qdd5YCBdnjgT1wqVv3H1kk5fM
	 tFW/s4bi57JgpjGIxH86C6GHEdp753etvIkc10hx5KmUFscdLdl061UYv3C2j7/fE/YW4
	 MqUiCKNjNNyn4q5a5U//uuOzGQPOBJvrnbvsOee65z7i8KC+6IGnE8JlJ050ltOnTQGZG
	 UdZO5aFTmfw3sPF9amWNLxkLJp2rjeC77ch3L7bA8hUNj57FR/sqMdtkR0MtYSxfnIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694396;
	bh=AZ5N5yfWcblqslIlf+J42PeypOtInCBsCORVbbqb7lI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rQtt83B/RPQGsRmWlgDUxX1ViTy7peODkg6JxhcJjJkUI6ps/h2Xcbhw2eD4PuBBh
	 AhVR75XH155xx1s9ejeuBF9C0XCOegfosQs2hP4AFqiJuLNsa9y0lN1QT5KXhnCfCD
	 XmEtmigDBgEKUl3Yp0WnEZVYyFWgyODNOBJ1kqV5LYxCKk1ZR+y6jCzT33NSO7QAdm
	 cgKlbCxP+6QNRWgg7CT7MK8AsHaERMPRiRdsD1Q6gYjtCS0rGAWCNlVcCygoGfFxpO
	 J4p01rmqmNrdhDt5Lj1u2+yVT5baQMEIWkolB1G/0ksroYq3b5RwBt89Txag7XK8zU
	 IPNCada1HNT4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FCE860714;
	Sat, 19 Dec 2026 15:33:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 938111A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A29440D0E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fK9igwGP6wci for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56DD740D04
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Krif/ZLF
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 56DD740D04
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQbxOEgG; Sat, 19 Dec 2026 16:32:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694377; bh=1he5wtM6eg96c+QE4P3/iSNr2r+DYsZkTMuAWi6pB5Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=Krif/ZLFNbclHBx6XG0iB1KkLrFNLcza6NgJNRaVvAFqarKeXZH552BTrhxSvXGaL
 tO/Wun5Rp5MHYUqsWRA4E/J76o/FnsP4zDyLvkrYz0jWNXQ1M62N1I7ExFICRJzWRl
 dT11himl9bUI/OVaNFHJ5nmdYX7bPt+nGD04BzicfXOZgJqt+Uq07saq3FmgipiI+/
 /G5UPVUOQpfCiyulN5unJAOnbejyyWqttMmPTW4lKwWxysDBa0ymOTa0/WQCxuzxma
 zY2JnhFxIUZJGz58xy0fpSvD4PjpSP6bMueRh5Psr0I0sR9kRVjRQETKVP+vzq9KtD
 ZvB5avZO4Bcgw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Sat, 19 Dec 2026 16:32:39 +0100
Message-ID: <b7816d7cd645d85c59cea13f6a2e53c45b40bcab.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHrE8ATjkgBd7VsLLw93HYiH9USam8bOPPbYnILjO34wAhe97dT6GGeft6aUF30rAu6o34LAeoQhSe/V77jTbj2W8vqJlPNo4ceDhksBceR2qoh9Vvk2
 BpC8Fvq1omxGZnBoEQ7vMrjBiLS3+7EcC4jv2gv0hjyV1pFZizozycsBlnDh5DsJ9gZ/Y5z3qPam2zydRtNmqMHgvZhtjRqAwMZEjILF3IG+OtTnDBuu1ftb
 kafWgs4uqgvkO7yvJMex9w==
Subject: [Buildroot] [PATCH v3 08/15] package/dovecot: fix build with Lua 5.5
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lua 5.5 added a parameter to lua_newstate(), so the build fails:

dlua-script.c:256:21: error: too few arguments to function 'lua_newstate'; expected 3, have 2

Backport upstream patch to fix this.

Fixes:
https://autobuild.buildroot.org/results/372/372c53173625dec94390f9b8fc3e289148bb88d2/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- no changes

 ...b-lua-Support-Lua-5.5-state-creation.patch | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 package/dovecot/0003-lib-lua-Support-Lua-5.5-state-creation.patch

diff --git a/package/dovecot/0003-lib-lua-Support-Lua-5.5-state-creation.patch b/package/dovecot/0003-lib-lua-Support-Lua-5.5-state-creation.patch
new file mode 100644
index 0000000000..281fa6190b
--- /dev/null
+++ b/package/dovecot/0003-lib-lua-Support-Lua-5.5-state-creation.patch
@@ -0,0 +1,55 @@
+From e74cf9d7092e5a8fdbacfdedcf5298e0a81e54a8 Mon Sep 17 00:00:00 2001
+From: Austin Horstman <khaneliman12@gmail.com>
+Date: Sat, 10 Oct 2026 16:12:49 -0500
+Subject: [PATCH] lib-lua: Support Lua 5.5 state creation
+
+Lua 5.5 adds a string-hash seed argument to lua_newstate(), so lib-lua
+no longer compiled with the two-argument call. Seed it from
+hash_iv and keep the old call for older Lua.
+
+Upstream: https://github.com/dovecot/core/commit/e74cf9d7092e5a8fdbacfdedcf5298e0a81e54a8
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/lib-lua/dlua-script.c | 5 +++++
+ src/lib-lua/test-lua.c    | 4 ++++
+ 2 files changed, 9 insertions(+)
+
+diff --git a/src/lib-lua/dlua-script.c b/src/lib-lua/dlua-script.c
+index 2327c3ede61..503549f537a 100644
+--- a/src/lib-lua/dlua-script.c
++++ b/src/lib-lua/dlua-script.c
+@@ -4,6 +4,7 @@
+ #include "llist.h"
+ #include "array.h"
+ #include "istream.h"
++#include "hash.h"
+ #include "sha1.h"
+ #include "str.h"
+ #include "hex-binary.h"
+@@ -253,7 +254,11 @@ static struct dlua_script *dlua_create_script(const char *name,
+ 	/* lua API says that lua_newstate will return NULL only if it's out of
+ 	   memory. this cannot really happen with our allocator as it will
+ 	   call i_fatal_status anyways if it runs out of memory */
++#if LUA_VERSION_NUM >= 505
++	script->L = lua_newstate(dlua_alloc, script, (unsigned int)hash_iv);
++#else
+ 	script->L = lua_newstate(dlua_alloc, script);
++#endif
+ 	i_assert(script->L != NULL);
+ 	script->ref = 1;
+ 	lua_atpanic(script->L, dlua_atpanic);
+diff --git a/src/lib-lua/test-lua.c b/src/lib-lua/test-lua.c
+index bc929bbbdb9..241249ba0dc 100644
+--- a/src/lib-lua/test-lua.c
++++ b/src/lib-lua/test-lua.c
+@@ -211,6 +211,10 @@ static void test_lua(void)
+ 	if (error != NULL)
+ 		i_fatal("dlua_script_init failed: %s", error);
+ 
++	void *alloc_context;
++	(void)lua_getallocf(script->L, &alloc_context);
++	test_assert(alloc_context == script);
++
+ 	dlua_dovecot_register(script);
+ 
+ 	dlua_register(script, "test_assert", dlua_test_assert);
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
