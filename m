Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157BA606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fuOnkvc1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aPiDMtjp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4D3F4052C;
	Fri, 25 Dec 2026 15:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFWfCmII4KSW; Fri, 25 Dec 2026 15:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CCCBB40ADB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213013;
	b=GmoG3kwLX+FoPPVOGr5BNxle++Izf3g/uGUbLz/nI1TYVURzrM6XiKFCVpjUwCK1P8j6
	 Y/Ta8BrN9yCQdoDXXFDQlMry9ln4zq7UUQb61YVcZSrSJRt9LJLNm+JE4Sl2neCv8ASio
	 Kb7yZuKd9ug7sMKHJoKM9Tr0miS62jDo+ur/M/6TD4Lg7MJs86XrKiz7sjFQ8TczBNKWr
	 xj2n31En/0GsNFFUreBGKsx+24ltItaITl2fFHNrSlulC7u7UVMaVag8YN8yMHlxjEif6
	 MU4tGyG8B0w5Q4sgtmmUe0DXlGnB082P+uyzOlLfGscHvQAxlJFndbX7q9OH2eicIVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ymlJeupFwxoZvOQBw9lFRToVK/6ipstWhW9IlDLdNxQ=;
	b=KB/vN0idW8zy+Y7qgFGqTXeIOQT8Dr7b5q819cPKU3nT9RFPN2pG98D9ag3ndgFg9LWt
	 xfeQfZz8P9sj/uVJZQmOlowQUh8zZdl1erAdAluOi/sCYMB/J9gmbAThnypooUPz383eu
	 kJ4EhLixAZL4NmfFcP5cbWfP/SAnFFfi5tNsNdqOAHIx8BCxuDXT85Nf6bbRYLcNqGSXi
	 9jjvooRGkoV3b/YCNnOiMMO3aL6TnWvcFfn/7Z4qM6lsrSVyxD2U8opgN8ZzVBZrjF+V7
	 aATr3Y4H9fyKccFFbX9iIaM/xUgiTb9xUOTJe0gVSR+ZrGKE54H67vu7BolmZK2ykIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213013;
	bh=ymlJeupFwxoZvOQBw9lFRToVK/6ipstWhW9IlDLdNxQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fuOnkvc1Zl+DVwKIU6xt9bK1FTDuVK3TmyR6A2TfKK5QiHMTsXn/CNFQTeWYBx4ZX
	 7cgg4zJ6OmDJ4/w3HGkYxoW6BxJjqAiOmu0+MKgShXbaBPyUtwawdxILMUrdj247sC
	 sNpe6QgxET0fUXVYk/vo3i0Olgk5f/oqVGFHLsO6dShqZj3m3QWGkfLazCUgxZtB6n
	 LNKaBO6ex4afC+8oau40A9rSN3ti8x+Fk0tC2u7dV9AIiuaPEOFfyjDeMvOZcPM98k
	 v3yHRFwZQ/vbydxHWfS4jHTuGFGZ6nxmswBQCQ8x4SVuc/k09X/tKaLu7hWVxVqyw6
	 icqzI3gW55zYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCCBB40ADB;
	Fri, 25 Dec 2026 15:36:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA5386C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C06B6400FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bw6req3rUdX4 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 97C72400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aPiDMtjp
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 97C72400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LYxrM4iLOpzh7LZxr5zK; Fri, 25 Dec 2026 16:36:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798213005; bh=Rif9rWT9qdF4O+BEG45x/gqnHjkXF2pPbh50KTVEv/c=;
 h=From:To:Subject:Date:MIME-Version;
 b=aPiDMtjpEo8ms1y1nbLDHXif5jQT5bUZA0059xSh6eF40R0qbMB3BiiXGvFMPYE6C
 pzE8N/B+KbtoSijMg31J6fj4xfhWArgvufoVDChD9GtHNl7t4xjXRHmY/nqMB5zZPx
 LkupK4NGDL5mBlmDcRcU2Q/0+SFn2OkBzq2wJ/PRvgWDcSszGAr/w2ICMfZkPg0lil
 YnOSpOkSHkfry7DmBgl9QoXHtUNnPClByB3oruZaDUh+q/16IjWW4oxO5yWxzLxNl/
 jH2lGNe5kI22XFlV0mJXFUbqCT+6I2GExqGzS+P3+fD1xSZvUByceJ+7cpwwsK/uRq
 YTQzBDBmD2BYw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>
Date: Fri, 25 Dec 2026 16:36:01 +0100
Message-ID: <20261225153608.1475408-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD4FXmXUIkSvTb6kj+TQrRGHOl5Fz9kyw3nZrRotFDCashP0sHfLwzQSFYqN8gGhTm5ha3E0isDrQM75CZJ5GzgqLaS+CG2G89KE4+dwydtojuw8t50a
 2cADcnt7OABXQAUemSzsIsyVA2q6eTiPk1+TKizygHfgQw0VZJsQPgguSx38qgiqJbmyCzjwYgMbaJ9R6HcyJaU2HQeFLg/NXnQXO0FeSbT3THfbCPVzBsg/
 XPzfE2K/3N01Z9VszI9qdecMv4VIxVyAIpOInZ7EXuI=
Subject: [Buildroot] [PATCH 07/10] package/libdex: fix build on MIPS with
 uClibc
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

On MIPS, libdex skips its bundled ucontext definitions when ucontext.h
exists, but does not include that header. With uClibc this leaves
ucontext_t undefined.

Use the system header when available and only provide local declarations
with the bundled implementation.

Fixes:
https://autobuild.buildroot.org/results/a7ce67e98c4228be873db3bf16528e6998708ef8

Fixes: 70319b47f646 ("package/libdex: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...xt-include-the-system-header-on-MIPS.patch | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 package/libdex/0001-ucontext-include-the-system-header-on-MIPS.patch

diff --git a/package/libdex/0001-ucontext-include-the-system-header-on-MIPS.patch b/package/libdex/0001-ucontext-include-the-system-header-on-MIPS.patch
new file mode 100644
index 0000000000..e4ffeb65f4
--- /dev/null
+++ b/package/libdex/0001-ucontext-include-the-system-header-on-MIPS.patch
@@ -0,0 +1,39 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] ucontext: include the system header on MIPS
+
+When ucontext.h is available on MIPS, libdex skips its bundled
+definitions but does not include the system header either. This
+leaves ucontext_t undefined on uClibc, where signal.h does not
+provide it. Use the system header when available and keep the local
+declarations only for the bundled implementation.
+
+Fixes: f6a8d4dbcf8c ("mips: always define ucontext funcs for mips on linux")
+
+Upstream: https://gitlab.gnome.org/GNOME/libdex/-/merge_requests/52
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/src/dex-ucontext-private.h b/src/dex-ucontext-private.h
+--- a/src/dex-ucontext-private.h
++++ b/src/dex-ucontext-private.h
+@@ -45,7 +45,7 @@
+ 
+ #define USE_UCONTEXT 1
+ 
+-#if defined(__OpenBSD__) || defined(__mips__)
++#if defined(__OpenBSD__) || (defined(__mips__) && !defined(HAVE_UCONTEXT_H))
+ #include <stdint.h>
+ # undef USE_UCONTEXT
+ # define USE_UCONTEXT 0
+@@ -84,10 +84,8 @@
+ # endif
+ #endif
+ 
+-#if defined(__linux__) && defined(__mips__)
+-# if !defined(HAVE_UCONTEXT_H)
+-#  include "mips-ucontext.h"
+-# endif
++#if defined(__linux__) && defined(__mips__) && !defined(HAVE_UCONTEXT_H)
++# include "mips-ucontext.h"
+ extern int getcontext (ucontext_t *ucp);
+ extern int setcontext(const ucontext_t *ucp);
+ extern int swapcontext(ucontext_t *oucp, const ucontext_t *ucp);
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
