Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158B3606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iHllEiuP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kSsv8mFp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4E8C60B13;
	Wed,  9 Dec 2026 21:43:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rt5L_lSz8UmL; Wed,  9 Dec 2026 21:43:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F174960B43
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852584;
	b=Vp1uM0dVyB7mV9xLv3+u4vdXsfgChznMjhhLAJmmPMAyhBhQQeFk8skbKu20fQXqT5z9
	 cz3HGt6tBY1T0hFa3UdWsM9g6lA8F0PebJQz4wO1EjY1XDqzw1fByAL/WJVqVRHN3R+Yq
	 /O4bOH9sdpijDL77h5gCXIVvClTmfu+AKvfV6kyfbw8yAR6To8uOMxRIuWKLHgZwNbbbg
	 dvAnwh68v7M1Q1b2LQO152yXzz3OplGWSUjW6kQ9n712Z6FJuSTKiDPa8PUUfGyrwByJy
	 Lph9c7IEgDIbzouHvaifGaAjpQrVa/McNLwP5UiwbfCbdrPJvVneoE9dZb/J95u/2KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852584;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VyyjFZxQREvelAW5oOwL9KDtqD6Ex/YwqiZ75lBjlH0=;
	b=mz9U+ZTXekB6XIrWNBK1/ViF6a0RzCDYxCq13vxJmeo8fOzvSsN4Pkz38l66UsNSSKti
	 JIaiAthHJnYzG89YsCUdo88mDGHY55aBgDGLmJ7drNhOob4O8ZhDRvJEKseTy/9yvem9S
	 W05Lr4v6QLqL0jzZfdSftw4lGzsLt3LvQgtZcLBCCX2yJ19k8OYouc2/yIjXCaBA6NNMs
	 rn/4aAMCvqhb6REmWt9xT7Tf0ZsjuGc0OeOIWR9NKjeSRAaCElf95ENc+H5j1VJy9X2wr
	 lR04IgMJdokem8dphU2VmIs0hha+7BzsIucVet+Dr/JTlBAWchIsZ7ELAlDuxQ7e3iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kSsv8mFp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852584;
	bh=VyyjFZxQREvelAW5oOwL9KDtqD6Ex/YwqiZ75lBjlH0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iHllEiuPqlcyTjs52VolFdjbYBH9chFoxp8aPbSVcaQ2ByLHSoPbU45jBsgVRiMc3
	 tifAMUNI+kk/VF6+M3DlA5JpdaRvyxL3CY1SC2EttGSIpfCoEaNIHv+Zk+sUc6uoft
	 gB9S6pbolGAM1jS7AWcwyaBbIjsjoixLcxQ8O6VFe48NFwL3QjITbl9X1wgSveHRiI
	 KeDNE7uxOEoSyFJQziIyoohM3Qf8kt7USSU5LKLwbWIpDuq0ZO1mla6K+1ikowAqx6
	 9S+PX8glnDTc+G/vV+JhzWzOMGSAaz2Bit+92OHAFffJUCyTc2Zav55aNIMV3f5raL
	 ZhxIHS5RQ3oRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F174960B43;
	Wed,  9 Dec 2026 21:43:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D91A6317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CBAA960B00
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vq2daMDq40Qs for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86A8060BFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kSsv8mFp
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 86A8060BFB
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:58 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRBxapo02DgZbPRBx97Wi; Wed, 09 Dec 2026 22:42:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852577; bh=euI9npaXiO1WBnaBHZfjotDs+nUI4YPXttPkOUdVHS0=;
 h=From:To:Subject:Date:MIME-Version;
 b=kSsv8mFpnSx0mybaZcrBm5/8SvF5pVSUmgDYPXJZWQtvlMXc6LN4dl7MSzLOefYkj
 DAYuj0YOWos0e4Nx8vC2rpUqq1AwdhN4P3jCFjOTTCBOVxE/ODWjmKVgMQh7pimALY
 MniovRvBwWO+ZH+Y47Jy5hVpMgzXJrD/USYVEkIEAI3kakp3cCznwztvd4ERuK6ee4
 XxSAOmSH9c0wzak0azz/M8UKGZfd7QaQN349HE+JApLWNyUC6z5lVFaVlpvRbIDKtp
 hgHzhdUYfLZmW9eYDdNfjH7u6EsucCG1Cyu4MqT2I17txRz7j18Poik7/abRszZUS3
 dHryNCVrsdbTA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 22:42:56 +0100
Message-ID: <20261209214257.3306456-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAX7vB8I/e0hcyieJ3Q9pzjJzi7L7MkqT4QLXf4B2hm++YSOIj29JKGfHcYHNMFTQO8HaiLwTmED3o7R0lhqUlF3nvGNy2LmMp/KiNyULLCf9+B8c/OF
 4ZAmzGzjgjiMm9GFO++K2DIt2ax60HFpEwCGeSgydgZ9d0tMKIPbvii0GN/XOL+dlqld8QZjy8S6Y+zs1C0OmKs/r+Mm66OwkO5NqIYy4ibWK4dM98RYw/D4
 XHDiunR4LccVhu9iAk1edsz8L0XF/KqAzknDNl9ghPRzyv07JXJ/gudaO6Cpiynt
Subject: [Buildroot] [PATCH] package/gdb: fix host build of 15.2 with GCC >=
 15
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

GCC 15 defaults to C23, where static_assert is a keyword, so the
mips opcodes, which use it as a typedef name, fail to build:

../../opcodes/mips-formats.h:86:7: error: expected identifier or '(' before 'static_assert'

Backport the upstream commit fixing it, which is already part of gdb
16.x and 17.x.

Fixes:
https://autobuild.buildroot.org/results/cd9/cd930785fc1df71c68aeec79cff0b4ad17381592

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...gnu23-compatibility-wrt-static_asser.patch | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 package/gdb/15.2/0010-opcodes-fix-std-gnu23-compatibility-wrt-static_asser.patch

diff --git a/package/gdb/15.2/0010-opcodes-fix-std-gnu23-compatibility-wrt-static_asser.patch b/package/gdb/15.2/0010-opcodes-fix-std-gnu23-compatibility-wrt-static_asser.patch
new file mode 100644
index 0000000000..87b7ba0e44
--- /dev/null
+++ b/package/gdb/15.2/0010-opcodes-fix-std-gnu23-compatibility-wrt-static_asser.patch
@@ -0,0 +1,87 @@
+From 0087ac6d4f9f101d409655720a455b7a0d2c32ec Mon Sep 17 00:00:00 2001
+From: Sam James <sam@gentoo.org>
+Date: Sat, 16 Nov 2024 05:03:52 +0000
+Subject: [PATCH] opcodes: fix -std=gnu23 compatibility wrt static_assert
+
+static_assert is declared in C23 so we can't reuse that identifier:
+* Define our own static_assert conditionally;
+
+* Rename "static assert" hacks to _N as we do already in some places
+  to avoid a conflict.
+
+ChangeLog:
+	PR ld/32372
+
+        * i386-gen.c (static_assert): Define conditionally.
+        * mips-formats.h (MAPPED_INT): Rename identifier.
+        (MAPPED_REG): Rename identifier.
+        (OPTIONAL_MAPPED_REG): Rename identifier.
+        * s390-opc.c (static_assert): Define conditionally.
+
+Upstream: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=8ebe62f3f0d27806b1bf69f301f5e188b4acd2b4
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ opcodes/i386-gen.c     | 2 ++
+ opcodes/mips-formats.h | 6 +++---
+ opcodes/s390-opc.c     | 2 ++
+ 3 files changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/opcodes/i386-gen.c b/opcodes/i386-gen.c
+index fb4e78d..05facf0 100644
+--- a/opcodes/i386-gen.c
++++ b/opcodes/i386-gen.c
+@@ -30,7 +30,9 @@
+ 
+ /* Build-time checks are preferrable over runtime ones.  Use this construct
+    in preference where possible.  */
++#ifndef static_assert
+ #define static_assert(e) ((void)sizeof (struct { int _:1 - 2 * !(e); }))
++#endif
+ 
+ static const char *program_name = NULL;
+ static int debug = 0;
+diff --git a/opcodes/mips-formats.h b/opcodes/mips-formats.h
+index 90df710..c4dec63 100644
+--- a/opcodes/mips-formats.h
++++ b/opcodes/mips-formats.h
+@@ -49,7 +49,7 @@
+ #define MAPPED_INT(SIZE, LSB, MAP, PRINT_HEX) \
+   { \
+     typedef char ATTRIBUTE_UNUSED \
+-      static_assert[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
++      static_assert_3[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
+     static const struct mips_mapped_int_operand op = { \
+       { OP_MAPPED_INT, SIZE, LSB }, MAP, PRINT_HEX \
+     }; \
+@@ -83,7 +83,7 @@
+ #define MAPPED_REG(SIZE, LSB, BANK, MAP) \
+   { \
+     typedef char ATTRIBUTE_UNUSED \
+-      static_assert[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
++      static_assert_4[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
+     static const struct mips_reg_operand op = { \
+       { OP_REG, SIZE, LSB }, OP_REG_##BANK, MAP \
+     }; \
+@@ -93,7 +93,7 @@
+ #define OPTIONAL_MAPPED_REG(SIZE, LSB, BANK, MAP) \
+   { \
+     typedef char ATTRIBUTE_UNUSED \
+-      static_assert[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
++      static_assert_5[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
+     static const struct mips_reg_operand op = { \
+       { OP_OPTIONAL_REG, SIZE, LSB }, OP_REG_##BANK, MAP \
+     }; \
+diff --git a/opcodes/s390-opc.c b/opcodes/s390-opc.c
+index 10482fb..1d28a84 100644
+--- a/opcodes/s390-opc.c
++++ b/opcodes/s390-opc.c
+@@ -36,7 +36,9 @@
+ 
+ /* Build-time checks are preferrable over runtime ones.  Use this construct
+    in preference where possible.  */
++#ifndef static_assert
+ #define static_assert(e) ((void)sizeof (struct { int _:1 - 2 * !(e); }))
++#endif
+ 
+ #define ARRAY_SIZE(a) (sizeof(a) / sizeof((a)[0]))
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
