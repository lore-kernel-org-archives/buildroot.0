Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB898606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 13:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fijJIZn5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E35F605D2;
	Sun, 27 Dec 2026 13:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tPm1SnPR7Z0c; Sun, 27 Dec 2026 13:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70C38605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798376612;
	b=n7Vh1BWTWG360ENX456fgOwPsJbvF+yTft51l/FT6lZ2Vek1yf7ivyPMjJEGDJ3lcXyw
	 GDzDkJi/aBCppfO6jIpVPWSw2nhKcfDNEFrhtGVLaUqpTCxkRe7c1043zHhL/ohaV1f7X
	 Zv0Nw8Df35j+dkEI9OMCCDVHvaGNZ9m6tS6c4FgLFadXcPzhmzogtHGZ+QLxu6w+t6IlR
	 aPhcut3t3SnG1r7HqBN9Lo4e1aMjU5VRyUQZs59etJ2EFvANa7yWD1+BwqvZ+3eptSSli
	 tebZgyTdN6yf6NG+WYqfNXFduygvqAXpg3tHXKcfL5DJrM1ilBpjxk+7ksu+jA91j+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798376612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Xw4v5WFnQvLyp6wN3NCpsVNRAc5IMzkGYstAsrB5acQ=;
	b=jbvNhAu3Lq5m0mpDGfdCRvnGr049qe1IkS5LNivmfbvY3sAkj450PTo45Fbva+5TUJS9
	 qqbBeORkIm0aR7QEgmBcSCuqEv6ADCIgibzj+GMO4ZTb0cUaL0W4VwedhOY/trFfmfwvz
	 zoVr9+S6YeZQfMaNPbr1AzVOE1RFmenMREO+IZWNfv29JBraEXOU5QtEi48sa9akeqmUs
	 IWycOSJczIjAdibrt24bon3Ry7kLgUmtJJxSMA/D/S7MFn9yfk22wqMBlNcPsfN9E9Qfw
	 XoX4DtjO0ZOOiYX2MhDsUtpQ6hnapoT/WkJYdtPQRaI3+RQBhNEpNBzNxghaCl6joUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798376612;
	bh=Xw4v5WFnQvLyp6wN3NCpsVNRAc5IMzkGYstAsrB5acQ=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=fijJIZn5kooFKaDur2BqLOp59mOKkksjEUVdN6Tcx+jx+1UWGwlp/rZH3l3gtwvgK
	 H3uKgBjnVJ4ubrIxtM9HFdAOnZIb7sJGaowhSTPN+dWsEFZSFUsV8eVKdYoPWzroGZ
	 iho/Nnll2aenoG+I8P43Gk2Hq86Q6MHGYt8eENBfIlE0lBdiTZaq3wZ+tb7ggeRuB3
	 JhB19ZpWkgobwRbCLIpvzrKyoM8CV4+3cUPW7e0iAs2HbIYk+AmvBCLhxwg8Y1Z5cJ
	 F+4OA8eNNLzyyvru1zvVaDRRIrQA++IZ8YTstQfhk3roZ7evLk6Alk9mjUgZBtC+zp
	 mX5vzAQa+ewPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70C38605E9;
	Sun, 27 Dec 2026 13:03:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A162DD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 13:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5D141605E9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 13:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X_5v_DCoIlkS for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 13:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 10D6D605D2
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10D6D605D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 13:03:28 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c55e785b41fso719684566b.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 05:03:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376607; x=1798981407;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0pQhCLRQuCGDVvsDOSYacFCO7Jovj9uhBwwTk64j1JE=;
 b=z4wW6uUOcyxm2kLlB/6rOiswGc2951Lgz5VL6HpjCtXkzFF5JjEZP/C1Y7pBjUF7fB
 GUOj1PfCgAp4h/6UFa5CoGBVxMjlfvd0XU0r6pCoydQ4hgM295OeENTrZVigdK8B1/ig
 KKT/bAvx16lwruXLjpndNgGA/64oBhNPyw7rQJOYU0qvM6XDZI/PhT/j+DNoYoGg1Pd9
 a96KzPMgTEEwfV4WPbM1OKH54HVXHZP3aLpzQuLVqBqTB7n/FYZN5+lhmGtsnCTXvUva
 w3fZeNux8EDEFX62Rp0CXWUEu/xZLXT9MUEw4vAo07GvjMzkdk/Relb5M5m70zL47f0G
 Fczg==
X-Gm-Message-State: AB4q+uG9EqIhRTE44UqLeCqxO3mrXbBlbR+UZB/FG5xrcEKaD13ejPQw
 hKX/6fuKegdmdpZI2txQmctriL6avSlrRka9sWuVX+SPGuEAEo5aNyNXCBQX/g==
X-Gm-Gg: AZFdTZfw51PpuOSN/WF6ebNeuqPu3pO92P0bPF9edJVzNHJEfp+FEvNgATrnTSRGWvP
 +mpYPY8uIYmZVZNZ5puk8Jtvjx9ds2LutpmgPY7tEhId21/DznQT2LFAR0ZuGnjcIXzuM6Mh+V2
 jNvQ6zDj8/afVVHEVm04Pk8dc3B9ZU/8vgEc+upvZnrLMeX8a32B0kaXa2HG9cB84ObnMyUhQAJ
 yD4LBEBHR1mVVVRrTJQH4y5HqJkCyt0NOgUeWGWzfw8luAyWRuJ8VRhfEX+CbjtrLTMxhAsiPmd
 pmpb8tsSBdK2LUM7tHYipjyIZgDS/Qg77Q0/MvJgN6A5E2pe9im4YFGsQ/z4NdL6JqB1X1dt1gb
 y4xRi1F2OgOVWpedW0S8Ve9rBaDuqHP58F92d6wzUpQyIiwZqKpNMkKjKnGWEmbLBDdbLO7DW62
 vP4kkgYGX9KD1Q6Xz7Fswae3RrpLGchREpUf8w0uvoUfXbUaGitD7R2BbyK/cwLajUf3mjcxMwd
 lKQIhmQ+Mzt2YnpibpRno38llmSHm6KBcpu3jyhccSLne3zgnC4OvJ2bDQwxKbaiUSjOXmvDSND
 sSpX4H+9lOtce2AiXk6O7C0nMxCQwiKQXQWApu9gsq+1KGF735x8VYl1B8rCQGH47wxnRQbXDTK
 IVvoO9noFlmDK6bYWOA0tr2KeKyZ7Hw==
X-Received: by 2002:a17:907:8e96:b0:c55:f1d2:b10e with SMTP id
 a640c23a62f3a-c59ea8256d6mr1038047066b.41.1798376606637; 
 Sun, 27 Dec 2026 05:03:26 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c59d2ab1ae7sm548806466b.56.2026.12.27.05.03.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 05:03:26 -0800 (PST)
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 14:03:25 +0100
Message-Id: <20261227130325.1104297-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/valgrind: replace the mips64 n32 patch
 with the upstream one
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace our patch with a backport of the fix that was merged upstream, so
that it's clear it can be dropped on the next bump.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...c-don-t-override-march-on-mips64-n32.patch | 57 ------------------
 ...ips-Keep-the-ISA-from-CFLAGS-for-n32.patch | 58 +++++++++++++++++++
 2 files changed, 58 insertions(+), 57 deletions(-)
 delete mode 100644 package/valgrind/0004-configure.ac-don-t-override-march-on-mips64-n32.patch
 create mode 100644 package/valgrind/0004-mips-Keep-the-ISA-from-CFLAGS-for-n32.patch

diff --git a/package/valgrind/0004-configure.ac-don-t-override-march-on-mips64-n32.patch b/package/valgrind/0004-configure.ac-don-t-override-march-on-mips64-n32.patch
deleted file mode 100644
index 5ba01fa30c..0000000000
--- a/package/valgrind/0004-configure.ac-don-t-override-march-on-mips64-n32.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 170ac7684d52f44ddbb40e38c1887e870319526d Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Wed, 28 Oct 2026 12:45:25 +0100
-Subject: [PATCH] configure.ac: don't override -march on mips64 n32
-
-When building for the MIPS64 n32 ABI, configure unconditionally sets
-FLAG_M64 to "-march=mips64r2 -mabi=n32", even if the user already
-selected an ISA through CFLAGS. For o32 and n64 the -march/-mips probe
-is skipped in that case, but not for n32.
-
-As FLAG_M64 comes first on the compiler command line and the user's
-CFLAGS come later, a build with e.g. CFLAGS="-march=mips64" ends up
-with two different ISAs, which GCC rejects:
-
-  cc1: error: '-mips64r2' conflicts with the other architecture
-  options, which specify a mips64 processor
-
-Only add -march=mips64r2 to FLAG_M64 for n32 when no -march/-mips
-option was found in CFLAGS, as is already done for o32 and n64 since
-commit e61d13087 ("mips: if revision is specified, use it for
-compilation"), which fixed the same issue for n64 (bug 400975).
-
-Upstream: https://bugs.kde.org/show_bug.cgi?id=527958
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- configure.ac | 11 +++++++++--
- 1 file changed, 9 insertions(+), 2 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index 54f9d31..ca777fb 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -2661,7 +2661,11 @@ AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
- #endif
- ]])], [
- VGCONF_ABI=N32
--FLAG_M64="-march=mips64r2 -mabi=n32"
-+# Don't override the ISA if the user already set one in CFLAGS.
-+FLAG_M64="-mabi=n32"
-+if test -z "$ARCH"; then
-+  FLAG_M64="-march=mips64r2 $FLAG_M64"
-+fi
- AC_MSG_RESULT([yes])
- ], [
- AC_MSG_RESULT([no])
-@@ -2708,7 +2712,10 @@ if test "$ARCH_MAX" = "mips64" -a "x$VGCONF_ABI" = "x"; then
-         return 0;
-     ]])], [
-     VGCONF_ABI=N32
--    FLAG_M64="-march=mips64r2 -mabi=n32"
-+    FLAG_M64="-mabi=n32"
-+    if test -z "$ARCH"; then
-+      FLAG_M64="-march=mips64r2 $FLAG_M64"
-+    fi
-     AC_MSG_RESULT([yes])
-     ], [
-     AC_MSG_RESULT([no])
diff --git a/package/valgrind/0004-mips-Keep-the-ISA-from-CFLAGS-for-n32.patch b/package/valgrind/0004-mips-Keep-the-ISA-from-CFLAGS-for-n32.patch
new file mode 100644
index 0000000000..e87b64528e
--- /dev/null
+++ b/package/valgrind/0004-mips-Keep-the-ISA-from-CFLAGS-for-n32.patch
@@ -0,0 +1,58 @@
+From 5a6ff5b5f75e5b1f2b919b46938eb1147a7fb3d6 Mon Sep 17 00:00:00 2001
+From: Petar Jovanovic <mips32r2@gmail.com>
+Date: Thu, 24 Dec 2026 01:09:23 +0100
+Subject: [PATCH] mips: Keep the ISA from CFLAGS for n32
+
+Since commit e61d13087, configure adds no ISA option of its own for
+o32 and n64 when CFLAGS sets one, but for n32 it still puts
+-march=mips64r2 into FLAG_M64. GCC rejects conflicting ISA options, so
+a build with, for example, CFLAGS="-march=mips64 -mabi=n32" fails:
+
+  cc1: error: '-mips64r2' conflicts with the other architecture
+  options, which specify a mips64 processor
+
+For n32, leave -march=mips64r2 out of FLAG_M64 when CFLAGS sets an
+ISA, as configure already does when the compiler targets R6.
+
+Based on a patch by Yegor Yefremov in bug 527958.
+
+[Yegor: backport to 3.27.1, which has no R6 check yet, drop NEWS]
+Upstream: https://sourceware.org/git/?p=valgrind.git;a=commit;h=c963592c05df52152bf7c5d083968e670c286c91
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ configure.ac | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 54f9d31..c9bca8b 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -2661,7 +2661,11 @@ AC_COMPILE_IFELSE([AC_LANG_SOURCE([[
+ #endif
+ ]])], [
+ VGCONF_ABI=N32
+-FLAG_M64="-march=mips64r2 -mabi=n32"
++if test -n "$ARCH"; then
++  FLAG_M64="-mabi=n32"
++else
++  FLAG_M64="-march=mips64r2 -mabi=n32"
++fi
+ AC_MSG_RESULT([yes])
+ ], [
+ AC_MSG_RESULT([no])
+@@ -2708,7 +2712,11 @@ if test "$ARCH_MAX" = "mips64" -a "x$VGCONF_ABI" = "x"; then
+         return 0;
+     ]])], [
+     VGCONF_ABI=N32
+-    FLAG_M64="-march=mips64r2 -mabi=n32"
++    if test -n "$ARCH"; then
++      FLAG_M64="-mabi=n32"
++    else
++      FLAG_M64="-march=mips64r2 -mabi=n32"
++    fi
+     AC_MSG_RESULT([yes])
+     ], [
+     AC_MSG_RESULT([no])
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
