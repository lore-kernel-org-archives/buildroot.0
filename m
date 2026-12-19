Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849CF606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=geDs2Ot2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oLze7+af
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A02F60664;
	Sat, 19 Dec 2026 15:33:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B02CYU_LUecp; Sat, 19 Dec 2026 15:33:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E10360669
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694383;
	b=FNCUyjtBSO0i50Hp8QTY644dU/1Yn8CamRpMsfq2Tx54ghmjN+hCAGDsNQC0CtKF+yKS
	 nqUIJMhcJTam6Ijp6ns2rd802nNdwV8BKglnOOBcmZy8k6FUyiGCGtQE82E9hf7af2Puy
	 XebhMFFoxHjsVtJiDm1HW9QIrI7UcnvtNxFrFl5qsx6b/VvUS+08dqnkjc19bEULL8H5q
	 yghZQsB3ewW1ZFVp2nWhcIJB+5AwF0FcTD1V4KdeVf4fE71saNj4DIaYEtH2YzNaE5zcL
	 yHiamsGrAxYq4QzAPVXUki7tBdjtZgDDa4QMGz/BXXo+FCclerhR5ws/fIlEmis9l7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4VLiLKglSt+yaULAyjg03jQoRuYsChSfvDIf+fp4Bg0=;
	b=Ndaus8Az/BgdStL2Q4tMRFi4KkL/kSfUch3EVRqY6bsEtpM2lP/j4ubu1VhIDX9+GKZc
	 rSsJNMn8eNu+Favea1Jz7mX4PmOAB6p68qLDEtnlWEkggh04FQo1Q3KbxlaJ0N9Zf98fb
	 WMorUXG6ko5kPoRx5N27Py87YXKltmU1oXXKilHlEDv7oBgyeT8sT9Ha3s6pAN5NF0Smj
	 6yIHg0i2C26L0GIWwUHQPJ8hPKYaiDFleHaW2w6A1vpXx2LbBgfQChtUQ1CFFTs7Yyr/S
	 UtnzM5SuR3AXpmrPukvhkwxcy3fIWAySY18qFAfVTmTC2fMDDNKrBQgljk2bW3uu/iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oLze7+af;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694383;
	bh=4VLiLKglSt+yaULAyjg03jQoRuYsChSfvDIf+fp4Bg0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=geDs2Ot2h91HaGjSZGUnVWuHKxk2hbbXu+AdAJAoUWPVZJfIjQuVpqc9aOwgE22kk
	 Bn/AXYpgEqkYt4n5VWnSaCAPB9J1uFuo0l1DKVT6mUhNg7T2KNNO20n05zT9gQ8e0Q
	 vwPiwHjMlHhH/XDt479orkytYCLyEBgrbnqEsPiLIdhT50SktrcHPZ33CEAJfyE6yR
	 Wm/gRexi5Zy/l6QEsRnKzWEKuKNAjMRZZSpZSsvLaBYzQz0GHdaQ4uKGun9yA8eDx7
	 Uq0hhBtiTMiT3yEWE5m4/jQCUcXwwVy99lev/kXekSf2NZ5p27874KEvoWnTjcMfTK
	 cbprTB9miS9Tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E10360669;
	Sat, 19 Dec 2026 15:33:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 511CE3499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 41AD560664
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyvilNFTTgt5 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB77160662
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oLze7+af
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB77160662
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQYxOEfJ; Sat, 19 Dec 2026 16:32:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694374; bh=Mg4zzu1z66VHcn5r67pprjVSz1vmJ2ZmhWIj4VsAbF4=;
 h=From:To:Subject:Date:MIME-Version;
 b=oLze7+afRVxdXEg1PIcSOwd+dzRJZQFY2YXUE8ABYYe5tsJM/q9iQFkmFZ+/f9pqG
 fYLw8c9mWwh1dR3JMeaR6zTuvbfSY2NnfazZ5EB92nVXx8/YJK8+Y5vV0K2HQgDeah
 0yynIzBs371M/Hmp1WmY84kSXPYCaSBh+xHq1nDKEx2jjVS2iXF93hgnx/V87j8JCB
 mQBSm/LSLD/4HTI9RPgP97jBf/6IFNdkZiNm7wyStlsFRTwUoKwwhfQc7OZ9Ms7LZJ
 oCrQqR1SR2pbT6M4akitnGMTozRyyILco9YmXE5o7jgf+NAOUpl6yoNLJbz58C3TMP
 +BDWR6pLPq1YA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:34 +0100
Message-ID: <e5fff18dbe1b8a42e3a5341db6462d855824f40b.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGNnw0swhXJa84eEIgcJ4D6U4VLIs3d1PDteKvgbqXLXdjwLu0z3WPky7V6tq5lXx3wI7b6YoLKLg9XGILbZXQlEP3XSnqAT++TidINXimdAtwuKIbel
 Bk4m9T7tMsTn7nLMZ2JQR7kA6PKfJyLrZoIvs/tls7OTq32hup3tc1//9nJUvxwAwWhb31rb4o2bxi/0tTQiKsigvLrwtsHcOknEzZmQYkkIwB5IhFxdxsI9
Subject: [Buildroot] [PATCH v3 03/15] package/e2fsprogs: fix fuse2fs build
 with uClibc-ng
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse2fs.c includes linux/xattr.h before sys/xattr.h, which doesn't work
with uClibc-ng, because both define XATTR_CREATE and XATTR_REPLACE:

sys/xattr.h:31:3: error: expected identifier before numeric constant
   31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */

Add a patch to include sys/xattr.h first.

Fixes:
https://autobuild.buildroot.org/results/2c1/2c14abd9fb9bf7969791b71117ffdbb1ecf9ae6e/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- add the upstream link to the package patch
- mention there that it's a backport to 1.47.4

 ...ude-sys-xattr.h-before-linux-xattr.h.patch | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch

diff --git a/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
new file mode 100644
index 0000000000..e8e40f4618
--- /dev/null
+++ b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:59:26 +0100
+Subject: [PATCH] fuse2fs: include sys/xattr.h before linux/xattr.h
+
+linux/xattr.h defines XATTR_CREATE and XATTR_REPLACE as macros, unless
+sys/xattr.h has already been included. uClibc-ng defines them as enum
+constants in sys/xattr.h, without checking if linux/xattr.h has already
+defined them, so the build fails when linux/xattr.h comes first:
+
+  sys/xattr.h:31:3: error: expected identifier before numeric constant
+     31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */
+
+Include sys/xattr.h first, so that linux/xattr.h leaves the definitions
+to the C library.
+
+Upstream: https://lore.kernel.org/linux-ext4/20261219141856.1244859-1-giulio.benetti@benettiengineering.com/
+[Giulio: backport to 1.47.4, which has no fuse4fs]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ misc/fuse2fs.c | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/misc/fuse2fs.c b/misc/fuse2fs.c
+index 83886fa..ec4d4c5 100644
+--- a/misc/fuse2fs.c
++++ b/misc/fuse2fs.c
+@@ -13,14 +13,15 @@
+ #endif
+ #include "config.h"
+ #include <pthread.h>
++/* sys/xattr.h must come before linux/xattr.h, see linux/libc-compat.h */
++#ifdef HAVE_SYS_XATTR_H
++#include <sys/xattr.h>
++#endif
+ #ifdef __linux__
+ # include <linux/fs.h>
+ # include <linux/falloc.h>
+ # include <linux/xattr.h>
+ #endif
+-#ifdef HAVE_SYS_XATTR_H
+-#include <sys/xattr.h>
+-#endif
+ #include <sys/ioctl.h>
+ #include <unistd.h>
+ #include <ctype.h>
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
