Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04716606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IXA2phCR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C981840B43;
	Sat, 19 Dec 2026 13:44:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t5UhkcSf5UvG; Sat, 19 Dec 2026 13:44:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C908540BE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797687848;
	b=ksjl/gMaxZxIG/U//sSTiidkKu5SJCsBfFPJBtVg7lnpwMMl3H2kAazGgm7pHX6P72IN
	 DwpqPVQ2hq9/Vn8paqXBzLjWcsf+Kpj0cDyd3Jh0rrsHsf1yx5dmpw7ERAYRQ1joTqLOx
	 Ftzl7xzCceIzR9Oj4IwFmXQKiu9HS1kquWyusJePjjNepWKQGRVWWMOgrYzCWx/G7lS6a
	 +L3p8FoOwIdxl+80IR+vt4CdqpJhdX+tcndoVAQ4eh0SORtfM6HPuJe1b40yhjcr1AQYY
	 PBXn83rNfbJab8apXnzkkU8RZ6oelPqSrxfGkZdVCTZzaFvhlkHUxXZUo5yBLlSKBJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797687848;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eqR7JeUCT9xfiXnWtpUK00ta0QvZo5XAiqYF9TQuhDQ=;
	b=Kxg57Jpq33fNxKx/4DhEeV2FzMa+mvderutKLHxFLAOxj+LIjR+uQEu58nWVy5aI6AXU
	 8K2mffTM+cFRnVz5POxhVCy59A858SfI8H4IpWK22Ky8vpd/IHKsW8YbXJla7S1f/e+EC
	 OvwCsjw4uYE7Qeuk8yKoGxUQfN/s1yRXGa4vYwPgWshqWbuHufZkUs4UY8J/zEb0uBGZo
	 JScVv1ffi9AHTH59Sb/dmBQYsFYg3UCUhlqWzPbH62AaHu0Y4duOZoXB9FCeKrubjcsjm
	 s4otK9yFI2cPtBlO/Kfe2HkYXtJoV8DV7g/OFRR+buVS+xj2Zb9FFfF1eFveyNJprow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797687848;
	bh=eqR7JeUCT9xfiXnWtpUK00ta0QvZo5XAiqYF9TQuhDQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=IXA2phCR/vNqRQT52a2SjxtYAwD/SF6PHRiCV8L7qmCSVVDI+hx/UhaqYEi/HMrN9
	 W2uahL3lc1qSJ6zedz5dLwiA/pYVDcWyi4R06KrzUfAX5XxUq1HblKAG/H9oFGJXyT
	 a42P/AYk/zHUgGJLGlCaLSEl5WUKqqyRiCWH5dL6uNuEP0xtHoXpNPn9sHhoVVrAYd
	 4BCUvGTuT5Nuu6FpOlNZthcjUTXAYXi7z4tinNU7wFdQV1dKcATeCRoyxSHDk4XHHx
	 t7Tl5Nd67sqpAPrzA618eVTx8GgPLYMsE9Y1VdiH9WFxtE7shAb0Y1pWFB78iwGfuW
	 UGrfUsuuPyqrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C908540BE9;
	Sat, 19 Dec 2026 13:44:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE4D31A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 13:44:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A028F40C2A
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 13:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R6-ute8BDsP8 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 13:44:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 266FB40B43
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 266FB40B43
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 13:44:03 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 7795F60134;
 Sat, 19 Dec 2026 14:43:59 +0100 (CET)
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sat, 19 Dec 2026 14:43:48 +0100
Message-ID: <20261219134348.2584851-1-ju.o@free.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/kvmtool: bump to git version
 9d878d91b3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the commit log, see:
https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/log/?id=9d878d91b34fd091339ef2b3f5166ead6dd93593

This commit also removes the package patch, which is no longer needed
with upstream commit:
https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/commit/?id=6aeffc7ad7adeee2f2a25fd862ae0c7c199d4f89
"include: linux/types.h: Add 128-bit integer types".

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
Patch tested in:
https://gitlab.com/jolivain/buildroot/-/jobs/19145849047
---
 ...-types.h-add-__s128-and-__u128-types.patch | 43 -------------------
 package/kvmtool/kvmtool.hash                  |  2 +-
 package/kvmtool/kvmtool.mk                    |  2 +-
 3 files changed, 2 insertions(+), 45 deletions(-)
 delete mode 100644 package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch

diff --git a/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch b/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch
deleted file mode 100644
index 85021eb570..0000000000
--- a/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 3dbb804b934a58ed38e83025c963e97db58d8ebf Mon Sep 17 00:00:00 2001
-From: Giulio Benetti <giulio.benetti@benettiengineering.com>
-Date: Tue, 24 Nov 2026 17:09:57 +0100
-Subject: [PATCH] include/linux/types.h: add __s128 and __u128 types
-
-kvmtool's include/linux/types.h shadows the kernel UAPI <linux/types.h>,
-so the __s128/__u128 types it provides are missing. Starting with Linux
-7.x headers, arm64 <asm/sigcontext.h> and <asm/ptrace.h> use __u128
-instead of __uint128_t, so building kvmtool against them, where
-<signal.h> pulls <asm/sigcontext.h> in, fails with:
-
-.../sysroot/usr/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
-   81 |         __u128 vregs[32];
-      |         ^~~~~~
-
-So let's add the __s128 and __u128 types the same way the kernel UAPI
-<linux/types.h> does.
-
-Upstream: https://lore.kernel.org/kvm/20261124163248.782815-1-giulio.benetti@benettiengineering.com/
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- include/linux/types.h | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/include/linux/types.h b/include/linux/types.h
-index 5e20f10..039174c 100644
---- a/include/linux/types.h
-+++ b/include/linux/types.h
-@@ -17,6 +17,11 @@ typedef __s16 s16;
- typedef __u8  u8;
- typedef __s8  s8;
- 
-+#ifdef __SIZEOF_INT128__
-+typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
-+typedef unsigned __int128 __u128 __attribute__((aligned(16)));
-+#endif
-+
- #ifdef __CHECKER__
- #define __bitwise__ __attribute__((bitwise))
- #else
--- 
-2.47.3
-
diff --git a/package/kvmtool/kvmtool.hash b/package/kvmtool/kvmtool.hash
index 6a4219372f..c848e8ff8f 100644
--- a/package/kvmtool/kvmtool.hash
+++ b/package/kvmtool/kvmtool.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  655f7691fc80416161b1d832575abfcd1223fbefa2900653ed5ddaab3ee738ec  kvmtool-7ad32e5514aca2b6d19398fd3ae5a7c5e0e1ce24-git4.tar.gz
+sha256  8d62dd7c908888cebf6c62ba3da8bcb111d61496a390a834168903812d42aafd  kvmtool-9d878d91b34fd091339ef2b3f5166ead6dd93593-git4.tar.gz
 sha256  0d5bf346df9e635a29dcdddf832dc5b002ca6cdc1c5c9c6c567d2a61bb0c5c15  COPYING
diff --git a/package/kvmtool/kvmtool.mk b/package/kvmtool/kvmtool.mk
index 80248807e1..19aa56d786 100644
--- a/package/kvmtool/kvmtool.mk
+++ b/package/kvmtool/kvmtool.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KVMTOOL_VERSION = 7ad32e5514aca2b6d19398fd3ae5a7c5e0e1ce24
+KVMTOOL_VERSION = 9d878d91b34fd091339ef2b3f5166ead6dd93593
 KVMTOOL_SITE = https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
 KVMTOOL_SITE_METHOD = git
 KVMTOOL_DEPENDENCIES = \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
