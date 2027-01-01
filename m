Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27E8606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 13:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UBAR8wXc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74176402BB;
	Fri,  1 Jan 2027 13:53:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YFSu1qzqf0TX; Fri,  1 Jan 2027 13:53:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 58610402BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798811589;
	b=dQEgMs19dne/rkZJberQ6Oo9mkKl92/F7nG9svcUI2cnAxR/VKlAwz+A+0Jsxwxf1tpe
	 CQG1J4vvUIsj8pWc2EXf/Md5PvP7rsUzWmY7a5g5cngM+MdZcROho6fUZWz5X/smoQq3R
	 wiFmJB8CRbPcgIagUONjnWe/usNErtMT+TXbLmyAOyjxxHOjCsACBXpS4XHYQEWHwJ6jS
	 nHSkwET8pMb1ysngkXGLlKkssPbiX2yQhIYR0Jg7EkqiGNRA/1loM9NyvKrUzZc+r2P95
	 wbtXz/MvIvWuE6EiTBmWKjlwyVrdITcUgRW8AkLvVqnM/Z1BYPwQGQtjbISfhNbDqqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798811589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pSWJplWceJIB37sD0i6sD8Ff1dNxkZT/wSyWIuzFwmA=;
	b=GXSmGC6jdXueQpWXo8QGyseFxn8swT3PS2YC3I9aFFEx56UwmjG+4tgMYIIbgTHa3AVN
	 N3IUjbLsJFoc/8t6hNL2HnTmau5eBrR8jubHLYy8kZ41TsX3QFmj82xYA5DqHhRAbjuq2
	 eNzOy1cGsTnfGWJst5R0B/jgOhBBVXV97ioNWvxFWdNpcv7hfXKOpClZQrEshlO1dCrK4
	 LdlzLhTHsYQCXZFjWEomF1voyEocWM5dTYaOOIoY3Jhmq4x4Mg87NruI3PCTl3Mj3A/xF
	 ikIvLNHFp6z7rewgN8WDu8t78iEwp1ALu5RVjS8/Ywj08+tSgt+tojycOPv1YhV+rRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798811589;
	bh=pSWJplWceJIB37sD0i6sD8Ff1dNxkZT/wSyWIuzFwmA=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=UBAR8wXc+NnPaxU1SMrC2YhpNSdlVrveSyXaeODTZj+s4Ip3Y1/IyQIhxnLPiEyiE
	 r0Bq7ddAS/6K54nIr1bjCqiawh270EZBrz69jcsZuVKcTSdWN8bGUTOrMmfNYTef0P
	 0vXrwzBG+WDa1qrGE4uNSQD6cxcVJO8vOEu06xMDr9sL4xo+Azn5P+yVUxSG6AoJ+Z
	 ZoBHj3N1i1g6ZwxLWcirDBF9khjRxOWWjhqhCmhFIHgdvN6u2KQ3F8PAXWpSPMdiuW
	 BeFs2axlQZ67sxi7WZxSU1vSwGud/Qhwg8jkwCYse8AZlVcXTL6FVI6+ukc0o1Uigm
	 DMK88Lp6YS3hA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58610402BE;
	Fri,  1 Jan 2027 13:53:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C2F293D9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:53:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A7FB1402A9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:53:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YmiljijvoZ9B for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 13:53:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7C932400C7
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7C932400C7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 13:53:05 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so1642166866b.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 05:53:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798811584; x=1799416384;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uZRPlLTeqqgVNXlF2hN7NxowLYcW7BqqE5Baba86viI=;
 b=xBA+UmH/wYfyrLNMYukhw53BPq6f1Qac7PjHmUlSTYkNqhvSLvJQ2oDqvbLF9B07AZ
 Tx1RwHYlzrVn5j4i/J/ZUub64ftIcyw6RamblZlRMmjo9yvPl24Kcuv9xWAuU3C1BzaO
 Yocfy8X45mdYUlebiGK57CVP2fsK6zIhQiQn0uAiQ4BfIpSexXX326kAZOJSP8SRcNYV
 GeaWrchvIrjCeyttESFhlskKojZfyfxQ0fHs89+fsnzR4/92vMOhyQeDQu7HH2pAampj
 IP9+bgTlQ0Rhg7EX34Jwi+fNJ4wsu1zJm+YnttSDUirFYCgS+gZNQf3IuIsfDDXq9NGA
 IETg==
X-Gm-Message-State: AB4q+uF0zsww2V51QUoZXU+PvqbG+0ipo5CScSoOYpI4X9UaXnStSSjm
 5srqYsejCbceiGg+XSaXF83B9nmLa5fSESbPjRlZNmlSn//RVmFJkaTW60/mQw==
X-Gm-Gg: AZFdTZdOUEL67EfhXcicUFRO+d0YTd83Fgch/yIJ5YjdJY8Yi0ZuwX9mIEAXl+77R4i
 RybRgnXP1gRjRZS0G2oACJF+Rm/BuW4SiMSduYe4SBnp/0+DZ3s2+n2X+KWw9RsoTv5bo5N2mYr
 TCm0+u/hZGjVJqPDBGhybD6iphf//QhJ6OAoye3m4FkXfYe3yNRBTtVZG1uqcCpor3iSdgBxlQP
 j2C8RV837kosfJ+Jv7Z1GFqln1u6XCbIUXO8A7bXWcXSjgEcuRGEeDERPB16YHCZYhmt5IUO/eV
 WOD9tEngOk1tsYKPAm4aMCC6WL/z0U5oMIKLD83ILZIKlnmdcueQyBbm2NNGBgw4ZIb+8WliHFq
 I+MIDfMfmM2USUy3VY8YyjOuC/pQlV4rJQY/wgyGxkEaLtw5TJ6uvOPN0+2GHu3PRRJ5081wfyx
 XezB9O+YbQ/q6zGBdI8m+armFXiE7umxNY9ztWU1V/iDES2EVOJ6GY/jnkE7Z6sYC9U7ObZdC9j
 dDEGMe/R3CADy47u2N2FBcrdAnvDIE1zIUajxBGXS0RiqE+DTLxwi9yQJ8sVTd1r3Q9dhcjHGEx
 iKJEIMB0QqQWGoWvHWlioHTAFQ1Q6fys7A+9GlRJjvWh/KNuxcRxn3yeMuzTR+0XX7eC1Wcn6Xx
 9PdHhJEqk/qWuSxd+bkSEooM8YxDwrg==
X-Received: by 2002:a17:907:2d22:b0:c59:d735:95a6 with SMTP id
 a640c23a62f3a-c59ea7f8421mr2049511666b.10.1798811583790; 
 Fri, 01 Jan 2027 05:53:03 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c59db6310e9sm1022721066b.70.2027.01.01.05.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 05:53:03 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 14:53:02 +0100
Message-Id: <20270101135302.2342263-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/file: replace seccomp patches with
 the upstream commit
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream merged both seccomp build fixes as a single commit, so replace
patches 0002 and 0003 with a backport of it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- upstream merged the fixes (f5e28671), so replace the patches with
  the upstream commit instead of only updating their Upstream: tags
  (v1: "package/file: update Upstream: tags of the seccomp patches")

 ...ortability-fixes-from-Yegor-Yefremov.patch | 45 +++++++++++++++++++
 ...f-pread64-to-fix-the-build-with-musl.patch | 40 -----------------
 ...build-with-kernel-headers-older-than.patch | 44 ------------------
 3 files changed, 45 insertions(+), 84 deletions(-)
 create mode 100644 package/file/0002-Portability-fixes-from-Yegor-Yefremov.patch
 delete mode 100644 package/file/0002-seccomp-undef-pread64-to-fix-the-build-with-musl.patch
 delete mode 100644 package/file/0003-seccomp-fix-the-build-with-kernel-headers-older-than.patch

diff --git a/package/file/0002-Portability-fixes-from-Yegor-Yefremov.patch b/package/file/0002-Portability-fixes-from-Yegor-Yefremov.patch
new file mode 100644
index 0000000000..4191565259
--- /dev/null
+++ b/package/file/0002-Portability-fixes-from-Yegor-Yefremov.patch
@@ -0,0 +1,45 @@
+From e4fb5517aa34074b0f106cf2cc3673043a9e49b0 Mon Sep 17 00:00:00 2001
+From: Christos Zoulas <christos@zoulas.com>
+Date: Tue, 3 Nov 2026 12:55:04 +0000
+Subject: [PATCH] Portability fixes from Yegor Yefremov
+
+Upstream: https://github.com/file/file/commit/f5e28671ed1419067306673f0502c62e97d5c2a1
+[Yegor: drop the FILE_RCSID change to apply to 5.48]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/seccomp.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/src/seccomp.c b/src/seccomp.c
+index f867abcf..ab702240 100644
+--- a/src/seccomp.c
++++ b/src/seccomp.c
+@@ -43,6 +43,9 @@ FILE_RCSID("@(#)$File: seccomp.c,v 1.37 2026/05/11 16:06:03 christos Exp $")
+ #include <errno.h>
+ #include <unistd.h>
+ 
++/* with _LARGEFILE64_SOURCE musl's unistd.h does #define pread64 pread so: */
++#undef pread64
++
+ #define DENY_RULE(call) \
+     do \
+ 	if (seccomp_rule_add (ctx, SCMP_ACT_KILL, SCMP_SYS(call), 0) == -1) \
+@@ -213,9 +216,15 @@ enable_sandbox(int flags, int action)
+ 	ALLOW_RULE(writev);
+ 
+ 	/* Newer variants we don't use. ENOSYS lets glibc fall back. */
++#ifdef __NR_openat2
+ 	ERRNO_RULE(openat2);
++#endif
++#ifdef __NR_faccessat2
+ 	ERRNO_RULE(faccessat2);
++#endif
++#ifdef __NR_close_range
+ 	ERRNO_RULE(close_range);
++#endif
+ 
+ 
+ #if 0
+-- 
+2.34.1
+
diff --git a/package/file/0002-seccomp-undef-pread64-to-fix-the-build-with-musl.patch b/package/file/0002-seccomp-undef-pread64-to-fix-the-build-with-musl.patch
deleted file mode 100644
index ebb4637c54..0000000000
--- a/package/file/0002-seccomp-undef-pread64-to-fix-the-build-with-musl.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From dd8fc9dd375d7db78d09ea8b669e576eb617d472 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Mon, 2 Nov 2026 22:42:54 +0100
-Subject: [PATCH] seccomp: undef pread64 to fix the build with musl
-
-Since 5.48, seccomp.c includes <unistd.h>. With _LARGEFILE64_SOURCE,
-musl's unistd.h does
-
-  #define pread64 pread
-
-which turns ALLOW_RULE(pread64) into SCMP_SYS(pread), which does not
-exist:
-
-  seccomp.c:53:52: error: '__SNR_pread' undeclared (first use in this function)
-
-Undefine the macro before using it. The same musl issue affects
-fstatat64 (bug 473).
-
-Assisted-by: Claude:claude-opus-5-5
-Upstream: sent to file@astron.com on 2026-11-03, Message-Id <20261103050039.3844049-1-yegorslists@googlemail.com>
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- src/seccomp.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/seccomp.c b/src/seccomp.c
-index f867abcf..ea27a3a8 100644
---- a/src/seccomp.c
-+++ b/src/seccomp.c
-@@ -178,6 +178,7 @@ enable_sandbox(int flags, int action)
- 		    SCMP_CMP(2, SCMP_CMP_MASKED_EQ, O_RDWR, O_RDWR)) == -1)
- 			goto out;
- 	}
-+#undef pread64
- 	ALLOW_RULE(pread64);
- 	ALLOW_RULE(read);
- 	ALLOW_RULE(readlink);
--- 
-2.34.1
-
diff --git a/package/file/0003-seccomp-fix-the-build-with-kernel-headers-older-than.patch b/package/file/0003-seccomp-fix-the-build-with-kernel-headers-older-than.patch
deleted file mode 100644
index e302c8d844..0000000000
--- a/package/file/0003-seccomp-fix-the-build-with-kernel-headers-older-than.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 5962ca083112c45eb3d903a21fc9fcf2e42fead4 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Mon, 2 Nov 2026 22:42:54 +0100
-Subject: [PATCH] seccomp: fix the build with kernel headers older than 5.9
-
-openat2, faccessat2 and close_range were added in Linux 5.6, 5.8 and
-5.9. With older kernel headers, libseccomp maps them to undefined
-__NR_* macros:
-
-  seccomp.c:59:52: error: '__NR_openat2' undeclared (first use in this function)
-
-Only add the ENOSYS rules when the syscall numbers are defined, like
-it is already done for other syscalls.
-
-Assisted-by: Claude:claude-opus-5-5
-Upstream: sent to file@astron.com on 2026-11-03, Message-Id <20261103050039.3844049-2-yegorslists@googlemail.com>
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- src/seccomp.c | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/src/seccomp.c b/src/seccomp.c
-index ea27a3a8..376e09b0 100644
---- a/src/seccomp.c
-+++ b/src/seccomp.c
-@@ -214,9 +214,15 @@ enable_sandbox(int flags, int action)
- 	ALLOW_RULE(writev);
- 
- 	/* Newer variants we don't use. ENOSYS lets glibc fall back. */
-+#ifdef __NR_openat2
- 	ERRNO_RULE(openat2);
-+#endif
-+#ifdef __NR_faccessat2
- 	ERRNO_RULE(faccessat2);
-+#endif
-+#ifdef __NR_close_range
- 	ERRNO_RULE(close_range);
-+#endif
- 
- 
- #if 0
--- 
-2.34.1
-
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
