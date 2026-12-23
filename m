Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B80606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ST2MjTow;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ax7bSrAK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3B74810CF;
	Wed, 23 Dec 2026 20:35:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cc5DPNebi9iV; Wed, 23 Dec 2026 20:35:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D25A5810B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058100;
	b=d2n/S/I7Xgi25rMBv+uIR8uNvdXmUCcBu6w2vTZfb35WE0YDFHA4CqKhHsTpZn3T4Z/v
	 XYQRmzkZ72Y4FyCBrkTb0xQx1C1xIOq56f2mAJif1eVMadijlg28XwqdSsD5kyahyx0yW
	 bVwdGSTHjDGN0uqBggidfM99Lm3Rfl4cqS/xhV1jFWEhaydd8b8PoBEywu+X83kxwMVPC
	 mGoh70yjtv8TO9ZSGv7vmuwehOKIZ0j7/fYu47T1WaK8N1Al4yujkmK3dikEyjAyXS770
	 tT5t5AoMahKmZ4J/lY6TTfGJv3OlNrjrwdHtgbfvlOrtXbfEtdNNGaPs2zN25p/aEkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=p/ICt0oPkiYG5NOFSGtMbWl5n901EBj2Pi6tWLJg6yY=;
	b=ATqZld+UXVwDjZwG0INZ4bvfS/vZfIuCfVcjtTSgeGbC6NGk1a6g3LCCAN6JoknRJmsL
	 JAGllURzTF5sStFyNNTLPtztqBMXf0kM8a+2lqztNBG/Xbw0YMnWG/DBJimEk/o9o7jgk
	 CKf7LTB1cnrhmUDetjlDiUXOgnNH2jMet8P4USrQU4tyUPKEvozHiAaggkKJc/I2F47bJ
	 aeSU8c7xWwrGVnyylySc4YzzNVoU+TlrZV2/51qUuXxS+e91o6l0Ts8wb1YBX+2Wf4Ip3
	 mO1YeLq7cO933I4V39N7F1ItPnreAe91lIRRjnrciv2I7sds0FbRrh2MfH8PaMsJC0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058100;
	bh=p/ICt0oPkiYG5NOFSGtMbWl5n901EBj2Pi6tWLJg6yY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ST2MjTowSJ/WpR16hRityof+lW87yOEudYxjhlZyKCQwNqwnaPBng0oHgojoryC+A
	 Mn0ZlHAMo4uQUib1Nfs/1XZfS0hwywdFRA9pLNu/GItA6S8P4h2QykLUGAP8SUmHYE
	 Jhb9UfbvpH+IwPxykWPjMedE4qmM2FQS25mzT3AI0CuH00PUZGU+TwoaIECtIh1X/8
	 lkoi6zHN0dHYKgBcv48GGLs0VGMj+H3KfRtICd5ssXRFmFszp3P25WKXaFIiIi6nbq
	 VBDsNJ180VeY2Q3FzLyrS1QgJdg1mr9eFo53ZTCxtV2d3/SmGNwkxBovaFe8Q4UZ3e
	 BAVFgMc03wxqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D25A5810B7;
	Wed, 23 Dec 2026 20:35:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AC58389
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 96A72403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UGrCetJYlSr1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6908840149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ax7bSrAK
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6908840149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT32xpLe6kTaPgT32xQe4x; Wed, 23 Dec 2026 21:34:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058096; bh=Yb0MPjlkEJ35gBmappccdrtWvOGyoo8e1Wr8hBFnv84=;
 h=From:To:Subject:Date:MIME-Version;
 b=ax7bSrAKMBcepc7B+idLHskjviVl+K29mbi3FUKrOaohFznDkCGN2QNQ4V/3fcs7+
 6IbKltZO2ghWYD3JHn5iJDshCl83ehY+Fd1+8K7Na3Z7e6eQVJTHEd8dWJgD/eEvdc
 cZy2APjcwbltS3AfF2E0mi5ytsqf8PHdzHvc7LJlPxIuSJEhYSAJ3Moelaq8SCcLtN
 T5dDE7htpdg8WsVYVJb6PfiPPO7hXTk+CsdZKLmtAbcz0EVzZY85kR/diOq7oj4iyW
 fhfpJwz+4N17uuRAedxpSL8ZlfLjBk5SwkQMUyFsOSw0/hO0Mcv+C+Y+I1kzjKIdfu
 MvgPJrY5fuONg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:34:51 +0100
Message-ID: <e9b9c4073afdefcb15367c159db2308951b716ec.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHL8OxnZ3f1SWbCx7M99LkKwX8Vkb66gsixAASrraCknlclXJFVLLSo5M1LRPG2EjA/10MLEcV4TfXzyC/3HGKN5fn8l4cvgdeRI3XTfzrXw92um06Fa
 7k18M/+9LTMB0t8+GmCLf0znJd9KetFG6el4AzO9UH1vMdJ9i5SxbfNuLtnFIpBgT61+O8Tt7/VvOfhbf9X5OPK2X0W3njiti+qYAyNdN9T0i87IALksLRLf
Subject: [Buildroot] [PATCH 07/10] package/tekui: fix build with Lua 5.5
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lua 5.5 requires a third argument to lua_newstate(). Pass a seed from
luaL_makeseed() when creating the interpreter and keep the two-argument
call for earlier versions of Lua.

Fixes:
https://autobuild.buildroot.org/results/2b31b95df8772166cee408b507fbefe4e88c426a

Fixes: 9c8883c6a8b8 ("package/lua: add Lua 5.5")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../tekui/0001-exec_lua-support-Lua-5.5.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/tekui/0001-exec_lua-support-Lua-5.5.patch

diff --git a/package/tekui/0001-exec_lua-support-Lua-5.5.patch b/package/tekui/0001-exec_lua-support-Lua-5.5.patch
new file mode 100644
index 0000000000..0a1bd7c9a4
--- /dev/null
+++ b/package/tekui/0001-exec_lua-support-Lua-5.5.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:12:44 +0100
+Subject: [PATCH] exec_lua: support Lua 5.5
+
+Lua 5.5 adds a hash seed argument to lua_newstate(). Generate a seed
+with luaL_makeseed(), as luaL_newstate() does, while keeping the
+custom allocator.
+
+Upstream: Sent to the author by email on 2026-12-23, Message-ID <20261223203114.3772063-1-giulio.benetti@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ tek/lib/exec_lua.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/tek/lib/exec_lua.c b/tek/lib/exec_lua.c
+index 666c808..5444b48 100644
+--- a/tek/lib/exec_lua.c
++++ b/tek/lib/exec_lua.c
+@@ -803,7 +803,11 @@ static int tek_lib_exec_run(lua_State *L)
+ 	ctx->args = tek_lib_exec_getargs(L, TExecBase, 2, ctx->numargs++, 1);
+ 	lua_pop(L, 1);
+ 	
++#if LUA_VERSION_NUM >= 505
++	ctx->L = lua_newstate(tek_lib_exec_allocf, TExecBase, luaL_makeseed(NULL));
++#else
+ 	ctx->L = lua_newstate(tek_lib_exec_allocf, TExecBase);
++#endif
+ 	if (ctx->L == TNULL)
+ 	{
+ 		tek_lib_exec_freeargs(TExecBase, ctx->args, ctx->numargs);
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
