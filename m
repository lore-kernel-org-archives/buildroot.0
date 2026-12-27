Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ECB606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ORUpPGSx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC6984054A;
	Sun, 27 Dec 2026 23:32:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NTy5UVYRWe47; Sun, 27 Dec 2026 23:32:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3C97540563
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798414353;
	b=KWXDIGMVOLH0O9b4iGC1CjlGqTCvjXHm4B4SH6KoS+2xU8LPDgIc6tDaYErVJFJJsKl3
	 Glj+Ae13w4AND7P+Gi4tmzm6KrPiYiX8e4BUeuIT6oA1Pvtrz8KGs1O1mro7ORPRpnQ38
	 ncBn/y9JtfJ38QA9dPsWJGrR6X0S9BeKB4WxQCso+KE8ms8XUSWRWkbPdIJ0/S9AuHaju
	 2ImoHGuESOgZtKFFr8wao2lL2QsnjoKRzAtHvJROoqGxjqBMF8CoPiw9zAq7Oy1cy34WA
	 kJnS3kj2PKeyzd71Nw6TWwcuZtAY65FaGdZmUOMT5Ie8RGHKZT2P5cms54aq4LIp7kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798414353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ns5gv1GbFyP466gO44OwN9DLzTAIBT84bs+uAg5auC8=;
	b=gqFFX7cVApQxHi8Q91pHWiuX3k62nngqVRGGtfwjbq7+ITDHPHljlWTuYKWiK5e0OBLb
	 ugBW0qKf8eqOV038BtOAB7M0HWQ/fS5aCST3avUYmfChTKbag0VmdDFOhhJT36jgDS4UF
	 GFd/ZWC0NPZR+ZqG7DD0JRcs1+GtFhu5CLUVhbpz/LmqxncIMCO0ytU8GvJP1hE/kN3PV
	 eydCjxOFa4mx9dlp5dF0O5l2zNCBNJXRmSCrV68b0/xf56pXr4l2XE4AcmmG/6RG/zK3Y
	 GrX0pGvjgI7IBCFoBHKOHYpDesG+gCyA7FtryrXgFbHX66kPnSvFb2UOcr+KOuKK1Ww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798414353;
	bh=ns5gv1GbFyP466gO44OwN9DLzTAIBT84bs+uAg5auC8=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=ORUpPGSxLaig/XOb4yiW0fe893YLSQwNNse99jlnZAtIjmEmmTE0KGg88VnpVCmWW
	 HhAKATiU5LvHpHfL3YI66UlhpsbsMhwn9huguIIRecV/MtJNw7O2YA5ljcXxKxRRfj
	 8z4FEdpUq8d1CqoR6EfuviToosISrSbNy256chQCgTuxz2curfkrrYNQqoE2U43HY5
	 48EHZUHKc+lE6ytABeezEWccczvgYqChg32vETnYLZRbvXv5qb3N1dGLVdU6cpvWs9
	 YlLGi0lnog1C6DvFV67LFh6hcuCSUAhgT5J7UL3Zx07HbwI2X1+MAa0ekXdMprMRqy
	 YC+lDVmjse70g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C97540563;
	Sun, 27 Dec 2026 23:32:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79D247AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 774908084B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 867NZLVthpsi for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:32:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7FF4680848
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FF4680848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:28 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c566b9e2899so774199466b.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:32:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798414346; x=1799019146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZNVteu/Hadm90MerFPKLgjdJacSa/fSc5pPXR1aBusg=;
 b=B6X+Yw88yAN8xyCwD0YSkOdPRco/FUGbsjNqlLb5RTDLpv0/eTyqJIcvAU21IRhgWL
 MUh9Ilt8cusfMTYt7AWoAJhUpJW+g9GCdkjwO7i6f3dRTPyIlhNC46Lruiwl+n9yqxrM
 onc2YHhPl42WDhL4NmOrZfNOX8cWEyUtjVrvZ8fj9bbJp+1XtAJ7cgFGAAFDiwQ8/i/B
 KofWzifaaO6A8lmP4+N/dALgukfIozDZf0M9BNlk9qNTdGbNaLtU4VUcmk1FVUTvGxBL
 bcjfbnKKFFAKiOv+MD4ZiSkj7cCEHnMbzCcfhNlo8AyS2kc9px0WVcewXJgqAwG0HH9d
 lfgQ==
X-Gm-Message-State: AB4q+uFIvPR459f2uStVXeyXfVl0KNbCFh7MQn0gIdgQl0aQyqmXIuGg
 BCU2jiiji+A6ler1R4kEHEdlKNdt+ue48NE+8pSBVLjWUFbdB1Bb7r1Xbo0AfQ==
X-Gm-Gg: AZFdTZeuVzsDKNpdD2EZwoKopZWHLNfC/FX0ruv6NVjIjoIIYqlSe7ex8ApSq50rdVI
 eSdpOtf0VZ9f36uWRIbOdx1A1e2VlnQpB7pBKEQsI3PwXmFZyr9Qa9UMfN2OtxOb00eUgAJb6In
 X4Jsi1zMKeENgPitBPJ5xeoQLf21+J+tY7vWuhaqYbUJirb/pT3yu5m8hHLA/i/ustRO4AG40l6
 yWokr1rZQatiLvLaAVT1/nv6LicD06PU13ts9/hpYBboB3KolkYLA6wMQdkulEP384HLj/ID62M
 LQBGjp8qpR3ZZRDtKK2U/2e5/sbYtJZPbXO+nH5pt5peQzoWrtF+lC078uFF1kynwfHzkfEe5cK
 0ua26VxZcxSXCe3GpTNTU22azWWQMBWN1G0Jc6AhMS8JtktUhNYhf2oKvgJRqk+SrZ3RGNkecAL
 iCn5LO653193ji8KR6ckkAy7EuYFj5251IAztvWl7hPg+PZqAgJUxoBJT7YrYeJXKDOwWW6rz8v
 whVurh0jI3cAGFcUSVSbijmVcIBQJoSpqqAs8TfaG+1LN4C6bt4iIOGIGav+SOv7NcbChA/zCIf
 zyx31uMDQ4wAMBfFlaYhzORrSvtz3JddhCobkeo/NMsl+KuI4UKSZMlWN6cPgbXuqcmLJ8MaCg0
 wyu8CYm7rAm91DF/Bw+hbA6r4bpbzeQ==
X-Received: by 2002:a17:907:608a:b0:c59:8c12:1ccc with SMTP id
 a640c23a62f3a-c59ea82c386mr1106034466b.36.1798414346017; 
 Sun, 27 Dec 2026 15:32:26 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5a59f87ed8sm57627866b.32.2026.12.27.15.32.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 15:32:25 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 00:32:23 +0100
Message-Id: <20261227233224.2520263-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261227233224.2520263-1-yegorslists@googlemail.com>
References: <20261227233224.2520263-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/3] package/uftrace: bump to version 0.20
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/namhyung/uftrace/releases/tag/v0.20

- Drop the basename patches, which are part of 0.16.
- Drop the ADDR_NO_RANDOMIZE patch: the upstream pull request was
  closed, and uClibc-ng now defines ADDR_NO_RANDOMIZE in
  <sys/personality.h>.
- Disable the new optional libunwind, libtraceevent and liblzma
  support, which configure would otherwise detect automatically.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - the build fix is now done by the previous patch, also drop its
    patches

 ...place-ADDR_NO_RANDOMIZE-by-its-value.patch |  34 ----
 ...unt-Move-uftrace_basename-to-utils.h.patch |  71 --------
 ...nt-Use-uftrace_basename-consistently.patch | 164 -----------------
 ...ls-Use-uftrace_basename-consistently.patch | 169 ------------------
 ...ce-Use-uftrace_basename-consistently.patch | 134 --------------
 package/uftrace/uftrace.hash                  |   2 +-
 package/uftrace/uftrace.mk                    |   7 +-
 7 files changed, 6 insertions(+), 575 deletions(-)
 delete mode 100644 package/uftrace/0001-cmds-records-replace-ADDR_NO_RANDOMIZE-by-its-value.patch
 delete mode 100644 package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
 delete mode 100644 package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
 delete mode 100644 package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
 delete mode 100644 package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch

diff --git a/package/uftrace/0001-cmds-records-replace-ADDR_NO_RANDOMIZE-by-its-value.patch b/package/uftrace/0001-cmds-records-replace-ADDR_NO_RANDOMIZE-by-its-value.patch
deleted file mode 100644
index 2855be0d9e..0000000000
--- a/package/uftrace/0001-cmds-records-replace-ADDR_NO_RANDOMIZE-by-its-value.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From dc0a75b1679debbc3712b262e5127e90961f92db Mon Sep 17 00:00:00 2001
-From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
-Date: Fri, 23 Apr 2021 22:57:56 +0200
-Subject: [PATCH] cmds/records: replace ADDR_NO_RANDOMIZE by its value
-
-uClibc-ng lacks the definition of ADDR_NO_RANDOMIZE, causing a build
-failure. A patch was submitted to upstream uClibc-ng to address this
-issue, but in the mean time, use an hardcoded value.
-
-Using a #ifdef ... #endif test doesn't work as this value is defined
-through an enum in glibc.
-
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
-Upstream: https://github.com/namhyung/uftrace/pull/1389
----
- cmds/record.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cmds/record.c b/cmds/record.c
-index e750f053..fc4eaed4 100644
---- a/cmds/record.c
-+++ b/cmds/record.c
-@@ -2110,7 +2110,7 @@ int do_child_exec(int ready, struct opts *opts,
- 
- 	if (opts->no_randomize_addr) {
- 		/* disable ASLR (Address Space Layout Randomization) */
--		if (personality(ADDR_NO_RANDOMIZE) < 0)
-+		if (personality(0x0040000 /* ADDR_NO_RANDOMIZE */) < 0)
- 			pr_dbg("disabling ASLR failed\n");
- 	}
- 
--- 
-2.30.2
-
diff --git a/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch b/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
deleted file mode 100644
index 153d3e65bf..0000000000
--- a/package/uftrace/0002-mcount-Move-uftrace_basename-to-utils.h.patch
+++ /dev/null
@@ -1,71 +0,0 @@
-From 205bfef0791abf0f7eb70474d0a55aac6a03ac11 Mon Sep 17 00:00:00 2001
-From: Namhyung Kim <namhyung@gmail.com>
-Date: Tue, 9 Apr 2024 22:47:04 -0700
-Subject: [PATCH] mcount: Move uftrace_basename() to utils.h
-
-It'll be used instead of the library version due to the confusing
-POSIX/GNU differences.  We'd like to keep the GNU behavior but
-supporting both glibc and musl can be complicated.
-
-Signed-off-by: Namhyung Kim <namhyung@gmail.com>
-Upstream: https://github.com/namhyung/uftrace/commit/1376a5fc5cf0db7c33f5422b62323c8df83365e9
-[Yegor: backport to 0.14]
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- libmcount/internal.h | 1 -
- libmcount/wrap.c     | 7 -------
- utils/utils.h        | 8 ++++++++
- 3 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/libmcount/internal.h b/libmcount/internal.h
-index d1d6a13a..b63949d1 100644
---- a/libmcount/internal.h
-+++ b/libmcount/internal.h
-@@ -409,7 +409,6 @@ extern struct uftrace_mmap *new_map(const char *path, uint64_t start, uint64_t e
- extern void record_proc_maps(char *dirname, const char *sess_id, struct uftrace_sym_info *sinfo);
- extern void mcount_rstack_inject_return(struct mcount_thread_data *mtdp,
- 					unsigned long *frame_pointer, unsigned long addr);
--extern const char *uftrace_basename(const char *pathname);
- 
- #ifndef DISABLE_MCOUNT_FILTER
- extern void save_argument(struct mcount_thread_data *mtdp, struct mcount_ret_stack *rstack,
-diff --git a/libmcount/wrap.c b/libmcount/wrap.c
-index fd05655b..fa8d2f70 100644
---- a/libmcount/wrap.c
-+++ b/libmcount/wrap.c
-@@ -23,13 +23,6 @@ struct dlopen_base_data {
- 	uint64_t timestamp;
- };
- 
--const char *uftrace_basename(const char *pathname)
--{
--	const char *p = strrchr(pathname, '/');
--
--	return p ? p + 1 : pathname;
--}
--
- static void send_dlopen_msg(struct mcount_thread_data *mtdp, const char *sess_id,
- 			    uint64_t timestamp, uint64_t base_addr, const char *libname)
- {
-diff --git a/utils/utils.h b/utils/utils.h
-index 393def81..39c9522f 100644
---- a/utils/utils.h
-+++ b/utils/utils.h
-@@ -400,6 +400,14 @@ struct uftrace_data;
- char *get_event_name(struct uftrace_data *handle, unsigned evt_id);
- char *absolute_dirname(const char *path, char *resolved_path);
- 
-+/* Do not modify the input path (unlike in POSIX version) */
-+static inline const char *uftrace_basename(const char *pathname)
-+{
-+	const char *p = strrchr(pathname, '/');
-+
-+	return p ? p + 1 : pathname;
-+}
-+
- char *uftrace_strerror(int errnum, char *buf, size_t buflen);
- 
- void stacktrace(void);
--- 
-2.34.1
-
diff --git a/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch b/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
deleted file mode 100644
index 5764ef398e..0000000000
--- a/package/uftrace/0003-mcount-Use-uftrace_basename-consistently.patch
+++ /dev/null
@@ -1,164 +0,0 @@
-From 0a7b9c88cd06b5e8f01a9e4c151f403a897d4b2c Mon Sep 17 00:00:00 2001
-From: Namhyung Kim <namhyung@gmail.com>
-Date: Tue, 9 Apr 2024 22:55:47 -0700
-Subject: [PATCH] mcount: Use uftrace_basename() consistently
-
-It should use the uftrace_basename() to remove the confusion.  Also
-change the second argument of parse_pattern_list() to have const
-qualifier in order to avoid the compiler warning.
-
-Signed-off-by: Namhyung Kim <namhyung@gmail.com>
-Upstream: https://github.com/namhyung/uftrace/commit/97e15da8231fcb06426eb07d9ed77004c2f8b8b1
-[Yegor: backport to 0.14]
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- arch/aarch64/mcount-dynamic.c |  2 +-
- arch/i386/mcount-dynamic.c    |  2 +-
- arch/x86_64/mcount-dynamic.c  |  2 +-
- libmcount/dynamic.c           | 15 ++++++++-------
- libmcount/mcount.c            |  2 +-
- libmcount/plthook.c           |  4 ++--
- 6 files changed, 14 insertions(+), 13 deletions(-)
-
-diff --git a/arch/aarch64/mcount-dynamic.c b/arch/aarch64/mcount-dynamic.c
-index a9e2fbfe..1d68ffc2 100644
---- a/arch/aarch64/mcount-dynamic.c
-+++ b/arch/aarch64/mcount-dynamic.c
-@@ -161,7 +161,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
- 	}
- 
- out:
--	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
-+	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
- 	       mdi_type_names[mdi->type]);
- 
- 	elf_finish(&elf);
-diff --git a/arch/i386/mcount-dynamic.c b/arch/i386/mcount-dynamic.c
-index 96bac34c..2fdc05bb 100644
---- a/arch/i386/mcount-dynamic.c
-+++ b/arch/i386/mcount-dynamic.c
-@@ -90,7 +90,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
- 	}
- 
- out:
--	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
-+	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
- 	       mdi_type_names[mdi->type]);
- }
- 
-diff --git a/arch/x86_64/mcount-dynamic.c b/arch/x86_64/mcount-dynamic.c
-index a1464228..916205c0 100644
---- a/arch/x86_64/mcount-dynamic.c
-+++ b/arch/x86_64/mcount-dynamic.c
-@@ -241,7 +241,7 @@ void mcount_arch_find_module(struct mcount_dynamic_info *mdi, struct uftrace_sym
- 	}
- 
- out:
--	pr_dbg("dynamic patch type: %s: %d (%s)\n", basename(mdi->map->libname), mdi->type,
-+	pr_dbg("dynamic patch type: %s: %d (%s)\n", uftrace_basename(mdi->map->libname), mdi->type,
- 	       mdi_type_names[mdi->type]);
- 
- 	elf_finish(&elf);
-diff --git a/libmcount/dynamic.c b/libmcount/dynamic.c
-index c9c058eb..2e7c7bff 100644
---- a/libmcount/dynamic.c
-+++ b/libmcount/dynamic.c
-@@ -365,7 +365,7 @@ static bool match_pattern_module(char *pathname)
- {
- 	struct patt_list *pl;
- 	bool ret = false;
--	char *libname = basename(pathname);
-+	const char *libname = uftrace_basename(pathname);
- 	char *soname = get_soname(pathname);
- 
- 	list_for_each_entry(pl, &patterns, list) {
-@@ -388,7 +388,7 @@ static bool match_pattern_list(struct uftrace_mmap *map, char *soname, char *sym
- {
- 	struct patt_list *pl;
- 	bool ret = false;
--	char *libname = basename(map->libname);
-+	const char *libname = uftrace_basename(map->libname);
- 
- 	list_for_each_entry(pl, &patterns, list) {
- 		int len = strlen(pl->module);
-@@ -404,7 +404,8 @@ static bool match_pattern_list(struct uftrace_mmap *map, char *soname, char *sym
- 	return ret;
- }
- 
--static void parse_pattern_list(char *patch_funcs, char *def_mod, enum uftrace_pattern_type ptype)
-+static void parse_pattern_list(char *patch_funcs, const char *def_mod,
-+			       enum uftrace_pattern_type ptype)
- {
- 	struct strv funcs = STRV_INIT;
- 	char *name;
-@@ -598,12 +599,12 @@ static int do_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
- 			     enum uftrace_pattern_type ptype)
- {
- 	struct uftrace_mmap *map;
--	char *def_mod;
-+	const char *def_mod;
- 
- 	if (patch_funcs == NULL)
- 		return 0;
- 
--	def_mod = basename(sinfo->exec_map->libname);
-+	def_mod = uftrace_basename(sinfo->exec_map->libname);
- 	parse_pattern_list(patch_funcs, def_mod, ptype);
- 
- 	for_each_map(sinfo, map) {
-@@ -619,7 +620,7 @@ static int do_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
- 
- 	if (stats.failed + stats.skipped + stats.nomatch == 0) {
- 		pr_dbg("patched all (%d) functions in '%s'\n", stats.total,
--		       basename(sinfo->filename));
-+		       uftrace_basename(sinfo->filename));
- 	}
- 
- 	return 0;
-@@ -673,7 +674,7 @@ int mcount_dynamic_update(struct uftrace_sym_info *sinfo, char *patch_funcs,
- 		int success = stats.total - stats.failed - stats.skipped;
- 		int r, q;
- 
--		pr_dbg("dynamic patch stats for '%s'\n", basename(sinfo->filename));
-+		pr_dbg("dynamic patch stats for '%s'\n", uftrace_basename(sinfo->filename));
- 		pr_dbg("   total: %8d\n", stats.total);
- 		q = calc_percent(success, stats.total, &r);
- 		pr_dbg(" patched: %8d (%2d.%02d%%)\n", success, q, r);
-diff --git a/libmcount/mcount.c b/libmcount/mcount.c
-index 6347fab3..e1a895d1 100644
---- a/libmcount/mcount.c
-+++ b/libmcount/mcount.c
-@@ -756,7 +756,7 @@ static void mcount_init_file(void)
- 
- 	send_session_msg(&mtd, mcount_session_name());
- 	pr_dbg("new session started: %.*s: %s\n", SESSION_ID_LEN, mcount_session_name(),
--	       basename(mcount_exename));
-+	       uftrace_basename(mcount_exename));
- 
- 	sigemptyset(&sa.sa_mask);
- 	sigaction(SIGABRT, &sa, &old_sigact[0]);
-diff --git a/libmcount/plthook.c b/libmcount/plthook.c
-index 53dd7a4d..0564a0ea 100644
---- a/libmcount/plthook.c
-+++ b/libmcount/plthook.c
-@@ -242,7 +242,7 @@ static int find_got(struct uftrace_elf_data *elf, struct uftrace_elf_iter *iter,
- 	pd->base_addr = offset;
- 	pd->plt_addr = plt_addr;
- 
--	pr_dbg2("\"%s\" is loaded at %#lx\n", basename(pd->mod_name), pd->base_addr);
-+	pr_dbg2("\"%s\" is loaded at %#lx\n", uftrace_basename(pd->mod_name), pd->base_addr);
- 
- 	memset(&pd->dsymtab, 0, sizeof(pd->dsymtab));
- 	/* do not demangle symbol names since it might call dlsym() */
-@@ -500,7 +500,7 @@ static int setup_mod_plthook_data(struct dl_phdr_info *info, size_t sz, void *ar
- 	}
- 
- 	for (k = 0; k < ARRAY_SIZE(skip_libs); k++) {
--		if (!fnmatch(skip_libs[k], basename(exename), 0))
-+		if (!fnmatch(skip_libs[k], uftrace_basename(exename), 0))
- 			return 0;
- 	}
- 
--- 
-2.34.1
-
diff --git a/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch b/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
deleted file mode 100644
index b6980d8c0f..0000000000
--- a/package/uftrace/0004-utils-Use-uftrace_basename-consistently.patch
+++ /dev/null
@@ -1,169 +0,0 @@
-From c5479ae6416b8c53cd568ac506ae4b0846473114 Mon Sep 17 00:00:00 2001
-From: Namhyung Kim <namhyung@gmail.com>
-Date: Tue, 9 Apr 2024 23:04:33 -0700
-Subject: [PATCH] utils: Use uftrace_basename() consistently
-
-It should be straight-forward to replace basename(3) with
-uftrace_basename().
-
-Signed-off-by: Namhyung Kim <namhyung@gmail.com>
-Upstream: https://github.com/namhyung/uftrace/commit/f1acd94067b9b31afa27044bb3d4e937ea58beb3
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- utils/argspec.c       | 2 +-
- utils/data-file.c     | 2 +-
- utils/debug.c         | 2 +-
- utils/dwarf.c         | 8 ++++----
- utils/script-python.c | 2 +-
- utils/session.c       | 4 ++--
- utils/symbol.c        | 6 +++---
- 7 files changed, 13 insertions(+), 13 deletions(-)
-
-diff --git a/utils/argspec.c b/utils/argspec.c
-index f382e549..2835a0ba 100644
---- a/utils/argspec.c
-+++ b/utils/argspec.c
-@@ -23,7 +23,7 @@ static int check_so_cb(struct dl_phdr_info *info, size_t size, void *data)
- 	const char *soname = data;
- 	int so_used = 0;
- 
--	if (!strncmp(basename(info->dlpi_name), soname, strlen(soname)))
-+	if (!strncmp(uftrace_basename(info->dlpi_name), soname, strlen(soname)))
- 		so_used = 1;
- 
- 	return so_used;
-diff --git a/utils/data-file.c b/utils/data-file.c
-index cf456bec..3e16e710 100644
---- a/utils/data-file.c
-+++ b/utils/data-file.c
-@@ -710,7 +710,7 @@ TEST_CASE(data_basic)
- 
- 	TEST_EQ(t->tid, 10);
- 	TEST_EQ(t->tid, t->pid);
--	TEST_STREQ(t->comm, basename(opts.exename));
-+	TEST_STREQ(t->comm, uftrace_basename(opts.exename));
- 
- 	close_data_file(&opts, &handle);
- 
-diff --git a/utils/debug.c b/utils/debug.c
-index bbf526fe..d38a81f9 100644
---- a/utils/debug.c
-+++ b/utils/debug.c
-@@ -118,7 +118,7 @@ static bool check_busybox(const char *pager)
- check:
- 	path = realpath(pager, NULL);
- 	if (path) {
--		ret = !strncmp("busybox", basename(path), 7);
-+		ret = !strncmp("busybox", uftrace_basename(path), 7);
- 		free(path);
- 	}
- 
-diff --git a/utils/dwarf.c b/utils/dwarf.c
-index a4b2c9b9..4492cd1a 100644
---- a/utils/dwarf.c
-+++ b/utils/dwarf.c
-@@ -469,7 +469,7 @@ static char *make_enum_name(Dwarf_Die *die)
- 
- 	off = dwarf_cuoffset(die);
- 
--	xasprintf(&enum_name, "_%s_%lx", basename(cu_name), off);
-+	xasprintf(&enum_name, "_%s_%lx", uftrace_basename(cu_name), off);
- 
- 	/* replace forbidden characters */
- 	tmp = enum_name;
-@@ -1879,7 +1879,7 @@ static FILE *create_debug_file(const char *dirname, const char *filename, char *
- 	FILE *fp;
- 	char *tmp;
- 
--	xasprintf(&tmp, "%s/%s.dbg", dirname, basename(filename));
-+	xasprintf(&tmp, "%s/%s.dbg", dirname, uftrace_basename(filename));
- 	if (match_debug_file(tmp, filename, build_id)) {
- 		free(tmp);
- 		return NULL;
-@@ -2022,7 +2022,7 @@ static void save_debug_entries(struct uftrace_dbg_info *dinfo, const char *dirna
- 			save_debug_file(fp, 'R', entry->spec, 0);
- 	}
- 
--	close_debug_file(fp, dirname, basename(filename), build_id);
-+	close_debug_file(fp, dirname, uftrace_basename(filename), build_id);
- }
- 
- void save_debug_info(struct uftrace_sym_info *sinfo, const char *dirname)
-@@ -2049,7 +2049,7 @@ static int load_debug_file(struct uftrace_dbg_info *dinfo, struct uftrace_symtab
- 	char *func = NULL;
- 	uint64_t offset = 0;
- 
--	xasprintf(&pathname, "%s/%s.dbg", dirname, basename(filename));
-+	xasprintf(&pathname, "%s/%s.dbg", dirname, uftrace_basename(filename));
- 
- 	if (!match_debug_file(pathname, filename, build_id)) {
- 		char *newfile;
-diff --git a/utils/script-python.c b/utils/script-python.c
-index d301caa9..260efb6e 100644
---- a/utils/script-python.c
-+++ b/utils/script-python.c
-@@ -231,7 +231,7 @@ static int set_python_path(char *py_pathname)
- static int import_python_module(char *py_pathname)
- {
- 	PyObject *pName;
--	char *py_basename = xstrdup(basename(py_pathname));
-+	char *py_basename = xstrdup(uftrace_basename(py_pathname));
- 
- 	remove_py_suffix(py_basename);
- 
-diff --git a/utils/session.c b/utils/session.c
-index 2d57dcac..abfc5b44 100644
---- a/utils/session.c
-+++ b/utils/session.c
-@@ -251,7 +251,7 @@ void create_session(struct uftrace_session_link *sessions, struct uftrace_msg_se
- 
- 	t = find_task(sessions, s->tid);
- 	if (t) {
--		strncpy(t->comm, basename(exename), sizeof(t->comm));
-+		strncpy(t->comm, uftrace_basename(exename), sizeof(t->comm));
- 		t->comm[sizeof(t->comm) - 1] = '\0';
- 	}
- 
-@@ -555,7 +555,7 @@ void create_task(struct uftrace_session_link *sessions, struct uftrace_msg_task
- 
- 	if (s != NULL) {
- 		add_session_ref(t, s, msg->time);
--		strncpy(t->comm, basename(s->exename), sizeof(t->comm));
-+		strncpy(t->comm, uftrace_basename(s->exename), sizeof(t->comm));
- 		t->comm[sizeof(t->comm) - 1] = '\0';
- 	}
- 
-diff --git a/utils/symbol.c b/utils/symbol.c
-index 3705c825..34ba29e8 100644
---- a/utils/symbol.c
-+++ b/utils/symbol.c
-@@ -1064,7 +1064,7 @@ static void load_module_symbol(struct uftrace_sym_info *sinfo, struct uftrace_mo
- 		char buf[PATH_MAX];
- 		char build_id[BUILD_ID_STR_SIZE];
- 
--		xasprintf(&symfile, "%s/%s.sym", sinfo->symdir, basename(m->name));
-+		xasprintf(&symfile, "%s/%s.sym", sinfo->symdir, uftrace_basename(m->name));
- 		if (access(symfile, F_OK) == 0) {
- 			if (check_symbol_file(symfile, buf, sizeof(buf), build_id,
- 					      sizeof(build_id)) > 0 &&
-@@ -1172,7 +1172,7 @@ void load_module_symtabs(struct uftrace_sym_info *sinfo)
- 	}
- 
- 	for_each_map(sinfo, map) {
--		const char *libname = basename(map->libname);
-+		const char *libname = uftrace_basename(map->libname);
- 		bool skip = false;
- 
- 		for (k = 0; k < ARRAY_SIZE(skip_libs); k++) {
-@@ -1336,7 +1336,7 @@ void save_module_symtabs(const char *dirname)
- 	while (n != NULL) {
- 		mod = rb_entry(n, typeof(*mod), node);
- 
--		xasprintf(&symfile, "%s/%s.sym", dirname, basename(mod->name));
-+		xasprintf(&symfile, "%s/%s.sym", dirname, uftrace_basename(mod->name));
- 
- 		read_build_id(mod->name, build_id, sizeof(build_id));
- 		save_module_symbol_file(&mod->symtab, mod->name, build_id, symfile, 0);
--- 
-2.34.1
-
diff --git a/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch b/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch
deleted file mode 100644
index c84b6bd7c1..0000000000
--- a/package/uftrace/0005-uftrace-Use-uftrace_basename-consistently.patch
+++ /dev/null
@@ -1,134 +0,0 @@
-From e1dfe2691c6958fe29534a0eb3cd4c6edce3290b Mon Sep 17 00:00:00 2001
-From: Namhyung Kim <namhyung@gmail.com>
-Date: Tue, 9 Apr 2024 23:13:57 -0700
-Subject: [PATCH] uftrace: Use uftrace_basename() consistently
-
-It needs to update some places to have const char *.  But name of a
-graph node should be kept as char * because it needs to be freed later.
-
-Signed-off-by: Namhyung Kim <namhyung@gmail.com>
-Upstream: https://github.com/namhyung/uftrace/commit/e37be987fb8bc4fe67e17fba8d1268ad5e88ff64
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- cmds/dump.c   | 5 +++--
- cmds/graph.c  | 2 +-
- cmds/record.c | 3 ++-
- cmds/replay.c | 8 ++++----
- cmds/tui.c    | 4 ++--
- 5 files changed, 12 insertions(+), 10 deletions(-)
-
-diff --git a/cmds/dump.c b/cmds/dump.c
-index d7faaa85..c389ddd8 100644
---- a/cmds/dump.c
-+++ b/cmds/dump.c
-@@ -1176,7 +1176,8 @@ static struct uftrace_graph graphviz_graph = {
- static void dump_graphviz_header(struct uftrace_dump_ops *ops, struct uftrace_data *handle,
- 				 struct uftrace_opts *opts)
- {
--	char *exename = basename(handle->info.exename);
-+	char *exename = (char *)uftrace_basename(handle->info.exename);
-+
- 	graphviz_graph.root.name = exename;
- 	pr_out("# version\":\"uftrace %s\"\n", UFTRACE_VERSION);
- 
-@@ -1308,7 +1309,7 @@ static void dump_mermaid_header(struct uftrace_dump_ops *ops, struct uftrace_dat
- 				struct uftrace_opts *opts)
- {
- 	graph_init_callbacks(NULL, NULL, NULL, ops);
--	mermaid_graph.root.name = basename(handle->info.exename);
-+	mermaid_graph.root.name = (char *)uftrace_basename(handle->info.exename);
- 
- 	pr_out("<html>\n");
- 	pr_out("<body>\n");
-diff --git a/cmds/graph.c b/cmds/graph.c
-index c10519ff..4d4d0f18 100644
---- a/cmds/graph.c
-+++ b/cmds/graph.c
-@@ -214,7 +214,7 @@ static int create_graph(struct uftrace_session *sess, void *func)
- 
- 	pr_dbg("create graph for session %.*s (%s)\n", SESSION_ID_LEN, sess->sid, sess->exename);
- 
--	graph->func = xstrdup(full_graph ? basename(sess->exename) : func);
-+	graph->func = xstrdup(full_graph ? uftrace_basename(sess->exename) : func);
- 	INIT_LIST_HEAD(&graph->bt_list);
- 
- 	graph_init(&graph->ug, sess);
-diff --git a/cmds/record.c b/cmds/record.c
-index 3c9f10a8..4328b9ea 100644
---- a/cmds/record.c
-+++ b/cmds/record.c
-@@ -2002,7 +2002,8 @@ static void copy_data_files(struct uftrace_opts *opts, const char *ext)
- 	glob(path, GLOB_NOSORT, NULL, &g);
- 
- 	for (i = 0; i < g.gl_pathc; i++) {
--		snprintf(path, sizeof(path), "%s/%s", opts->dirname, basename(g.gl_pathv[i]));
-+		snprintf(path, sizeof(path), "%s/%s", opts->dirname,
-+			 uftrace_basename(g.gl_pathv[i]));
- 		copy_file(g.gl_pathv[i], path);
- 	}
- 
-diff --git a/cmds/replay.c b/cmds/replay.c
-index c0ec58f4..d649f43e 100644
---- a/cmds/replay.c
-+++ b/cmds/replay.c
-@@ -98,7 +98,7 @@ static void print_module(struct field_data *fd)
- 	uint64_t timestamp = task->timestamp;
- 	struct uftrace_session *s;
- 	struct uftrace_mmap *map;
--	char *modname = "[unknown]";
-+	const char *modname = "[unknown]";
- 
- 	/* for EVENT or LOST record */
- 	if (fstack == NULL) {
-@@ -112,7 +112,7 @@ static void print_module(struct field_data *fd)
- 		if (map == MAP_KERNEL)
- 			modname = "[kernel]";
- 		else if (map)
--			modname = basename(map->libname);
-+			modname = uftrace_basename(map->libname);
- 		else if (is_sched_event(fstack->addr))
- 			modname = "[event]";
- 	}
-@@ -719,7 +719,7 @@ static int print_graph_rstack(struct uftrace_data *handle, struct uftrace_task_r
- 	enum uftrace_argspec_string_bits str_mode = 0;
- 	char *symname = NULL;
- 	char args[1024];
--	char *libname = "";
-+	const char *libname = "";
- 	struct uftrace_mmap *map = NULL;
- 	struct uftrace_dbg_loc *loc = NULL;
- 	char *str_loc = NULL;
-@@ -753,7 +753,7 @@ static int print_graph_rstack(struct uftrace_data *handle, struct uftrace_task_r
- 		if (s != NULL) {
- 			map = find_symbol_map(&s->sym_info, symname);
- 			if (map != NULL)
--				libname = basename(map->libname);
-+				libname = uftrace_basename(map->libname);
- 		}
- 	}
- 
-diff --git a/cmds/tui.c b/cmds/tui.c
-index 5389dd0c..9268baa8 100644
---- a/cmds/tui.c
-+++ b/cmds/tui.c
-@@ -732,7 +732,7 @@ static struct tui_graph *tui_graph_init(struct uftrace_opts *opts)
- 	list_for_each_entry(graph, &tui_graph_list, list) {
- 		/* top (root) is an artificial node, fill the info */
- 		top = &graph->ug.root;
--		top->name = basename(graph->ug.sess->exename);
-+		top->name = (char *)uftrace_basename(graph->ug.sess->exename);
- 		top->nr_calls = 1;
- 
- 		list_for_each_entry(node, &graph->ug.root.head, list) {
-@@ -1871,7 +1871,7 @@ static void win_display_session(struct tui_window *win, void *node)
- 		curr_sess = partial_graph.ug.sess;
- 		get_current_graph(node, &count);
- 		print_buf(" %c  %s #%d: %s", s == curr_sess ? 'G' : ' ', "call Graph for session",
--			  count, basename(s->exename));
-+			  count, uftrace_basename(s->exename));
- 		break;
- 	}
- 
--- 
-2.34.1
-
diff --git a/package/uftrace/uftrace.hash b/package/uftrace/uftrace.hash
index c4aad39016..d23ef78853 100644
--- a/package/uftrace/uftrace.hash
+++ b/package/uftrace/uftrace.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  b81255bc288e79e96a5b158d4875fa6425ad51c85f4c4c8523c1defb9366ad12  uftrace-0.14.tar.gz
+sha256  03189061130693b274a4d0af47c4a3135d4a496ca111b78233593bfcb3d3720f  uftrace-0.20.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/uftrace/uftrace.mk b/package/uftrace/uftrace.mk
index c005a32b76..7ee9381554 100644
--- a/package/uftrace/uftrace.mk
+++ b/package/uftrace/uftrace.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UFTRACE_VERSION = 0.14
+UFTRACE_VERSION = 0.20
 UFTRACE_SITE = $(call github,namhyung,uftrace,v$(UFTRACE_VERSION))
 UFTRACE_LICENSE = GPL-2.0
 UFTRACE_LICENSE_FILES = COPYING
@@ -13,7 +13,10 @@ UFTRACE_CONFIGURE_OPTS = \
 	--without-libpython \
 	--without-libluajit \
 	--without-libncurses \
-	--without-capstone
+	--without-libunwind \
+	--without-capstone \
+	--without-libtraceevent \
+	--without-liblzma
 
 ifeq ($(BR2_i386),y)
 UFTRACE_ARCH = i386
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
