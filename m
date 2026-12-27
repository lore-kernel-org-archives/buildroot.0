Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB60606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b2CIw4uj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3DEE40534;
	Sun, 27 Dec 2026 23:32:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HOTXpyEdduXj; Sun, 27 Dec 2026 23:32:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E65384054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798414351;
	b=Jb5kVmM4HUDPpQ4eFn8KcmQu/mjJIxLH0DiuKJJAtXB+e/+8Kk6UwI20u43HCBNI8+fn
	 eVbj+xWcCr2o+/ak0Yvi3ib6GgjKC14QSb3C7RyHf7l6kGjmty1+0MkRlJ9F+JKMkY9aQ
	 CGv1I8KplLX0xvnux1JEI+uSp2mwQqx4yQr0UEm9t+9r1mUMiUo2zjCSIfmXvyy5WnvKz
	 HgOueN/7mMhEDpoB68TI7M2OghbXNKVbWTHWI+JSBtEhDBVHgkE16rPsgyfcKAjsvssyq
	 lP0YsHBiGnN1tA3GHjQIQUs6ZeLsyc4AjTPBblwrIjMQOax57VHI8kYAntcWSjIDTYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798414351;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iXvJel8tlc3LCgL8DGX0VaXWDBB7ZNy8ZJm/5lbav3g=;
	b=E5+PkxecHgeIO/iI3BVAlI/kR5IuXVxDXbYS864DfrA9ybkyNQTdQDjr9GSJVpVmeZdt
	 YQwxSB0OPtB7W68yqnoOJk2oTN2X6MkSlTzp95IooTMryg5xM9uI8OZiCDqCQb/7eTcNF
	 VSJS7750rF525OeBYpmWktsuvos+kbUTgvx+cpOIqGYRf8gNtdi19LYjIsrGtBIJxdqQO
	 81wJdK+a5P7fziJnqJmYBulX5jNUwvW9QExAYGhKCk7avaWYfPc+H3YYltdtTtKSm26l/
	 CLbLUbMUDO/bBm6/Dg4Zbm/zGYITFKkAmr4iu2U3S51smEwBwnysUP6w7CZN48CUDZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798414351;
	bh=iXvJel8tlc3LCgL8DGX0VaXWDBB7ZNy8ZJm/5lbav3g=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=b2CIw4ujZKORX32U94v8lvRSRgBB5oTgootn7NcvMNseH1kB9mjseY1WzLaIiOD/9
	 9O3Qnz7aqCzue0CNQCe/o4yLO0wF+IgDfKo8IJ+xmya+BNlb+3lb78H5nWQwecD3L0
	 lEiAy563v6KK4mcCsvn2xiqNIvtencZwMJJnfwn7jGNv1k+t8IE798MBJMhCpEAPwJ
	 zsKvNAmZbBOAHrLmeCblIXJB3v8O44WirA7TwEOr1nXA9SdxNyP6/e6Tb5bsox3poY
	 ZfJLD9fhOsxtusDiobqfiwMfNaUnL+LITDYrzNs8GkIK4OwzaJp4U1lvfuIHjzfM2q
	 h5u01eZGIOSkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E65384054A;
	Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F0D767AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D6D4A4054A
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QtcwSYgA4YdT for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:32:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B173D40534
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B173D40534
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:27 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso668920766b.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:32:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798414346; x=1799019146;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EDpH9HFBBnc0zteBZ1ZQJpwRsT4sKbF6z6D3Id6CBzQ=;
 b=jaji1SDYEzWq9n5QS1U5O4JcpFB8Blyacu16Z+G2Gkac50n7IWcET4YRjDe3IMPJsK
 xiKAL6pvbWTvAYzzLq5J0Z29EbdXA2OKCDgIp2nMM4GrswWKKw6DokGH2WSylyKs9Mtq
 jn7iNHAqmW7lzuFJCYtXig+PXrO72duEuqGwTDdjEsKEDEpUyl0nqXZFvvdVOt9BB0+/
 MHk2zgH65q6rBrsQT8oKAMKo0/SsdDn1LFwzw/RA6hAI8JYE+v4hoE3jH8dMdsfa89f1
 7D8It3Kfowd/RFLBQflBR40GrGmyIoBlbYa8flB3MJKnax2RDd9z3+ctxggMYbI0rk/g
 524w==
X-Gm-Message-State: AB4q+uGwDWKeO9Bi62M12f+UieXPw6RBSg9uLGrvFq3BF5PrN7/0tiQN
 hOjfpsKs+XO5kRxekmpbeTbJU7KA2q/IhEIuY/s8yYdjFJ+o0XLdM11KTlWZBA==
X-Gm-Gg: AZFdTZfm0VdSZkz+IlLgNJVlCNkbjuF7wUJesuxy213REp/lWap2hkgHlfpvnK2nlMm
 VLtk2bcTUm9sULFIu1IIbX8lr4UpvoaKcBQs02u7YkbVsFZn09muF31YC2t34LFv4z09f0Jt6eM
 z8nXzg/vv95Tk1jTkggIEoa9ggYIvYIPs7FCMc6ZPxO6VBFdqBvRFENOQIsBDryFE4LPfK4aoYS
 +4S831fZI7AeFC3p4r+c8za7axaShD/ziq+kwSJ/Xb6OlhxsEB1j2aeiJbTpaLZyzrtrP+QWQ1X
 q9IfUBMEOet3oNfoWSfVrLmGFsXWMVPVwtRmZb9unkxExRdUBvzhzdw5PgviRRazAujYWrHFWlg
 kpUnwef9yJF2LRcKZR2WPNUvm30IknZaxMjc4H9fmjUVszJQpJ9kAP4LA2ND13iSrjnituIAHUS
 SocwZEw6rKsYQdFrbEzQFMIH5P1bbtpaVQ7Nmre2M59Le3ezwFtfrnV6MxQkqvbOd9yrPuR25Vz
 49yF+MpJE7Y00CpQVBsRej676soU1LqK/Ep+1tFuM7FuNIjs3tr9c+8+TJC6QzGAl//LStk6ctR
 M44ABL/9efrZC0Ot0CmqiibwmwxNMsszmxf113+H04mPtSF5kVkkhp1TRwswqPmYBoC7gqSj7Kt
 aZ7uGSkK3GUky/E0DImatMud97/KRcBwHJRJN3hoRs28a1G5D9H4=
X-Received: by 2002:a17:906:4788:b0:c52:7251:15ed with SMTP id
 a640c23a62f3a-c59ea8278d2mr1133583366b.32.1798414345306; 
 Sun, 27 Dec 2026 15:32:25 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5a59f87ed8sm57627866b.32.2026.12.27.15.32.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 15:32:24 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 00:32:22 +0100
Message-Id: <20261227233224.2520263-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/3] package/uftrace: fix build with musl and
 GCC >= 14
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
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport the upstream commits that replace basename() with
uftrace_basename(), as musl 1.2.5 no longer declares basename() in
<string.h>.

Affects 2024.05 and later, including all maintenance branches.

Fixes:
https://autobuild.buildroot.org/results/791c3b45b9c6184c6fc6183c8040486792fa75a3

Fixes: f7f03445cf320adbbc41270a806b38c911d3454a ("package/musl: bump to version 1.2.5")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - new patch: backport the uftrace_basename() commits to 0.14, so
    that the maintenance branches don't need the bump (suggested by
    Thomas)

 ...unt-Move-uftrace_basename-to-utils.h.patch |  71 ++++++++
 ...nt-Use-uftrace_basename-consistently.patch | 164 +++++++++++++++++
 ...ls-Use-uftrace_basename-consistently.patch | 169 ++++++++++++++++++
 ...ce-Use-uftrace_basename-consistently.patch | 134 ++++++++++++++
 4 files changed, 538 insertions(+)
 create mode 100644 package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
 create mode 100644 package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
 create mode 100644 package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
 create mode 100644 package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch

diff --git a/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch b/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
new file mode 100644
index 0000000000..153d3e65bf
--- /dev/null
+++ b/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
@@ -0,0 +1,71 @@
+From 205bfef0791abf0f7eb70474d0a55aac6a03ac11 Mon Sep 17 00:00:00 2001
+From: Namhyung Kim <namhyung@gmail.com>
+Date: Tue, 9 Apr 2024 22:47:04 -0700
+Subject: [PATCH] mcount: Move uftrace_basename() to utils.h
+
+It'll be used instead of the library version due to the confusing
+POSIX/GNU differences.  We'd like to keep the GNU behavior but
+supporting both glibc and musl can be complicated.
+
+Signed-off-by: Namhyung Kim <namhyung@gmail.com>
+Upstream: https://github.com/namhyung/uftrace/commit/1376a5fc5cf0db7c33f5422b62323c8df83365e9
+[Yegor: backport to 0.14]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ libmcount/internal.h | 1 -
+ libmcount/wrap.c     | 7 -------
+ utils/utils.h        | 8 ++++++++
+ 3 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/libmcount/internal.h b/libmcount/internal.h
+index d1d6a13a..b63949d1 100644
+--- a/libmcount/internal.h
++++ b/libmcount/internal.h
+@@ -409,7 +409,6 @@ extern struct uftrace_mmap *new_map(const char *path, uint64_t start, uint64_t e
+ extern void record_proc_maps(char *dirname, const char *sess_id, struct uftrace_sym_info *sinfo);
+ extern void mcount_rstack_inject_return(struct mcount_thread_data *mtdp,
+ 					unsigned long *frame_pointer, unsigned long addr);
+-extern const char *uftrace_basename(const char *pathname);
+ 
+ #ifndef DISABLE_MCOUNT_FILTER
+ extern void save_argument(struct mcount_thread_data *mtdp, struct mcount_ret_stack *rstack,
+diff --git a/libmcount/wrap.c b/libmcount/wrap.c
+index fd05655b..fa8d2f70 100644
+--- a/libmcount/wrap.c
++++ b/libmcount/wrap.c
+@@ -23,13 +23,6 @@ struct dlopen_base_data {
+ 	uint64_t timestamp;
+ };
+ 
+-const char *uftrace_basename(const char *pathname)
+-{
+-	const char *p = strrchr(pathname, '/');
+-
+-	return p ? p + 1 : pathname;
+-}
+-
+ static void send_dlopen_msg(struct mcount_thread_data *mtdp, const char *sess_id,
+ 			    uint64_t timestamp, uint64_t base_addr, const char *libname)
+ {
+diff --git a/utils/utils.h b/utils/utils.h
+index 393def81..39c9522f 100644
+--- a/utils/utils.h
++++ b/utils/utils.h
+@@ -400,6 +400,14 @@ struct uftrace_data;
+ char *get_event_name(struct uftrace_data *handle, unsigned evt_id);
+ char *absolute_dirname(const char *path, char *resolved_path);
+ 
++/* Do not modify the input path (unlike in POSIX version) */
++static inline const char *uftrace_basename(const char *pathname)
++{
++	const char *p = strrchr(pathname, '/');
++
++	return p ? p + 1 : pathname;
++}
++
+ char *uftrace_strerror(int errnum, char *buf, size_t buflen);
+ 
+ void stacktrace(void);
+-- 
+2.34.1
+
diff --git a/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch b/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
new file mode 100644
index 0000000000..5764ef398e
--- /dev/null
+++ b/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
@@ -0,0 +1,164 @@
+From 0a7b9c88cd06b5e8f01a9e4c151f403a897d4b2c Mon Sep 17 00:00:00 2001
+From: Namhyung Kim <namhyung@gmail.com>
+Date: Tue, 9 Apr 2024 22:55:47 -0700
+Subject: [PATCH] mcount: Use uftrace_basename() consistently
+
+It should use the uftrace_basename() to remove the confusion.  Also
+change the second argument of parse_pattern_list() to have const
+qualifier in order to avoid the compiler warning.
+
+Signed-off-by: Namhyung Kim <namhyung@gmail.com>
+Upstream: https://github.com/namhyung/uftrace/commit/97e15da8231fcb06426eb07d9ed77004c2f8b8b1
+[Yegor: backport to 0.14]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ arch/aarch64/mcount-dynamic.c |  2 +-
+ arch/i386/mcount-dynamic.c    |  2 +-
+ arch/x86_64/mcount-dynamic.c  |  2 +-
+ libmcount/dynamic.c           | 15 ++++++++-------
+ libmcount/mcount.c            |  2 +-
+ libmcount/plthook.c           |  4 ++--
+ 6 files changed, 14 insertions(+), 13 deletions(-)
+
+diff --git a/arch/aarch64/mcount-dynamic.c b/arch/aarch64/mcount-dynamic.c
+index a9e2fbfe..1d68ffc2 100644
+--- a/arch/aarch64/mcount-dynamic.c
++++ b/arch/aarch64/mcount-dynamic.c
+@@ -161,7 +161,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
+ 	}
+ 
+ out:
+-	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
++	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
+ 	       mdi_type_names[mdi->type]);
+ 
+ 	elf_finish(&elf);
+diff --git a/arch/i386/mcount-dynamic.c b/arch/i386/mcount-dynamic.c
+index 96bac34c..2fdc05bb 100644
+--- a/arch/i386/mcount-dynamic.c
++++ b/arch/i386/mcount-dynamic.c
+@@ -90,7 +90,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
+ 	}
+ 
+ out:
+-	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
++	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
+ 	       mdi_type_names[mdi->type]);
+ }
+ 
+diff --git a/arch/x86_64/mcount-dynamic.c b/arch/x86_64/mcount-dynamic.c
+index a1464228..916205c0 100644
+--- a/arch/x86_64/mcount-dynamic.c
++++ b/arch/x86_64/mcount-dynamic.c
+@@ -241,7 +241,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
+ 	}
+ 
+ out:
+-	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
++	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
+ 	       mdi_type_names[mdi->type]);
+ 
+ 	elf_finish(&elf);
+diff --git a/libmcount/dynamic.c b/libmcount/dynamic.c
+index c9c058eb..2e7c7bff 100644
+--- a/libmcount/dynamic.c
++++ b/libmcount/dynamic.c
+@@ -365,7 +365,7 @@ static bool match_pattern_module(char *pathname)
+ {
+ 	struct patt_list *pl;
+ 	bool ret = false;
+-	char *libname = basename(pathname);
++	const char *libname = uftrace_basename(pathname);
+ 	char *soname = get_soname(pathname);
+ 
+ 	list_for_each_entry(pl, &patterns, list) {
+@@ -388,7 +388,7 @@ static bool match_pattern_list(struct uftrace_mmap *map, char *soname, char *sym
+ {
+ 	struct patt_list *pl;
+ 	bool ret = false;
+-	char *libname = basename(map->libname);
++	const char *libname = uftrace_basename(map->libname);
+ 
+ 	list_for_each_entry(pl, &patterns, list) {
+ 		int len = strlen(pl->module);
+@@ -404,7 +404,8 @@ static bool match_pattern_list(struct uftrace_mmap *map, char *soname, char *sym
+ 	return ret;
+ }
+ 
+-static void parse_pattern_list(char *patch_funcs, char *def_mod, enum uftrace_pattern_type ptype)
++static void parse_pattern_list(char *patch_funcs, const char *def_mod,
++			       enum uftrace_pattern_type ptype)
+ {
+ 	struct strv funcs = STRV_INIT;
+ 	char *name;
+@@ -598,12 +599,12 @@ static int do_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
+ 			     enum uftrace_pattern_type ptype)
+ {
+ 	struct uftrace_mmap *map;
+-	char *def_mod;
++	const char *def_mod;
+ 
+ 	if (patch_funcs == NULL)
+ 		return 0;
+ 
+-	def_mod = basename(sinfo->exec_map->libname);
++	def_mod = uftrace_basename(sinfo->exec_map->libname);
+ 	parse_pattern_list(patch_funcs, def_mod, ptype);
+ 
+ 	for_each_map(sinfo, map) {
+@@ -619,7 +620,7 @@ static int do_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
+ 
+ 	if (stats.failed + stats.skipped + stats.nomatch == 0) {
+ 		pr_dbg("patched all (%d) functions in '%s'\n", stats.total,
+-		       basename(sinfo->filename));
++		       uftrace_basename(sinfo->filename));
+ 	}
+ 
+ 	return 0;
+@@ -673,7 +674,7 @@ int mcount_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
+ 		int success = stats.total - stats.failed - stats.skipped;
+ 		int r, q;
+ 
+-		pr_dbg("dynamic patch stats for '%s'\n", basename(sinfo->filename));
++		pr_dbg("dynamic patch stats for '%s'\n", uftrace_basename(sinfo->filename));
+ 		pr_dbg("   total: %8d\n", stats.total);
+ 		q = calc_percent(success, stats.total, &r);
+ 		pr_dbg(" patched: %8d (%2d.%02d%%)\n", success, q, r);
+diff --git a/libmcount/mcount.c b/libmcount/mcount.c
+index 6347fab3..e1a895d1 100644
+--- a/libmcount/mcount.c
++++ b/libmcount/mcount.c
+@@ -756,7 +756,7 @@ static void mcount_init_file(void)
+ 
+ 	send_session_msg(&mtd, mcount_session_name());
+ 	pr_dbg("new session started: %.*s: %s\n", SESSION_ID_LEN, mcount_session_name(),
+-	       basename(mcount_exename));
++	       uftrace_basename(mcount_exename));
+ 
+ 	sigemptyset(&sa.sa_mask);
+ 	sigaction(SIGABRT, &sa, &old_sigact[0]);
+diff --git a/libmcount/plthook.c b/libmcount/plthook.c
+index 53dd7a4d..0564a0ea 100644
+--- a/libmcount/plthook.c
++++ b/libmcount/plthook.c
+@@ -242,7 +242,7 @@ static int find_got(struct uftrace_elf_data *elf, struct uftrace_elf_iter *iter,
+ 	pd->base_addr = offset;
+ 	pd->plt_addr = plt_addr;
+ 
+-	pr_dbg2("\"%s\" is loaded at %#lx\n", basename(pd->mod_name), pd->base_addr);
++	pr_dbg2("\"%s\" is loaded at %#lx\n", uftrace_basename(pd->mod_name), pd->base_addr);
+ 
+ 	memset(&pd->dsymtab, 0, sizeof(pd->dsymtab));
+ 	/* do not demangle symbol names since it might call dlsym() */
+@@ -500,7 +500,7 @@ static int setup_mod_plthook_data(struct dl_phdr_info *info, size_t sz, void *ar
+ 	}
+ 
+ 	for (k = 0; k < ARRAY_SIZE(skip_libs); k++) {
+-		if (!fnmatch(skip_libs[k], basename(exename), 0))
++		if (!fnmatch(skip_libs[k], uftrace_basename(exename), 0))
+ 			return 0;
+ 	}
+ 
+-- 
+2.34.1
+
diff --git a/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch b/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
new file mode 100644
index 0000000000..b6980d8c0f
--- /dev/null
+++ b/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
@@ -0,0 +1,169 @@
+From c5479ae6416b8c53cd568ac506ae4b0846473114 Mon Sep 17 00:00:00 2001
+From: Namhyung Kim <namhyung@gmail.com>
+Date: Tue, 9 Apr 2024 23:04:33 -0700
+Subject: [PATCH] utils: Use uftrace_basename() consistently
+
+It should be straight-forward to replace basename(3) with
+uftrace_basename().
+
+Signed-off-by: Namhyung Kim <namhyung@gmail.com>
+Upstream: https://github.com/namhyung/uftrace/commit/f1acd94067b9b31afa27044bb3d4e937ea58beb3
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ utils/argspec.c       | 2 +-
+ utils/data-file.c     | 2 +-
+ utils/debug.c         | 2 +-
+ utils/dwarf.c         | 8 ++++----
+ utils/script-python.c | 2 +-
+ utils/session.c       | 4 ++--
+ utils/symbol.c        | 6 +++---
+ 7 files changed, 13 insertions(+), 13 deletions(-)
+
+diff --git a/utils/argspec.c b/utils/argspec.c
+index f382e549..2835a0ba 100644
+--- a/utils/argspec.c
++++ b/utils/argspec.c
+@@ -23,7 +23,7 @@ static int check_so_cb(struct dl_phdr_info *info, size_t size, void *data)
+ 	const char *soname = data;
+ 	int so_used = 0;
+ 
+-	if (!strncmp(basename(info->dlpi_name), soname, strlen(soname)))
++	if (!strncmp(uftrace_basename(info->dlpi_name), soname, strlen(soname)))
+ 		so_used = 1;
+ 
+ 	return so_used;
+diff --git a/utils/data-file.c b/utils/data-file.c
+index cf456bec..3e16e710 100644
+--- a/utils/data-file.c
++++ b/utils/data-file.c
+@@ -710,7 +710,7 @@ TEST_CASE(data_basic)
+ 
+ 	TEST_EQ(t->tid, 10);
+ 	TEST_EQ(t->tid, t->pid);
+-	TEST_STREQ(t->comm, basename(opts.exename));
++	TEST_STREQ(t->comm, uftrace_basename(opts.exename));
+ 
+ 	close_data_file(&opts, &handle);
+ 
+diff --git a/utils/debug.c b/utils/debug.c
+index bbf526fe..d38a81f9 100644
+--- a/utils/debug.c
++++ b/utils/debug.c
+@@ -118,7 +118,7 @@ static bool check_busybox(const char *pager)
+ check:
+ 	path = realpath(pager, NULL);
+ 	if (path) {
+-		ret = !strncmp("busybox", basename(path), 7);
++		ret = !strncmp("busybox", uftrace_basename(path), 7);
+ 		free(path);
+ 	}
+ 
+diff --git a/utils/dwarf.c b/utils/dwarf.c
+index a4b2c9b9..4492cd1a 100644
+--- a/utils/dwarf.c
++++ b/utils/dwarf.c
+@@ -469,7 +469,7 @@ static char *make_enum_name(Dwarf_Die *die)
+ 
+ 	off = dwarf_cuoffset(die);
+ 
+-	xasprintf(&enum_name, "_%s_%lx", basename(cu_name), off);
++	xasprintf(&enum_name, "_%s_%lx", uftrace_basename(cu_name), off);
+ 
+ 	/* replace forbidden characters */
+ 	tmp = enum_name;
+@@ -1879,7 +1879,7 @@ static FILE *create_debug_file(const char *dirname, const char *filename, char *
+ 	FILE *fp;
+ 	char *tmp;
+ 
+-	xasprintf(&tmp, "%s/%s.dbg", dirname, basename(filename));
++	xasprintf(&tmp, "%s/%s.dbg", dirname, uftrace_basename(filename));
+ 	if (match_debug_file(tmp, filename, build_id)) {
+ 		free(tmp);
+ 		return NULL;
+@@ -2022,7 +2022,7 @@ static void save_debug_entries(struct uftrace_dbg_info *dinfo, const char *dirna
+ 			save_debug_file(fp, 'R', entry->spec, 0);
+ 	}
+ 
+-	close_debug_file(fp, dirname, basename(filename), build_id);
++	close_debug_file(fp, dirname, uftrace_basename(filename), build_id);
+ }
+ 
+ void save_debug_info(struct uftrace_sym_info *sinfo, const char *dirname)
+@@ -2049,7 +2049,7 @@ static int load_debug_file(struct uftrace_dbg_info *dinfo, struct uftrace_symtab
+ 	char *func = NULL;
+ 	uint64_t offset = 0;
+ 
+-	xasprintf(&pathname, "%s/%s.dbg", dirname, basename(filename));
++	xasprintf(&pathname, "%s/%s.dbg", dirname, uftrace_basename(filename));
+ 
+ 	if (!match_debug_file(pathname, filename, build_id)) {
+ 		char *newfile;
+diff --git a/utils/script-python.c b/utils/script-python.c
+index d301caa9..260efb6e 100644
+--- a/utils/script-python.c
++++ b/utils/script-python.c
+@@ -231,7 +231,7 @@ static int set_python_path(char *py_pathname)
+ static int import_python_module(char *py_pathname)
+ {
+ 	PyObject *pName;
+-	char *py_basename = xstrdup(basename(py_pathname));
++	char *py_basename = xstrdup(uftrace_basename(py_pathname));
+ 
+ 	remove_py_suffix(py_basename);
+ 
+diff --git a/utils/session.c b/utils/session.c
+index 2d57dcac..abfc5b44 100644
+--- a/utils/session.c
++++ b/utils/session.c
+@@ -251,7 +251,7 @@ void create_session(struct uftrace_session_link *sessions, struct uftrace_msg_se
+ 
+ 	t = find_task(sessions, s->tid);
+ 	if (t) {
+-		strncpy(t->comm, basename(exename), sizeof(t->comm));
++		strncpy(t->comm, uftrace_basename(exename), sizeof(t->comm));
+ 		t->comm[sizeof(t->comm) - 1] = '\0';
+ 	}
+ 
+@@ -555,7 +555,7 @@ void create_task(struct uftrace_session_link *sessions, struct uftrace_msg_task
+ 
+ 	if (s != NULL) {
+ 		add_session_ref(t, s, msg->time);
+-		strncpy(t->comm, basename(s->exename), sizeof(t->comm));
++		strncpy(t->comm, uftrace_basename(s->exename), sizeof(t->comm));
+ 		t->comm[sizeof(t->comm) - 1] = '\0';
+ 	}
+ 
+diff --git a/utils/symbol.c b/utils/symbol.c
+index 3705c825..34ba29e8 100644
+--- a/utils/symbol.c
++++ b/utils/symbol.c
+@@ -1064,7 +1064,7 @@ static void load_module_symbol(struct uftrace_sym_info *sinfo, struct uftrace_mo
+ 		char buf[PATH_MAX];
+ 		char build_id[BUILD_ID_STR_SIZE];
+ 
+-		xasprintf(&symfile, "%s/%s.sym", sinfo->symdir, basename(m->name));
++		xasprintf(&symfile, "%s/%s.sym", sinfo->symdir, uftrace_basename(m->name));
+ 		if (access(symfile, F_OK) == 0) {
+ 			if (check_symbol_file(symfile, buf, sizeof(buf), build_id,
+ 					      sizeof(build_id)) > 0 &&
+@@ -1172,7 +1172,7 @@ void load_module_symtabs(struct uftrace_sym_info *sinfo)
+ 	}
+ 
+ 	for_each_map(sinfo, map) {
+-		const char *libname = basename(map->libname);
++		const char *libname = uftrace_basename(map->libname);
+ 		bool skip = false;
+ 
+ 		for (k = 0; k < ARRAY_SIZE(skip_libs); k++) {
+@@ -1336,7 +1336,7 @@ void save_module_symtabs(const char *dirname)
+ 	while (n != NULL) {
+ 		mod = rb_entry(n, typeof(*mod), node);
+ 
+-		xasprintf(&symfile, "%s/%s.sym", dirname, basename(mod->name));
++		xasprintf(&symfile, "%s/%s.sym", dirname, uftrace_basename(mod->name));
+ 
+ 		read_build_id(mod->name, build_id, sizeof(build_id));
+ 		save_module_symbol_file(&mod->symtab, mod->name, build_id, symfile, 0);
+-- 
+2.34.1
+
diff --git a/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch b/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch
new file mode 100644
index 0000000000..c84b6bd7c1
--- /dev/null
+++ b/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch
@@ -0,0 +1,134 @@
+From e1dfe2691c6958fe29534a0eb3cd4c6edce3290b Mon Sep 17 00:00:00 2001
+From: Namhyung Kim <namhyung@gmail.com>
+Date: Tue, 9 Apr 2024 23:13:57 -0700
+Subject: [PATCH] uftrace: Use uftrace_basename() consistently
+
+It needs to update some places to have const char *.  But name of a
+graph node should be kept as char * because it needs to be freed later.
+
+Signed-off-by: Namhyung Kim <namhyung@gmail.com>
+Upstream: https://github.com/namhyung/uftrace/commit/e37be987fb8bc4fe67e17fba8d1268ad5e88ff64
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ cmds/dump.c   | 5 +++--
+ cmds/graph.c  | 2 +-
+ cmds/record.c | 3 ++-
+ cmds/replay.c | 8 ++++----
+ cmds/tui.c    | 4 ++--
+ 5 files changed, 12 insertions(+), 10 deletions(-)
+
+diff --git a/cmds/dump.c b/cmds/dump.c
+index d7faaa85..c389ddd8 100644
+--- a/cmds/dump.c
++++ b/cmds/dump.c
+@@ -1176,7 +1176,8 @@ static struct uftrace_graph graphviz_graph = {
+ static void dump_graphviz_header(struct uftrace_dump_ops *ops, struct uftrace_data *handle,
+ 				 struct uftrace_opts *opts)
+ {
+-	char *exename = basename(handle->info.exename);
++	char *exename = (char *)uftrace_basename(handle->info.exename);
++
+ 	graphviz_graph.root.name = exename;
+ 	pr_out("# version\":\"uftrace %s\"\n", UFTRACE_VERSION);
+ 
+@@ -1308,7 +1309,7 @@ static void dump_mermaid_header(struct uftrace_dump_ops *ops, struct uftrace_dat
+ 				struct uftrace_opts *opts)
+ {
+ 	graph_init_callbacks(NULL, NULL, NULL, ops);
+-	mermaid_graph.root.name = basename(handle->info.exename);
++	mermaid_graph.root.name = (char *)uftrace_basename(handle->info.exename);
+ 
+ 	pr_out("<html>\n");
+ 	pr_out("<body>\n");
+diff --git a/cmds/graph.c b/cmds/graph.c
+index c10519ff..4d4d0f18 100644
+--- a/cmds/graph.c
++++ b/cmds/graph.c
+@@ -214,7 +214,7 @@ static int create_graph(struct uftrace_session *sess, void *func)
+ 
+ 	pr_dbg("create graph for session %.*s (%s)\n", SESSION_ID_LEN, sess->sid, sess->exename);
+ 
+-	graph->func = xstrdup(full_graph ? basename(sess->exename) : func);
++	graph->func = xstrdup(full_graph ? uftrace_basename(sess->exename) : func);
+ 	INIT_LIST_HEAD(&graph->bt_list);
+ 
+ 	graph_init(&graph->ug, sess);
+diff --git a/cmds/record.c b/cmds/record.c
+index 3c9f10a8..4328b9ea 100644
+--- a/cmds/record.c
++++ b/cmds/record.c
+@@ -2002,7 +2002,8 @@ static void copy_data_files(struct uftrace_opts *opts, const char *ext)
+ 	glob(path, GLOB_NOSORT, NULL, &g);
+ 
+ 	for (i = 0; i < g.gl_pathc; i++) {
+-		snprintf(path, sizeof(path), "%s/%s", opts->dirname, basename(g.gl_pathv[i]));
++		snprintf(path, sizeof(path), "%s/%s", opts->dirname,
++			 uftrace_basename(g.gl_pathv[i]));
+ 		copy_file(g.gl_pathv[i], path);
+ 	}
+ 
+diff --git a/cmds/replay.c b/cmds/replay.c
+index c0ec58f4..d649f43e 100644
+--- a/cmds/replay.c
++++ b/cmds/replay.c
+@@ -98,7 +98,7 @@ static void print_module(struct field_data *fd)
+ 	uint64_t timestamp = task->timestamp;
+ 	struct uftrace_session *s;
+ 	struct uftrace_mmap *map;
+-	char *modname = "[unknown]";
++	const char *modname = "[unknown]";
+ 
+ 	/* for EVENT or LOST record */
+ 	if (fstack == NULL) {
+@@ -112,7 +112,7 @@ static void print_module(struct field_data *fd)
+ 		if (map == MAP_KERNEL)
+ 			modname = "[kernel]";
+ 		else if (map)
+-			modname = basename(map->libname);
++			modname = uftrace_basename(map->libname);
+ 		else if (is_sched_event(fstack->addr))
+ 			modname = "[event]";
+ 	}
+@@ -719,7 +719,7 @@ static int print_graph_rstack(struct uftrace_data *handle, struct uftrace_task_r
+ 	enum uftrace_argspec_string_bits str_mode = 0;
+ 	char *symname = NULL;
+ 	char args[1024];
+-	char *libname = "";
++	const char *libname = "";
+ 	struct uftrace_mmap *map = NULL;
+ 	struct uftrace_dbg_loc *loc = NULL;
+ 	char *str_loc = NULL;
+@@ -753,7 +753,7 @@ static int print_graph_rstack(struct uftrace_data *handle, struct uftrace_task_r
+ 		if (s != NULL) {
+ 			map = find_symbol_map(&s->sym_info, symname);
+ 			if (map != NULL)
+-				libname = basename(map->libname);
++				libname = uftrace_basename(map->libname);
+ 		}
+ 	}
+ 
+diff --git a/cmds/tui.c b/cmds/tui.c
+index 5389dd0c..9268baa8 100644
+--- a/cmds/tui.c
++++ b/cmds/tui.c
+@@ -732,7 +732,7 @@ static struct tui_graph *tui_graph_init(struct uftrace_opts *opts)
+ 	list_for_each_entry(graph, &tui_graph_list, list) {
+ 		/* top (root) is an artificial node, fill the info */
+ 		top = &graph->ug.root;
+-		top->name = basename(graph->ug.sess->exename);
++		top->name = (char *)uftrace_basename(graph->ug.sess->exename);
+ 		top->nr_calls = 1;
+ 
+ 		list_for_each_entry(node, &graph->ug.root.head, list) {
+@@ -1871,7 +1871,7 @@ static void win_display_session(struct tui_window *win, void *node)
+ 		curr_sess = partial_graph.ug.sess;
+ 		get_current_graph(node, &count);
+ 		print_buf(" %c  %s #%d: %s", s == curr_sess ? 'G' : ' ', "call Graph for session",
+-			  count, basename(s->exename));
++			  count, uftrace_basename(s->exename));
+ 		break;
+ 	}
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
