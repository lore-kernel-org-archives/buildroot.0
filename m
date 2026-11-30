Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32737606A69A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DVx3pr+G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=nR4tGIqT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03E1B4050E;
	Mon, 30 Nov 2026 09:30:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8eWcdCB2Zup; Mon, 30 Nov 2026 09:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A3904050D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796031030;
	b=UWz4a6LJ4FvwkAVFKSKJXPqoBrjCahaVRCktgq1CHa3IBELgut1eFBsDUh1mkURBr0MV
	 EI3FvD++3FyCStfJrUNTEtGrOpnBxt/cD6hnaJ9v1UyCbPCk3rRvfl1fXWtfL4zm4WtZ7
	 vSXSI3CqQnN1DT/KjFfathn6HVkappMC+2/mlW80PNs3txrXk1DVuAdDSlHMGt0aMm0Yd
	 afl7tn925SkmKZAZXopfGAWs3aVcCVh3ZyrM3GEDvL36tdRNX3+ZIqqOZHNhA9K8bo8PW
	 NT+2CaXKRUFZ3YHouCW59gzhJ2rtFwyLw4You3BG2V5gHhBX8Xr+R7aagawBh4Agtdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gzHST2jYnZmSDwAh9Z2isnDxS1ZWD/KkIBaIlQfd4Cg=;
	b=LgqB2xu65XsqC0Jc9kC1k271JwrK2GozFKyze8+Qn5lU7NXe/aX17F9KwhDYiDeMua2B
	 zvI3lepFwojlST9477ST7oGE52yJOK+WAYAY31P7+mFG8cukYvIDDVrFHII6qcNvSmF3y
	 8RwZBhioxcWx+yP89fUPAkS0cpjfygMe7refN1neeJqZb1kUKAvvhJd3ld99uABZ3xTGh
	 D4AbggD4GDjrSw05RM0VXJjLWkFE5Gjgvh3HMnWE40d5S1zfcweXc4vNGWFgE3xP0Uwva
	 6kxEwXApkfkZgXpl+HjnN5EgiDwkjPDrOUPQKyGIA3La8Z9/AtFDflG5kmaqiFFq41w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796031030;
	bh=gzHST2jYnZmSDwAh9Z2isnDxS1ZWD/KkIBaIlQfd4Cg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=DVx3pr+GR9pDKf17EQNubFdmasOmhJa50Ucf63f2gO4QZtAlMqcjpOxb+4GQeChwY
	 Ky3Ht0fe1vtPBcpEoiKOko6S6Mz3W8/CylAHvFsiZ80ms7gDkGxjjkMGX1e/JuplEU
	 l5xsZDXsGRGAEE+UZPTaVUDP4S4WHPiusp63DSuUZw2F5KyOIKv9HgXcMWhRBFs5aP
	 EA7f//hnGnR6tsR5MCWKfItEBb3iPus1uIrG4RFzbhZATEzDvCGyV0Carolf0m4HJK
	 sBizHRRFMQ1fyCx3sJyt7K/L1ktIjk+J9lBSG2HtTw7pDmOZzUahce2AvQor7G/ot6
	 3HxqZbsqeb2VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A3904050D;
	Mon, 30 Nov 2026 09:30:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 703E9D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:30:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55B5540198
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:30:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVcDUqDhe4jr for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:30:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6B3A540070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nR4tGIqT
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B3A540070
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:30:24 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c50e26763a4so733547266b.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 01:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796031023; x=1796635823; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sZ09soZwCqwOEDUgpxptI8Prqf7sNznWvDqPSKQuYJQ=;
 b=nR4tGIqTlT3bOSQ7k7z2RBusPGfX+Ymwe6rvjXqYy+BOOqqQl0MU/GXG7EtHuz1Ruu
 vPUt6aRr+WtiIVf9wlEOWtqY7N0sGW7SDmXtjkCly3R/iA56l5OAAdAotuhWRyV9BYTt
 1qKLVURfkikh7RuUu3DjUZXyHyiA5aGwX503ZCLCEcOtvWp6vTP4JSh3xhJr6oxffcqh
 ZLuHI8lmWGs8gObfKd0GTxh4pkjp51oMKE/NqWrM3OhqHAmM1y8eSxHHwMZTVNggdEsX
 at7xqCPh474k3wyy6/xm1Dcm30Or9X8SSWB3qd3rBh59e78ocloJdDHbHeIk7zIYBJ9G
 XkmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796031023; x=1796635823;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sZ09soZwCqwOEDUgpxptI8Prqf7sNznWvDqPSKQuYJQ=;
 b=wjCvW3x4Z3tjuDHqrAYA2v05wwnjT/3QTjEUyzJA/leO2ze1/cx9WrG5ZHo97+IOfV
 3lXEUwz/045mhzUeT5bW5bbCkaevza6bAVdcczyag2iJHFTcgk7GQzVp6RnhJOcIXgs5
 4NK7i6u00/6uUSO809L00o+TmddbK+6NncpwLDibTUXXAtkvUtttBbQC+AZXFGL12SoE
 87/uKRT3TpFuaa5oHfrl0CIo+fBeE0agxelLavY3rFx5sM//NT9/KCiEk+XnSu7pAjys
 oTeTQaCVx5R4AFsHAjObMJYb24cXeamAV92O9RuoBUftyHw7URPeI/hE9xQKVby8cnIy
 sYyg==
X-Gm-Message-State: APuU4Z8/DctK1j9x0x7CUOdsGJUGJBzUf6TB3YZgR5caO+8FM+61p2H/
 9xqplBe2p1ly9s7J1YXhjdPcFZ7LqjE1f1huMNpzdv7K7i8eLl430wLkm+RZ9Q==
X-Gm-Gg: AZFdTZc3kZph7XyjJQt+ziOutUdv4vztitITYWLaOVRMIGqqIu949BijjFukDyxlNM7
 QGqxED24LWYXOE1MCm+ALShto4tEDHaH/JM4h9H3rKZlPWSNAVVJ5ZrNww2zrvR9N6qEmCCtvxs
 Rp7NgFtVGWnCpvbcRQqexVY+uSs77LKIu9HDUF27Y5njxlb3hfSIpqT81NrnWnBL7Rgg0fs2Z6k
 bIl8SH0M7ESjPo9Pp1JaPT0a+B8oOJGF/BtzTByqeWHTW/EzglMldqu29wTl0TRuY6FKLMZuPpA
 XYrnxNyt4QnLuEo1YB6b3qd/ZKALAekqsGHmIwYF9xh69Gjca8T2hdnBtNkK7vmauP9kEE2X1Rn
 i3WsgsmMUKzF6MPtCt/VMwWcopKgr9bhBzSjYVY5uJYrNQG6JweyqNraWKCiuH8lCDArFW14iln
 EXVUJATOBio7Z8FjPFuQgu5vHyI8xVnP6XE0xEkca9GQn4s5MrflDvhQsbr1i8whchamFK+TVQ3
 RxuHE8vluIaD3SLFY2NT90up381Xdds5siQcZnXmenxAeDqW+Fu8WUSd+c12tEUMgdthGIZ2cfW
 /azCLkvFWH9qYyNADZGi9nkylfDNGwvaTHSaGo8pmr6MdBcA3lvc303YQLxpAkwIMu4Fx0pG5o2
 /cQ0L7xpr
X-Received: by 2002:a17:906:c286:b0:c2e:378c:8ce3 with SMTP id
 a640c23a62f3a-c513ab3749emr1950208566b.32.1796031022774; 
 Mon, 30 Nov 2026 01:30:22 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea1fd8sm1130033266b.38.2026.11.30.01.30.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:30:22 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 10:30:20 +0100
Message-Id: <20261130093020.1798951-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/mtd: fix mkfs.ubifs/fsck.ubifs build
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
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd-utils 2.3.x defines __unused as a macro in
ubifs-utils/common/compiler_attributes.h before including the system
headers. uClibc-ng uses __unused as a member name of its FILE structure,
so the UBIFS utils fail to build:

  In file included from .../usr/include/stdio.h:71,
                   from ubifs-utils/common/defs.h:10,
                   from ubifs-utils/common/kmem.c:9:
  .../usr/include/bits/uClibc_stdio.h:149:23: error: expected identifier or '(' before ';' token

Add a patch, sent upstream, that renames the macro to __always_unused.

This issue has been present since commit 1124bc4b836a ("package/mtd:
bump to version 2.3.1"), as 2.2.1 did not define __unused. It therefore
affects 2026.05 and later, and the 2026.05.x and 2026.08.x branches.

Fixes: 1124bc4b836a0f16ce46088f0dd7e595a4d1b2ab ("package/mtd: bump to version 2.3.1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...s-rename-__unused-to-__always_unused.patch | 847 ++++++++++++++++++
 1 file changed, 847 insertions(+)
 create mode 100644 package/mtd/0002-ubifs-utils-rename-__unused-to-__always_unused.patch

diff --git a/package/mtd/0002-ubifs-utils-rename-__unused-to-__always_unused.patch b/package/mtd/0002-ubifs-utils-rename-__unused-to-__always_unused.patch
new file mode 100644
index 0000000000..0a12eaac65
--- /dev/null
+++ b/package/mtd/0002-ubifs-utils-rename-__unused-to-__always_unused.patch
@@ -0,0 +1,847 @@
+From 499faf58c96a5f3376ebe56968f755442a4e7b1c Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Fri, 27 Nov 2026 22:46:33 +0100
+Subject: [PATCH] ubifs-utils: rename __unused to __always_unused
+
+__unused is not a reserved name for the application: C libraries and
+kernel headers use it as a struct member name, e.g. uClibc-ng's FILE
+structure in <bits/uClibc_stdio.h>, or struct __sysctl_args in
+<linux/sysctl.h>. As compiler_attributes.h defines __unused as a macro
+before the system headers are included, the build of mkfs.ubifs and
+fsck.ubifs fails with uClibc-ng:
+
+  In file included from .../usr/include/stdio.h:71,
+                   from ubifs-utils/common/defs.h:10,
+                   from ubifs-utils/common/kmem.c:9:
+  .../usr/include/bits/uClibc_stdio.h:149:23: error: expected identifier or '(' before ';' token
+    149 |         void *__unused;                         /* Placeholder for codeset binding. */
+
+Use the kernel's __always_unused name instead, as ubi-utils already did
+for the same reason in commit e87f5a127d86 ("ubi-utils: do not interfer
+with system namespace").
+
+Fixes: 50f9259befe1 ("ubifs-utils: Add compiler attributes implementations")
+Upstream: https://lists.infradead.org/pipermail/linux-mtd/2026-November/117810.html
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ ubifs-utils/common/compiler_attributes.h |  2 +-
+ ubifs-utils/common/kmem.c                |  2 +-
+ ubifs-utils/common/sign.c                |  2 +-
+ ubifs-utils/fsck.ubifs/check_files.c     |  2 +-
+ ubifs-utils/fsck.ubifs/fsck.ubifs.c      |  2 +-
+ ubifs-utils/fsck.ubifs/rebuild_fs.c      |  2 +-
+ ubifs-utils/libubifs/auth.c              | 10 +--
+ ubifs-utils/libubifs/budget.c            |  2 +-
+ ubifs-utils/libubifs/commit.c            |  2 +-
+ ubifs-utils/libubifs/debug.c             |  4 +-
+ ubifs-utils/libubifs/debug.h             | 78 +++++++++++-----------
+ ubifs-utils/libubifs/io.c                |  2 +-
+ ubifs-utils/libubifs/key.h               | 42 ++++++------
+ ubifs-utils/libubifs/log.c               |  2 +-
+ ubifs-utils/libubifs/lprops.c            |  4 +-
+ ubifs-utils/libubifs/lpt_commit.c        |  4 +-
+ ubifs-utils/libubifs/master.c            |  8 +--
+ ubifs-utils/libubifs/misc.h              |  2 +-
+ ubifs-utils/libubifs/orphan.c            |  2 +-
+ ubifs-utils/libubifs/recovery.c          |  2 +-
+ ubifs-utils/libubifs/replay.c            |  4 +-
+ ubifs-utils/libubifs/sb.c                |  2 +-
+ ubifs-utils/libubifs/ubifs.h             | 84 ++++++++++++------------
+ 23 files changed, 133 insertions(+), 133 deletions(-)
+
+diff --git a/ubifs-utils/common/compiler_attributes.h b/ubifs-utils/common/compiler_attributes.h
+index bb65d3a..ebce21d 100644
+--- a/ubifs-utils/common/compiler_attributes.h
++++ b/ubifs-utils/common/compiler_attributes.h
+@@ -8,7 +8,7 @@
+ #endif
+ 
+ #define __packed	__attribute__((__packed__))
+-#define __unused	__attribute__((__unused__))
++#define __always_unused	__attribute__((__unused__))
+ #define __const		__attribute__((__const__))
+ #define __must_check    __attribute__((__warn_unused_result__))
+ #ifndef __force
+diff --git a/ubifs-utils/common/kmem.c b/ubifs-utils/common/kmem.c
+index e926a13..dd8fde3 100644
+--- a/ubifs-utils/common/kmem.c
++++ b/ubifs-utils/common/kmem.c
+@@ -35,7 +35,7 @@ void *kmalloc(size_t size, gfp_t flags)
+ 	return kmem_alloc(size);
+ }
+ 
+-void *krealloc(void *ptr, size_t new_size, __unused gfp_t flags)
++void *krealloc(void *ptr, size_t new_size, __always_unused gfp_t flags)
+ {
+ 	ptr = realloc(ptr, new_size);
+ 	if (ptr == NULL)
+diff --git a/ubifs-utils/common/sign.c b/ubifs-utils/common/sign.c
+index 5f94c0a..a70a541 100644
+--- a/ubifs-utils/common/sign.c
++++ b/ubifs-utils/common/sign.c
+@@ -115,7 +115,7 @@ static void drain_openssl_errors(void)
+ 
+ static const char *key_pass;
+ 
+-static int pem_pw_cb(char *buf, int len, __unused int w, __unused void *v)
++static int pem_pw_cb(char *buf, int len, __always_unused int w, __always_unused void *v)
+ {
+ 	int pwlen;
+ 
+diff --git a/ubifs-utils/fsck.ubifs/check_files.c b/ubifs-utils/fsck.ubifs/check_files.c
+index 615f6bc..21dcf5a 100644
+--- a/ubifs-utils/fsck.ubifs/check_files.c
++++ b/ubifs-utils/fsck.ubifs/check_files.c
+@@ -208,7 +208,7 @@ out:
+ }
+ 
+ static int check_znode(struct ubifs_info *c, struct ubifs_znode *znode,
+-		       __unused void *priv)
++		       __always_unused void *priv)
+ {
+ 	int err;
+ 	const struct ubifs_zbranch *zbr;
+diff --git a/ubifs-utils/fsck.ubifs/fsck.ubifs.c b/ubifs-utils/fsck.ubifs/fsck.ubifs.c
+index 6ca0b57..e8299cc 100644
+--- a/ubifs-utils/fsck.ubifs/fsck.ubifs.c
++++ b/ubifs-utils/fsck.ubifs/fsck.ubifs.c
+@@ -163,7 +163,7 @@ static void exit_callback(void)
+ 		log_out(c, "FSCK success!");
+ }
+ 
+-static void fsck_assert_failed(__unused const struct ubifs_info *c)
++static void fsck_assert_failed(__always_unused const struct ubifs_info *c)
+ {
+ 	exit_code |= FSCK_ERROR;
+ 	exit(exit_code);
+diff --git a/ubifs-utils/fsck.ubifs/rebuild_fs.c b/ubifs-utils/fsck.ubifs/rebuild_fs.c
+index b399b3e..b3ff893 100644
+--- a/ubifs-utils/fsck.ubifs/rebuild_fs.c
++++ b/ubifs-utils/fsck.ubifs/rebuild_fs.c
+@@ -1223,7 +1223,7 @@ out_idx_list:
+ }
+ 
+ static int calculate_lp(struct ubifs_info *c, int index, int *free, int *dirty,
+-			__unused int *is_idx)
++			__always_unused int *is_idx)
+ {
+ 	if (!test_bit(index, FSCK(c)->used_lebs) ||
+ 	    c->gc_lnum == index + c->main_first) {
+diff --git a/ubifs-utils/libubifs/auth.c b/ubifs-utils/libubifs/auth.c
+index fab1dba..9e322f4 100644
+--- a/ubifs-utils/libubifs/auth.c
++++ b/ubifs-utils/libubifs/auth.c
+@@ -15,7 +15,7 @@
+ #include "defs.h"
+ 
+ int ubifs_shash_init(const struct ubifs_info *c,
+-		     __unused struct shash_desc *desc)
++		     __always_unused struct shash_desc *desc)
+ {
+ 	if (ubifs_authenticated(c))
+ 		return hash_digest_init();
+@@ -24,7 +24,7 @@ int ubifs_shash_init(const struct ubifs_info *c,
+ }
+ 
+ int ubifs_shash_update(const struct ubifs_info *c,
+-		       __unused struct shash_desc *desc,
++		       __always_unused struct shash_desc *desc,
+ 		       const void *buf, unsigned int len)
+ {
+ 	int err = 0;
+@@ -39,7 +39,7 @@ int ubifs_shash_update(const struct ubifs_info *c,
+ }
+ 
+ int ubifs_shash_final(const struct ubifs_info *c,
+-		      __unused struct shash_desc *desc, u8 *out)
++		      __always_unused struct shash_desc *desc, u8 *out)
+ {
+ 	return ubifs_authenticated(c) ? hash_digest_final(out) : 0;
+ }
+@@ -63,7 +63,7 @@ struct shash_desc *ubifs_hash_get_desc(const struct ubifs_info *c)
+  *
+  * Returns 0 for success or a negative error code otherwise.
+  */
+-int __ubifs_node_calc_hash(__unused const struct ubifs_info *c,
++int __ubifs_node_calc_hash(__always_unused const struct ubifs_info *c,
+ 			   const void *node, u8 *hash)
+ {
+ 	const struct ubifs_ch *ch = node;
+@@ -169,7 +169,7 @@ int ubifs_init_authentication(struct ubifs_info *c)
+ 	return 0;
+ }
+ 
+-void __ubifs_exit_authentication(__unused struct ubifs_info *c)
++void __ubifs_exit_authentication(__always_unused struct ubifs_info *c)
+ {
+ 	exit_authentication();
+ }
+diff --git a/ubifs-utils/libubifs/budget.c b/ubifs-utils/libubifs/budget.c
+index 5550c9a..7e7d851 100644
+--- a/ubifs-utils/libubifs/budget.c
++++ b/ubifs-utils/libubifs/budget.c
+@@ -198,7 +198,7 @@ long long ubifs_calc_available(const struct ubifs_info *c, int min_idx_lebs)
+  * This function checks whether current user is allowed to use reserved pool.
+  * Returns %1  current user is allowed to use reserved pool and %0 otherwise.
+  */
+-static int can_use_rp(__unused struct ubifs_info *c)
++static int can_use_rp(__always_unused struct ubifs_info *c)
+ {
+ 	/* Fsck can always use reserved pool. */
+ 	return c->program_type == FSCK_PROGRAM_TYPE;
+diff --git a/ubifs-utils/libubifs/commit.c b/ubifs-utils/libubifs/commit.c
+index f3b6113..1a3c2cc 100644
+--- a/ubifs-utils/libubifs/commit.c
++++ b/ubifs-utils/libubifs/commit.c
+@@ -271,7 +271,7 @@ void ubifs_commit_required(struct ubifs_info *c)
+  * This function is called if the journal is full enough to make a commit
+  * worthwhile, so background thread is kicked to start it.
+  */
+-void ubifs_request_bg_commit(__unused struct ubifs_info *c)
++void ubifs_request_bg_commit(__always_unused struct ubifs_info *c)
+ {
+ }
+ 
+diff --git a/ubifs-utils/libubifs/debug.c b/ubifs-utils/libubifs/debug.c
+index 836cbc7..bffa891 100644
+--- a/ubifs-utils/libubifs/debug.c
++++ b/ubifs-utils/libubifs/debug.c
+@@ -824,7 +824,7 @@ void ubifs_dump_znode(const struct ubifs_info *c,
+ 	spin_unlock(&dbg_lock);
+ }
+ 
+-void ubifs_dump_heap(__unused struct ubifs_info *c, struct ubifs_lpt_heap *heap,
++void ubifs_dump_heap(__always_unused struct ubifs_info *c, struct ubifs_lpt_heap *heap,
+ 		     int cat)
+ {
+ 	int i;
+@@ -841,7 +841,7 @@ void ubifs_dump_heap(__unused struct ubifs_info *c, struct ubifs_lpt_heap *heap,
+ 	pr_err("(pid %d) finish dumping heap\n", getpid());
+ }
+ 
+-void ubifs_dump_pnode(__unused struct ubifs_info *c, struct ubifs_pnode *pnode,
++void ubifs_dump_pnode(__always_unused struct ubifs_info *c, struct ubifs_pnode *pnode,
+ 		      struct ubifs_nnode *parent, int iip)
+ {
+ 	int i;
+diff --git a/ubifs-utils/libubifs/debug.h b/ubifs-utils/libubifs/debug.h
+index c4aa59d..b2b66c3 100644
+--- a/ubifs-utils/libubifs/debug.h
++++ b/ubifs-utils/libubifs/debug.h
+@@ -80,7 +80,7 @@ void ubifs_assert_failed(struct ubifs_info *c, const char *expr,
+ /* Additional fsck messages */
+ #define dbg_fsck(fmt, ...) ubifs_dbg_msg("fsck", fmt, ##__VA_ARGS__)
+ 
+-static inline int dbg_is_chk_index(__unused const struct ubifs_info *c)
++static inline int dbg_is_chk_index(__always_unused const struct ubifs_info *c)
+ { return 0; }
+ 
+ /* Dump functions */
+@@ -116,53 +116,53 @@ int dbg_walk_index(struct ubifs_info *c, dbg_leaf_callback leaf_cb,
+ int add_size(struct ubifs_info *c, struct ubifs_znode *znode, void *priv);
+ 
+ /* Checking functions */
+-static inline void dbg_save_space_info(__unused struct ubifs_info *c) {}
+-static inline int dbg_check_space_info(__unused struct ubifs_info *c)
++static inline void dbg_save_space_info(__always_unused struct ubifs_info *c) {}
++static inline int dbg_check_space_info(__always_unused struct ubifs_info *c)
+ { return 0; }
+-static inline int dbg_check_lprops(__unused struct ubifs_info *c) { return 0; }
+-static inline int dbg_old_index_check_init(__unused struct ubifs_info *c,
+-					   __unused struct ubifs_zbranch *zroot)
++static inline int dbg_check_lprops(__always_unused struct ubifs_info *c) { return 0; }
++static inline int dbg_old_index_check_init(__always_unused struct ubifs_info *c,
++					   __always_unused struct ubifs_zbranch *zroot)
+ { return 0; }
+-static inline int dbg_check_old_index(__unused struct ubifs_info *c,
+-				      __unused struct ubifs_zbranch *zroot)
++static inline int dbg_check_old_index(__always_unused struct ubifs_info *c,
++				      __always_unused struct ubifs_zbranch *zroot)
+ { return 0; }
+-static inline int dbg_check_cats(__unused struct ubifs_info *c) { return 0; }
+-static inline int dbg_check_ltab(__unused struct ubifs_info *c) { return 0; }
+-static inline int dbg_chk_lpt_free_spc(__unused struct ubifs_info *c)
++static inline int dbg_check_cats(__always_unused struct ubifs_info *c) { return 0; }
++static inline int dbg_check_ltab(__always_unused struct ubifs_info *c) { return 0; }
++static inline int dbg_chk_lpt_free_spc(__always_unused struct ubifs_info *c)
+ { return 0; }
+-static inline int dbg_chk_lpt_sz(__unused struct ubifs_info *c,
+-				 __unused int action, __unused int len)
++static inline int dbg_chk_lpt_sz(__always_unused struct ubifs_info *c,
++				 __always_unused int action, __always_unused int len)
+ { return 0; }
+-static inline int dbg_check_tnc(__unused struct ubifs_info *c,
+-				__unused int extra) { return 0; }
+-static inline int dbg_check_idx_size(__unused struct ubifs_info *c,
+-				     __unused long long idx_size) { return 0; }
+-static inline int dbg_check_filesystem(__unused struct ubifs_info *c)
++static inline int dbg_check_tnc(__always_unused struct ubifs_info *c,
++				__always_unused int extra) { return 0; }
++static inline int dbg_check_idx_size(__always_unused struct ubifs_info *c,
++				     __always_unused long long idx_size) { return 0; }
++static inline int dbg_check_filesystem(__always_unused struct ubifs_info *c)
+ { return 0; }
+-static inline void dbg_check_heap(__unused struct ubifs_info *c,
+-				  __unused struct ubifs_lpt_heap *heap,
+-				  __unused int cat,
+-				  __unused int add_pos) {}
+-static inline int dbg_check_lpt_nodes(__unused struct ubifs_info *c,
+-				      __unused struct ubifs_cnode *cnode,
+-				      __unused int row,
+-				      __unused int col) { return 0; }
+-static inline int dbg_check_data_nodes_order(__unused struct ubifs_info *c,
+-					     __unused struct list_head *head)
++static inline void dbg_check_heap(__always_unused struct ubifs_info *c,
++				  __always_unused struct ubifs_lpt_heap *heap,
++				  __always_unused int cat,
++				  __always_unused int add_pos) {}
++static inline int dbg_check_lpt_nodes(__always_unused struct ubifs_info *c,
++				      __always_unused struct ubifs_cnode *cnode,
++				      __always_unused int row,
++				      __always_unused int col) { return 0; }
++static inline int dbg_check_data_nodes_order(__always_unused struct ubifs_info *c,
++					     __always_unused struct list_head *head)
+ { return 0; }
+-static inline int dbg_check_nondata_nodes_order(__unused struct ubifs_info *c,
+-						__unused struct list_head *head)
++static inline int dbg_check_nondata_nodes_order(__always_unused struct ubifs_info *c,
++						__always_unused struct list_head *head)
+ { return 0; }
+-static inline int dbg_leb_write(__unused struct ubifs_info *c,
+-				__unused int lnum, __unused const void *buf,
+-				__unused int offs, __unused int len)
++static inline int dbg_leb_write(__always_unused struct ubifs_info *c,
++				__always_unused int lnum, __always_unused const void *buf,
++				__always_unused int offs, __always_unused int len)
+ { return 0; }
+-static inline int dbg_leb_change(__unused struct ubifs_info *c,
+-				 __unused int lnum, __unused const void *buf,
+-				 __unused int len) { return 0; }
+-static inline int dbg_leb_unmap(__unused struct ubifs_info *c,
+-				__unused int lnum) { return 0; }
+-static inline int dbg_leb_map(__unused struct ubifs_info *c, __unused int lnum)
++static inline int dbg_leb_change(__always_unused struct ubifs_info *c,
++				 __always_unused int lnum, __always_unused const void *buf,
++				 __always_unused int len) { return 0; }
++static inline int dbg_leb_unmap(__always_unused struct ubifs_info *c,
++				__always_unused int lnum) { return 0; }
++static inline int dbg_leb_map(__always_unused struct ubifs_info *c, __always_unused int lnum)
+ { return 0; }
+ 
+ extern void print_hex_dump(const char *prefix_str,
+diff --git a/ubifs-utils/libubifs/io.c b/ubifs-utils/libubifs/io.c
+index b6fb331..84293bc 100644
+--- a/ubifs-utils/libubifs/io.c
++++ b/ubifs-utils/libubifs/io.c
+@@ -423,7 +423,7 @@ void ubifs_init_node(struct ubifs_info *c, void *node, int len, int pad)
+ 	}
+ }
+ 
+-void ubifs_crc_node(__unused struct ubifs_info *c, void *node, int len)
++void ubifs_crc_node(__always_unused struct ubifs_info *c, void *node, int len)
+ {
+ 	struct ubifs_ch *ch = node;
+ 	uint32_t crc;
+diff --git a/ubifs-utils/libubifs/key.h b/ubifs-utils/libubifs/key.h
+index 0a35c6b..ec77ff8 100644
+--- a/ubifs-utils/libubifs/key.h
++++ b/ubifs-utils/libubifs/key.h
+@@ -87,7 +87,7 @@ static inline uint32_t key_test_hash(const char *str, int len)
+  * @key: key to initialize
+  * @inum: inode number
+  */
+-static inline void ino_key_init(__unused const struct ubifs_info *c,
++static inline void ino_key_init(__always_unused const struct ubifs_info *c,
+ 				union ubifs_key *key, ino_t inum)
+ {
+ 	key->u32[0] = inum;
+@@ -100,7 +100,7 @@ static inline void ino_key_init(__unused const struct ubifs_info *c,
+  * @k: key to initialize
+  * @inum: inode number
+  */
+-static inline void ino_key_init_flash(__unused const struct ubifs_info *c,
++static inline void ino_key_init_flash(__always_unused const struct ubifs_info *c,
+ 				      void *k, ino_t inum)
+ {
+ 	union ubifs_key *key = k;
+@@ -116,7 +116,7 @@ static inline void ino_key_init_flash(__unused const struct ubifs_info *c,
+  * @key: key to initialize
+  * @inum: inode number
+  */
+-static inline void lowest_ino_key(__unused const struct ubifs_info *c,
++static inline void lowest_ino_key(__always_unused const struct ubifs_info *c,
+ 				  union ubifs_key *key, ino_t inum)
+ {
+ 	key->u32[0] = inum;
+@@ -129,7 +129,7 @@ static inline void lowest_ino_key(__unused const struct ubifs_info *c,
+  * @key: key to initialize
+  * @inum: inode number
+  */
+-static inline void highest_ino_key(__unused const struct ubifs_info *c,
++static inline void highest_ino_key(__always_unused const struct ubifs_info *c,
+ 				   union ubifs_key *key, ino_t inum)
+ {
+ 	key->u32[0] = inum;
+@@ -195,7 +195,7 @@ static inline void xent_key_init(const struct ubifs_info *c,
+  * @key: where to store the lowest key
+  * @inum: host inode number
+  */
+-static inline void lowest_xent_key(__unused const struct ubifs_info *c,
++static inline void lowest_xent_key(__always_unused const struct ubifs_info *c,
+ 				   union ubifs_key *key, ino_t inum)
+ {
+ 	key->u32[0] = inum;
+@@ -239,7 +239,7 @@ static inline void highest_data_key(const struct ubifs_info *c,
+  * Note, UBIFS does not have truncation keys on the media and this function is
+  * only used for purposes of replay.
+  */
+-static inline void trun_key_init(__unused const struct ubifs_info *c,
++static inline void trun_key_init(__always_unused const struct ubifs_info *c,
+ 				 union ubifs_key *key, ino_t inum)
+ {
+ 	key->u32[0] = inum;
+@@ -253,7 +253,7 @@ static inline void trun_key_init(__unused const struct ubifs_info *c,
+  *
+  * This is a helper function which marks a @key object as invalid.
+  */
+-static inline void invalid_key_init(__unused const struct ubifs_info *c,
++static inline void invalid_key_init(__always_unused const struct ubifs_info *c,
+ 				    union ubifs_key *key)
+ {
+ 	key->u32[0] = 0xDEADBEAF;
+@@ -265,7 +265,7 @@ static inline void invalid_key_init(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @key: key to get type of
+  */
+-static inline int key_type(__unused const struct ubifs_info *c,
++static inline int key_type(__always_unused const struct ubifs_info *c,
+ 			   const union ubifs_key *key)
+ {
+ 	return key->u32[1] >> UBIFS_S_KEY_BLOCK_BITS;
+@@ -276,7 +276,7 @@ static inline int key_type(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @k: key to get type of
+  */
+-static inline int key_type_flash(__unused const struct ubifs_info *c,
++static inline int key_type_flash(__always_unused const struct ubifs_info *c,
+ 				 const void *k)
+ {
+ 	const union ubifs_key *key = k;
+@@ -289,7 +289,7 @@ static inline int key_type_flash(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @k: key to fetch inode number from
+  */
+-static inline ino_t key_inum(__unused const struct ubifs_info *c, const void *k)
++static inline ino_t key_inum(__always_unused const struct ubifs_info *c, const void *k)
+ {
+ 	const union ubifs_key *key = k;
+ 
+@@ -301,7 +301,7 @@ static inline ino_t key_inum(__unused const struct ubifs_info *c, const void *k)
+  * @c: UBIFS file-system description object
+  * @k: key to fetch inode number from
+  */
+-static inline ino_t key_inum_flash(__unused const struct ubifs_info *c,
++static inline ino_t key_inum_flash(__always_unused const struct ubifs_info *c,
+ 				   const void *k)
+ {
+ 	const union ubifs_key *key = k;
+@@ -314,7 +314,7 @@ static inline ino_t key_inum_flash(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @key: the key to get hash from
+  */
+-static inline uint32_t key_hash(__unused const struct ubifs_info *c,
++static inline uint32_t key_hash(__always_unused const struct ubifs_info *c,
+ 				const union ubifs_key *key)
+ {
+ 	return key->u32[1] & UBIFS_S_KEY_HASH_MASK;
+@@ -325,7 +325,7 @@ static inline uint32_t key_hash(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @k: the key to get hash from
+  */
+-static inline uint32_t key_hash_flash(__unused const struct ubifs_info *c,
++static inline uint32_t key_hash_flash(__always_unused const struct ubifs_info *c,
+ 				      const void *k)
+ {
+ 	const union ubifs_key *key = k;
+@@ -338,7 +338,7 @@ static inline uint32_t key_hash_flash(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @key: the key to get the block number from
+  */
+-static inline unsigned int key_block(__unused const struct ubifs_info *c,
++static inline unsigned int key_block(__always_unused const struct ubifs_info *c,
+ 				     const union ubifs_key *key)
+ {
+ 	return key->u32[1] & UBIFS_S_KEY_BLOCK_MASK;
+@@ -349,7 +349,7 @@ static inline unsigned int key_block(__unused const struct ubifs_info *c,
+  * @c: UBIFS file-system description object
+  * @k: the key to get the block number from
+  */
+-static inline unsigned int key_block_flash(__unused const struct ubifs_info *c,
++static inline unsigned int key_block_flash(__always_unused const struct ubifs_info *c,
+ 					   const void *k)
+ {
+ 	const union ubifs_key *key = k;
+@@ -363,7 +363,7 @@ static inline unsigned int key_block_flash(__unused const struct ubifs_info *c,
+  * @from: the key to transform
+  * @to: the key to store the result
+  */
+-static inline void key_read(__unused const struct ubifs_info *c,
++static inline void key_read(__always_unused const struct ubifs_info *c,
+ 			    const void *from, union ubifs_key *to)
+ {
+ 	const union ubifs_key *f = from;
+@@ -378,7 +378,7 @@ static inline void key_read(__unused const struct ubifs_info *c,
+  * @from: the key to transform
+  * @to: the key to store the result
+  */
+-static inline void key_write(__unused const struct ubifs_info *c,
++static inline void key_write(__always_unused const struct ubifs_info *c,
+ 			     const union ubifs_key *from, void *to)
+ {
+ 	union ubifs_key *t = to;
+@@ -394,7 +394,7 @@ static inline void key_write(__unused const struct ubifs_info *c,
+  * @from: the key to transform
+  * @to: the key to store the result
+  */
+-static inline void key_write_idx(__unused const struct ubifs_info *c,
++static inline void key_write_idx(__always_unused const struct ubifs_info *c,
+ 				 const union ubifs_key *from, void *to)
+ {
+ 	union ubifs_key *t = to;
+@@ -409,7 +409,7 @@ static inline void key_write_idx(__unused const struct ubifs_info *c,
+  * @from: the key to copy from
+  * @to: the key to copy to
+  */
+-static inline void key_copy(__unused const struct ubifs_info *c,
++static inline void key_copy(__always_unused const struct ubifs_info *c,
+ 			    const union ubifs_key *from, union ubifs_key *to)
+ {
+ 	to->u64[0] = from->u64[0];
+@@ -424,7 +424,7 @@ static inline void key_copy(__unused const struct ubifs_info *c,
+  * This function compares 2 keys and returns %-1 if @key1 is less than
+  * @key2, %0 if the keys are equivalent and %1 if @key1 is greater than @key2.
+  */
+-static inline int keys_cmp(__unused const struct ubifs_info *c,
++static inline int keys_cmp(__always_unused const struct ubifs_info *c,
+ 			   const union ubifs_key *key1,
+ 			   const union ubifs_key *key2)
+ {
+@@ -449,7 +449,7 @@ static inline int keys_cmp(__unused const struct ubifs_info *c,
+  * This function compares 2 keys and returns %1 if @key1 is equal to @key2 and
+  * %0 if not.
+  */
+-static inline int keys_eq(__unused const struct ubifs_info *c,
++static inline int keys_eq(__always_unused const struct ubifs_info *c,
+ 			  const union ubifs_key *key1,
+ 			  const union ubifs_key *key2)
+ {
+diff --git a/ubifs-utils/libubifs/log.c b/ubifs-utils/libubifs/log.c
+index c3dfd98..db3086c 100644
+--- a/ubifs-utils/libubifs/log.c
++++ b/ubifs-utils/libubifs/log.c
+@@ -744,7 +744,7 @@ out_free:
+  * ('c->bud_bytes' is correct). Returns zero in case of success and %-EINVAL in
+  * case of failure.
+  */
+-static int dbg_check_bud_bytes(__unused struct ubifs_info *c)
++static int dbg_check_bud_bytes(__always_unused struct ubifs_info *c)
+ {
+ 	return 0;
+ }
+diff --git a/ubifs-utils/libubifs/lprops.c b/ubifs-utils/libubifs/lprops.c
+index a7a2305..739ae0b 100644
+--- a/ubifs-utils/libubifs/lprops.c
++++ b/ubifs-utils/libubifs/lprops.c
+@@ -53,7 +53,7 @@ static int get_heap_comp_val(struct ubifs_lprops *lprops, int cat)
+  * is either the amount of free space or the amount of dirty space, depending
+  * on the category.
+  */
+-static void move_up_lpt_heap(__unused struct ubifs_info *c,
++static void move_up_lpt_heap(__always_unused struct ubifs_info *c,
+ 			     struct ubifs_lpt_heap *heap,
+ 			     struct ubifs_lprops *lprops, int cat)
+ {
+@@ -91,7 +91,7 @@ static void move_up_lpt_heap(__unused struct ubifs_info *c,
+  * greater.  In the case of LPT's category heaps, the value is either the amount
+  * of free space or the amount of dirty space, depending on the category.
+  */
+-static void adjust_lpt_heap(__unused struct ubifs_info *c,
++static void adjust_lpt_heap(__always_unused struct ubifs_info *c,
+ 			    struct ubifs_lpt_heap *heap,
+ 			    struct ubifs_lprops *lprops, int hpos, int cat)
+ {
+diff --git a/ubifs-utils/libubifs/lpt_commit.c b/ubifs-utils/libubifs/lpt_commit.c
+index 79f7b14..ff23774 100644
+--- a/ubifs-utils/libubifs/lpt_commit.c
++++ b/ubifs-utils/libubifs/lpt_commit.c
+@@ -1027,7 +1027,7 @@ static int get_lpt_node_len(const struct ubifs_info *c, int node_type)
+  * @buf: buffer
+  * @len: length of buffer
+  */
+-static int get_pad_len(const struct ubifs_info *c, __unused uint8_t *buf,
++static int get_pad_len(const struct ubifs_info *c, __always_unused uint8_t *buf,
+ 		       int len)
+ {
+ 	int offs, pad_len;
+@@ -1806,7 +1806,7 @@ void ubifs_dump_lpt_lebs(const struct ubifs_info *c)
+  * Returns zero if lsave has not been populated (this debugging feature is
+  * disabled) an non-zero if lsave has been populated.
+  */
+-static int dbg_populate_lsave(__unused struct ubifs_info *c)
++static int dbg_populate_lsave(__always_unused struct ubifs_info *c)
+ {
+ 	return 0;
+ }
+diff --git a/ubifs-utils/libubifs/master.c b/ubifs-utils/libubifs/master.c
+index 54d2a78..14bd046 100644
+--- a/ubifs-utils/libubifs/master.c
++++ b/ubifs-utils/libubifs/master.c
+@@ -25,7 +25,7 @@
+  * This function compares two UBIFS master nodes. Returns 0 if they are equal
+  * and nonzero if not.
+  */
+-int ubifs_compare_master_node(__unused struct ubifs_info *c, void *m1, void *m2)
++int ubifs_compare_master_node(__always_unused struct ubifs_info *c, void *m1, void *m2)
+ {
+ 	int ret;
+ 	int behind;
+@@ -65,9 +65,9 @@ int ubifs_compare_master_node(__unused struct ubifs_info *c, void *m1, void *m2)
+  *
+  * Returns 0 if the hashes are equal, a negative error code otherwise.
+  */
+-static int mst_node_check_hash(__unused const struct ubifs_info *c,
+-			       __unused const struct ubifs_mst_node *mst,
+-			       __unused const u8 *expected)
++static int mst_node_check_hash(__always_unused const struct ubifs_info *c,
++			       __always_unused const struct ubifs_mst_node *mst,
++			       __always_unused const u8 *expected)
+ {
+ 	// To be implemented
+ 	return 0;
+diff --git a/ubifs-utils/libubifs/misc.h b/ubifs-utils/libubifs/misc.h
+index 1b4404f..5149e10 100644
+--- a/ubifs-utils/libubifs/misc.h
++++ b/ubifs-utils/libubifs/misc.h
+@@ -155,7 +155,7 @@ struct ubifs_branch *ubifs_idx_branch(const struct ubifs_info *c,
+  * @c: the UBIFS file-system description object
+  * @idx: index node
+  */
+-static inline void *ubifs_idx_key(__unused const struct ubifs_info *c,
++static inline void *ubifs_idx_key(__always_unused const struct ubifs_info *c,
+ 				  const struct ubifs_idx_node *idx)
+ {
+ 	return (void *)((struct ubifs_branch *)idx->branches)->key;
+diff --git a/ubifs-utils/libubifs/orphan.c b/ubifs-utils/libubifs/orphan.c
+index baa4db7..5b3be28 100644
+--- a/ubifs-utils/libubifs/orphan.c
++++ b/ubifs-utils/libubifs/orphan.c
+@@ -638,7 +638,7 @@ int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only)
+ 	return err;
+ }
+ 
+-static int dbg_check_orphans(__unused struct ubifs_info *c)
++static int dbg_check_orphans(__always_unused struct ubifs_info *c)
+ {
+ 	return 0;
+ }
+diff --git a/ubifs-utils/libubifs/recovery.c b/ubifs-utils/libubifs/recovery.c
+index 905e164..ceb4dc7 100644
+--- a/ubifs-utils/libubifs/recovery.c
++++ b/ubifs-utils/libubifs/recovery.c
+@@ -1312,7 +1312,7 @@ out:
+  * @c: UBIFS file-system description object
+  * @e: inode size information for recovery
+  */
+-static int inode_fix_size(struct ubifs_info *c, __unused struct size_entry *e)
++static int inode_fix_size(struct ubifs_info *c, __always_unused struct size_entry *e)
+ {
+ 	/* Don't remove entry, keep it in the size tree. */
+ 	/* Remove this assertion after supporting authentication. */
+diff --git a/ubifs-utils/libubifs/replay.c b/ubifs-utils/libubifs/replay.c
+index 9d61133..1ec03d3 100644
+--- a/ubifs-utils/libubifs/replay.c
++++ b/ubifs-utils/libubifs/replay.c
+@@ -593,8 +593,8 @@ static int is_last_bud(struct ubifs_info *c, struct ubifs_bud *bud)
+  * that could be authenticated or a negative error code.
+  */
+ static int authenticate_sleb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
+-			     __unused struct shash_desc *log_hash,
+-			     __unused int is_last)
++			     __always_unused struct shash_desc *log_hash,
++			     __always_unused int is_last)
+ {
+ 	if (!ubifs_authenticated(c))
+ 		return sleb->nodes_cnt;
+diff --git a/ubifs-utils/libubifs/sb.c b/ubifs-utils/libubifs/sb.c
+index 2147280..6cc42dc 100644
+--- a/ubifs-utils/libubifs/sb.c
++++ b/ubifs-utils/libubifs/sb.c
+@@ -197,7 +197,7 @@ static struct ubifs_sb_node *ubifs_read_sb_node(struct ubifs_info *c)
+ 	return sup;
+ }
+ 
+-static int authenticate_sb_node(__unused struct ubifs_info *c,
++static int authenticate_sb_node(__always_unused struct ubifs_info *c,
+ 				const struct ubifs_sb_node *sup)
+ {
+ 	unsigned int sup_flags = le32_to_cpu(sup->flags);
+diff --git a/ubifs-utils/libubifs/ubifs.h b/ubifs-utils/libubifs/ubifs.h
+index 1c7bc7b..47ae1ff 100644
+--- a/ubifs-utils/libubifs/ubifs.h
++++ b/ubifs-utils/libubifs/ubifs.h
+@@ -1361,40 +1361,40 @@ void ubifs_bad_hash(const struct ubifs_info *c, const void *node,
+ 		    const u8 *hash, int lnum, int offs);
+ void __ubifs_exit_authentication(struct ubifs_info *c);
+ #else
+-static inline int ubifs_init_authentication(__unused struct ubifs_info *c)
++static inline int ubifs_init_authentication(__always_unused struct ubifs_info *c)
+ { return 0; }
+-static inline int ubifs_shash_init(__unused const struct ubifs_info *c,
+-				   __unused struct shash_desc *desc)
++static inline int ubifs_shash_init(__always_unused const struct ubifs_info *c,
++				   __always_unused struct shash_desc *desc)
+ { return 0; }
+-static inline int ubifs_shash_update(__unused const struct ubifs_info *c,
+-				     __unused struct shash_desc *desc,
+-				     __unused const void *buf,
+-				     __unused unsigned int len) { return 0; }
+-static inline int ubifs_shash_final(__unused const struct ubifs_info *c,
+-				    __unused struct shash_desc *desc,
+-				    __unused u8 *out) { return 0; }
++static inline int ubifs_shash_update(__always_unused const struct ubifs_info *c,
++				     __always_unused struct shash_desc *desc,
++				     __always_unused const void *buf,
++				     __always_unused unsigned int len) { return 0; }
++static inline int ubifs_shash_final(__always_unused const struct ubifs_info *c,
++				    __always_unused struct shash_desc *desc,
++				    __always_unused u8 *out) { return 0; }
+ static inline struct shash_desc *
+-ubifs_hash_get_desc(__unused const struct ubifs_info *c) { return NULL; }
+-static inline int __ubifs_node_calc_hash(__unused const struct ubifs_info *c,
+-					 __unused const void *buf,
+-					 __unused u8 *hash) { return 0; }
++ubifs_hash_get_desc(__always_unused const struct ubifs_info *c) { return NULL; }
++static inline int __ubifs_node_calc_hash(__always_unused const struct ubifs_info *c,
++					 __always_unused const void *buf,
++					 __always_unused u8 *hash) { return 0; }
+ static inline int
+-ubifs_master_node_calc_hash(__unused const struct ubifs_info *c,
+-			    __unused const void *node, __unused uint8_t *hash)
++ubifs_master_node_calc_hash(__always_unused const struct ubifs_info *c,
++			    __always_unused const void *node, __always_unused uint8_t *hash)
+ { return 0; }
+-static inline int ubifs_sign_superblock_node(__unused struct ubifs_info *c,
+-					     __unused void *node)
++static inline int ubifs_sign_superblock_node(__always_unused struct ubifs_info *c,
++					     __always_unused void *node)
+ { return 0; }
+-static inline void ubifs_bad_hash(__unused const struct ubifs_info *c,
+-				  __unused const void *node,
+-				  __unused const u8 *hash, __unused int lnum,
+-				  __unused int offs) {}
+-static inline void __ubifs_exit_authentication(__unused struct ubifs_info *c) {}
++static inline void ubifs_bad_hash(__always_unused const struct ubifs_info *c,
++				  __always_unused const void *node,
++				  __always_unused const u8 *hash, __always_unused int lnum,
++				  __always_unused int offs) {}
++static inline void __ubifs_exit_authentication(__always_unused struct ubifs_info *c) {}
+ #endif
+ 
+-static inline int ubifs_prepare_auth_node(__unused struct ubifs_info *c,
+-					  __unused void *node,
+-					  __unused struct shash_desc *inhash)
++static inline int ubifs_prepare_auth_node(__always_unused struct ubifs_info *c,
++					  __always_unused void *node,
++					  __always_unused struct shash_desc *inhash)
+ {
+ 	// To be implemented
+ 	return 0;
+@@ -1410,8 +1410,8 @@ ubifs_node_calc_hash(const struct ubifs_info *c, const void *buf, u8 *hash)
+ }
+ 
+ static inline int
+-ubifs_node_check_hash(__unused const struct ubifs_info *c,
+-		      __unused const void *buf, __unused const u8 *expected)
++ubifs_node_check_hash(__always_unused const struct ubifs_info *c,
++		      __always_unused const void *buf, __always_unused const u8 *expected)
+ {
+ 	// To be implemented
+ 	return 0;
+@@ -1427,8 +1427,8 @@ ubifs_node_check_hash(__unused const struct ubifs_info *c,
+  * negative error code otherwise.
+  */
+ static inline int
+-ubifs_check_hash(__unused const struct ubifs_info *c,
+-		 __unused const u8 *expected, __unused const u8 *got)
++ubifs_check_hash(__always_unused const struct ubifs_info *c,
++		 __always_unused const u8 *expected, __always_unused const u8 *got)
+ {
+ 	// To be implemented
+ 	return 0;
+@@ -1444,8 +1444,8 @@ ubifs_check_hash(__unused const struct ubifs_info *c,
+  * negative error code otherwise.
+  */
+ static inline int
+-ubifs_check_hmac(__unused const struct ubifs_info *c,
+-		 __unused const u8 *expected, __unused const u8 *got)
++ubifs_check_hmac(__always_unused const struct ubifs_info *c,
++		 __always_unused const u8 *expected, __always_unused const u8 *got)
+ {
+ 	// To be implemented
+ 	return 0;
+@@ -1481,17 +1481,17 @@ ubifs_copy_hash(const struct ubifs_info *c, const u8 *from, u8 *to)
+ }
+ 
+ static inline int
+-ubifs_node_insert_hmac(__unused const struct ubifs_info *c, __unused void *buf,
+-		       __unused int len, __unused int ofs_hmac)
++ubifs_node_insert_hmac(__always_unused const struct ubifs_info *c, __always_unused void *buf,
++		       __always_unused int len, __always_unused int ofs_hmac)
+ {
+ 	// To be implemented
+ 	return 0;
+ }
+ 
+ static inline int
+-ubifs_node_verify_hmac(__unused const struct ubifs_info *c,
+-		       __unused const void *buf, __unused int len,
+-		       __unused int ofs_hmac)
++ubifs_node_verify_hmac(__always_unused const struct ubifs_info *c,
++		       __always_unused const void *buf, __always_unused int len,
++		       __always_unused int ofs_hmac)
+ {
+ 	// To be implemented
+ 	return 0;
+@@ -1506,23 +1506,23 @@ ubifs_node_verify_hmac(__unused const struct ubifs_info *c,
+  * authentication is enabled.
+  */
+ static inline int
+-ubifs_auth_node_sz(__unused const struct ubifs_info *c)
++ubifs_auth_node_sz(__always_unused const struct ubifs_info *c)
+ {
+ 	// To be implemented
+ 	return 0;
+ }
+ 
+ static inline bool
+-ubifs_hmac_zero(__unused struct ubifs_info *c, __unused const u8 *hmac)
++ubifs_hmac_zero(__always_unused struct ubifs_info *c, __always_unused const u8 *hmac)
+ {
+ 	// To be implemented
+ 	return true;
+ }
+ 
+ static inline int
+-ubifs_shash_copy_state(__unused const struct ubifs_info *c,
+-		       __unused struct shash_desc *src,
+-		       __unused struct shash_desc *target)
++ubifs_shash_copy_state(__always_unused const struct ubifs_info *c,
++		       __always_unused struct shash_desc *src,
++		       __always_unused struct shash_desc *target)
+ {
+ 	// To be implemented
+ 	return 0;
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
