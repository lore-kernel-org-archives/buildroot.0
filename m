Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441E0606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YrccF74G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=U8/6k/xb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0991E40E0D;
	Sat, 19 Dec 2026 10:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psE2HXMUICYg; Sat, 19 Dec 2026 10:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A634E40D24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676112;
	b=AVtBxxAnUCrswzge3U26xhO2t0mrsc4fQUs5DmCH9GTXmIEaflbnqFh5thiukOfIYTaP
	 oiqqLLzlJLhJdFECy+AdcEA4qK4SMeX78CtACSTPjgjX5IywRF1edFwoTPVEe/ORjcwbU
	 lgZ6FApDlWjfQhSxslEt7v/IYkzxzAZfoMjmWqtWW0JpUparZTj5wYunAiwEPqEBa5uWi
	 53wR38cFQpQAOtT8HHbJ9Wvr10b84aNtu9KCMnQhkP+UO83unhnQ0d5dvnl5FhIEeAAHh
	 Ub07lRmFZv4P+TahI5tXgkNxZtWcOkD7DsYUqE+WAd9t6jgRs++GY9yprb1M0HjmINA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wGKfKpEywFTGlG0JxOOeF4EYVKe735n0HZGPGWnTAyg=;
	b=pQc0udJodOTAHhCeH7QdHtO9intdee76PH2ouuowanPd/p9l5Ur3WyIq7uY3HPy1Oes5
	 Qbqla+RWCJdZnJzZvF+qJoOAiTQYP4qi9SsMBT2dIR1VS8QnZnKKLFZ77Q2/587+aogTj
	 O9+G9W0Au3qi7sqVlnrOoQJeqfQozaZBnQPo7bHJefvLHeuhQBQJZEa4kZQO3zEQwTdIq
	 GcxD5UHM8NW/8bEx1y9+f/ckZXEJXIQEo2fXxscdnui3UDIBo/5B5WjdM7WiYwlF4Q4VJ
	 ty8pSVIthF46HgxjJsL5S2EjNW88Sh8uRjv1cPaSDZ2Rt6Ykz3AbktITeYO5ETIhwMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676112;
	bh=wGKfKpEywFTGlG0JxOOeF4EYVKe735n0HZGPGWnTAyg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YrccF74GBkAyCq5jxHLTdbqilaiIxSl2m61yjIBaih0gzkuQiIzma8BkkrX4waNFA
	 xWBGnyMiDsHOFOl8LRQ2uPi7G1i93b/dpSmzStHIM7lkZ5f6Vh5w6rLH0hGM9fwgT+
	 eJKPgO0OLjII5h3mwLp2k0vyikYGv1w6pZPGAO2xqo728qrlPqdnj/JP4cznAKfI0D
	 0gBQ1aMm1RPgc+1pAUdhqC8VzPeqqWWyqG66ymRXN2yK9ZIyBYmBF8xKpq9PrHKn/x
	 TERMtqJAi+ArsLmlc4pupYIFMczhnbvUoeb09x/C2jVfj7ejyRPH8kcWXwWyz+QyYi
	 sh8HKcUe0zWVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A634E40D24;
	Sat, 19 Dec 2026 10:28:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C0C20E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2A73820D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sC9F3aaOxNWw for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B72B8207D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=U8/6k/xb
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B72B8207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfjxMsdL; Sat, 19 Dec 2026 11:28:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676095; bh=VE45WFCsoXVbL+RychTh0b7XJGsbu7hH0cNsvUvD9KA=;
 h=From:To:Subject:Date:MIME-Version;
 b=U8/6k/xbPyQzv4ZAfCPpSObvZpC8MSJ6mn8zk1cfX6S8Eopu+Esat5ngxnByfHlLF
 rfW7zCVlhYbr06olprOMVXPiX/54pjzOrswafWsIhwTDBOSdzp81/BRs1Y8ie9xJLA
 A5pFDkPfrlkiXnMwyw4aAxxs+UxVyOrt5b5k4Zfx2+COXtzz7ShYvaYoyBr6ptxODQ
 OKirARuxy0GfpqeMvmgFDrWPzhfr0lJuZSd+898Edyavt55Vl8axhLXRiBn4KAjfCI
 zkz3mO88PkYmyflXtHbcoX3LOa9iJTzdOpcdvqNJatZhzpeDT5rItPX5JYld6fgVuF
 YwqxSYxpOcFLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Sat, 19 Dec 2026 11:27:58 +0100
Message-ID: <026bd80b2ce1ea586bf2f7b551d4f3dc6690a238.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE3TZ3T7zJhC10RnAn/A4Pgscf6WIXu17NGuOWyxhMvCYBwVoQAz3UCRCsWQUxSpBKaSyvywHPU+z/h7+82tQTMD++nRGuH+CRRi6qAVTMmEfwf3L6nk
 /x124Q7EI8c1OoNTLy/dnkTUAYC+IKuKHaa8eSrOqA1BxI6lJiSVwm8FrTmfPk75i8asTUxUtOYZMts0aFqfd+GL8+W9LDCAvyvaaR0fJ86an8oTXxwW2ci4
 6v5n0PwlTKPPStVcyNaurQ==
Subject: [Buildroot] [PATCH 08/15] package/dovecot: fix build with Lua 5.5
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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
