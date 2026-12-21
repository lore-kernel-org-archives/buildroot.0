Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2493D606A330
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 19:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KXpOVT0H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=MNe3maby
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF6C540545;
	Mon, 21 Dec 2026 19:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cu-0ANRHjO_m; Mon, 21 Dec 2026 19:59:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6153740514
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797883163;
	b=otsEMiUAU7avrsZrvLHk+fh0KfwwPsiTEdig0gCVx47jeEytgU6aejHcIWBeiwgWSnkP
	 USueLoLTlqoc4rrwwlCI9/dXx3hFKI9YvRJ7wMf+nHkQL3N2samt0QzJdJ+CagZxV1iTp
	 YJ6SgLhcKT4oIiQSKSL+AwHSSnuDKyWXpJ3Smg11+WdLFsAuboLyHH3zwGPhwQPM8dvoN
	 7i0ff7GuE4dNnnMAx+PI6k1SG8bZlNgHHo4DqFaG0HNHADXnxX3Y9tKRTofefTV/GokkK
	 WaH25LKOtfxGbn8XOEBWR+UfhZirT8bilFE28UZ713z2SG2BZEwpB+/VVsiYcIZCnHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZAqAjUW3gZx5SPC6NpNhEtgqFDMElRg6YDmSIR73IM8=;
	b=Y4d2+r9Ddc16h1D47bTrsBbmu5S3S5yZQRhCF08pzfcqVwikyDEWQPMIY5qAIzgoS532
	 +LJpxJS/r1/hOFnv6Y5AJI4cgkYESKSZQZE63foeUgkwdFy/OKggU5bl8aDt6ifsg31Hi
	 Vm6wPcjaMnJEwqRXlDXRbeRSKRz/09e2dDtvwdM90JkxsorCFt1MPyCVRhvFsbhY8JZVL
	 3O8hP8M5ensjU3WHEckUTlctsueY6+KBXgErLCdkMzM7gCRNLnj0CZrbHX/C4nCXKYn9l
	 Ik5QXJWXMCSXO//hUWFckii0CY5qBeAv5MSjVrQh/krNNaVcQvNYfBW9LdynjFJBTCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=MNe3maby;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797883163;
	bh=ZAqAjUW3gZx5SPC6NpNhEtgqFDMElRg6YDmSIR73IM8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=KXpOVT0HvuC5gdfUC5rPn7xnsqGw6+l64du9pswk464tNgFqYirCi0adYEaAj4Kg3
	 ZtUlBEAOZjey2i1sIVwklsUi7GrTfvDGSMFfrqs+Y/flrUxd60+gEMIsKXFt5CzzAu
	 JUCAwGp60jJn4t4pgjrK2NYXFF2uP9PA3UmaKC9rJVmLavqVEtpAT1KH86LhGeNuzh
	 5bYEBtaZeCCrHPalH1WmQbCyQYhCwsoAItAK/iJpnvc+gW748Ry3yPqgCHpySwxinT
	 rRgvHxEDBH73tfK7c9aNAATXqW9HKO0NUyQFFEqK3Id9WXSmcp6pJShN+AEzMxOTNK
	 LEFh/CrdF92QQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6153740514;
	Mon, 21 Dec 2026 19:59:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DB7C5105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD0234051D
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T14bJQnXxxvS for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 19:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0AE740514
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=MNe3maby
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C0AE740514
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797883142;
 bh=OPVIRoqGTsdMKnFWs2kDrUKYwhVinN6AiNc3o43Hwko=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=MNe3mabyphh5fQspBsDHJT04c3Hh/Trc7sD8znhi6A7dKTo4h3bZy1+fpjvYaxM8f
 bnnyt3koEWJaCr93bqB88eDJ2KcBx+NQkngV4OTlSWgA7xs960ov2Br4Di9rKiIoog
 /NGYhHGSF/yVUKGl4HmG96OUUfkxzJ0sVgwvScxeqeg2t994re6PJBjvQ4OnzxRlTS
 f5ogNnv5jCTXrrg69/ZhTxnzbmneJM8EEOCIQ8aVKC6HLLubqRUZQpp8KFCq/hMKx5
 +yVcK+AInDmI92IjpST/+vKJtjLeMQ8cYs4xXjkpGRxx3uUgACfDQzuOPwlxosLa4u
 kwKB1GDdyTvUA==
X-KAS-Sym: v3:f51bdf72230551df:CUOGEseNu/5z2pXLqwGDKkAg0ojLHjs+XuTyGemobgb0/
 Vb8S+Mesmrq9YQ2v7edkOyUdQOfyT4Gcf6VmYjRjMyA8CO90O8C2mnBP+XpbZA+uVdOhPpdxlK2
 MCjpH/UOaR/iBjfCyC7TkcUUJ7LvNAwMP1uRMiJ/Gg3Tuoxb9pUHNvFQWPJDdSVtizJdIL1G7SM
 UmvlAZxLgfPRJl2iZMUsad6MeCPnisihi+34G7++S3NAPROgianuVvfhyifcCX2Vu9BZw/lNt3u
 Fb/2+pdTYJ/BaaXuE7FBrSYAofjkpIyzatQMkVnxlG34TC14Bi1zXQONS0f1TUXddH2/fBDA==:
 UDkrY8IXug90gJvcyUcT6nILnFGrKxdVoC1Jfju8il6TscTWZu2YtcqFTNkfUl9KS4aWzwOFt6K
 Yc6hiBQ9utJN++x4zcCwduZFscjIzdZHvfIWXY2M3d++GopUd81MFNDukJiF3Ek4z2z2UHOxm5A
 dZFP+5/fWR8CMA3/KFrB4eXKk48ZHWLswJj1xQaCow3wZMhsyCLP09YSo4SmgxDx0MDenMwGLV6
 lKSHbko36gS6L9m8dJ7iqot9NR+3J7nps4O4W0sPFsajHjsdnGU80waGt5F/zKngKFxj9CvMRc0
 rW8VjmnD5yrtteckvIeNtQanppIQVhgK1Pj/0q2RQLgf4TsaAVw6ipghPdxEniizjMlbQSRjipA
 W4jogtvhQtDWVFCwSJyzXJas++wyYF245tK2jCNIekYlw6ViBQrCjHKE3C+5qy3r2IhEY1q23iB
 1zPW55lrZxAxE6I3v60uD7spSEaqOysts3GkzGoKNKyv3PCloRL55v1Wi9R+tpIJIqs+yrTl1BN
 hNL9rQyQens6gjYHLfjN8NO1UgI80gY2mJx/G29ZMG/DXEsp+TYfh5oDumzFwNo2VckRJnKuYoz
 G5Nd8u0dkjLs5sRmZjVeBptfpahC60FL34p2x0k6SrWpz0ihSiGmmHq0KGjX64uhGyYUTBB/1aq
 99+Gypmf2NSWxZ9Yi
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 30AF0A4C3191;
 Mon, 21 Dec 2026 20:59:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55784)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfjXB-000000008Ci-3nLw;
 Mon, 21 Dec 2026 20:59:01 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 20:58:59 +0100
Message-ID: <20261221195901.2343960-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221195901.2343960-1-bernd@kuhls.net>
References: <20261221195901.2343960-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/4] package/strace: fix build with linux-7.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Romain Naour <romain.naour@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add two upstream patches to fix build with the upcoming bump of the
linux kernel to 7.4.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 ...0001-bundled-update-linux-io_uring.h.patch | 159 ++++++++++
 ...ndled-update-linux-bpf.h-to-v7.4-rc3.patch | 280 ++++++++++++++++++
 2 files changed, 439 insertions(+)
 create mode 100644 package/strace/0001-bundled-update-linux-io_uring.h.patch
 create mode 100644 package/strace/0002-bundled-update-linux-bpf.h-to-v7.4-rc3.patch

diff --git a/package/strace/0001-bundled-update-linux-io_uring.h.patch b/package/strace/0001-bundled-update-linux-io_uring.h.patch
new file mode 100644
index 0000000000..1ddde30d03
--- /dev/null
+++ b/package/strace/0001-bundled-update-linux-io_uring.h.patch
@@ -0,0 +1,159 @@
+From e0eb94ad4580cbc28b1dd3fdb5a0a4f325f34a65 Mon Sep 17 00:00:00 2001
+From: "Dmitry V. Levin" <ldv@strace.io>
+Date: Thu, 12 Nov 2026 08:00:00 +0000
+Subject: [PATCH] bundled: update linux/io_uring.h
+
+* bundled/linux/include/uapi/linux/io_uring.h: Update to
+headers_install'ed Linux kernel v7.4-rc3.
+* src/io_uring.c (print_io_uring_update_rsrc): Replace resv with
+flags and print it unconditionally.
+* tests/io_uring_register.c
+(test_IORING_REGISTER_FILES_UPDATE2_BUFFERS_UPDATE): Likewise.
+
+Assisted-by: OpenCode:gpt-6.1-sol
+
+Upstream: https://github.com/strace/strace/commit/e0eb94ad4580cbc28b1dd3fdb5a0a4f325f34a65
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ bundled/linux/include/uapi/linux/io_uring.h | 47 +++++++++++++++++----
+ src/io_uring.c                              |  8 ++--
+ tests/io_uring_register.c                   |  6 +--
+ 3 files changed, 45 insertions(+), 16 deletions(-)
+
+diff --git a/bundled/linux/include/uapi/linux/io_uring.h b/bundled/linux/include/uapi/linux/io_uring.h
+index 909fb7aea..cf1afd11b 100644
+--- a/bundled/linux/include/uapi/linux/io_uring.h
++++ b/bundled/linux/include/uapi/linux/io_uring.h
+@@ -121,14 +121,15 @@ struct io_uring_sqe {
+ 
+ /* sqe->attr_type_mask flags */
+ #define IORING_RW_ATTR_FLAG_PI	(1U << 0)
+-/* PI attribute information */
++
++/* PI attribute information in sqe->attr_ptr for IORING_RW_ATTR_FLAG_PI: */
+ struct io_uring_attr_pi {
+-		__u16	flags;
+-		__u16	app_tag;
+-		__u32	len;
+-		__u64	addr;
+-		__u64	seed;
+-		__u64	rsvd;
++	__u16	flags;
++	__u16	app_tag;
++	__u32	len;
++	__u64	addr;
++	__u64	seed;
++	__u64	rsvd;
+ };
+ 
+ /*
+@@ -645,6 +646,7 @@ struct io_uring_params {
+ #define IORING_FEAT_MIN_TIMEOUT		(1U << 15)
+ #define IORING_FEAT_RW_ATTR		(1U << 16)
+ #define IORING_FEAT_NO_IOWAIT		(1U << 17)
++#define IORING_FEAT_REGBUF_TYPES	(1U << 18)
+ 
+ /*
+  * io_uring_register(2) opcodes and arguments
+@@ -790,13 +792,42 @@ struct io_uring_rsrc_update {
+ 
+ struct io_uring_rsrc_update2 {
+ 	__u32 offset;
+-	__u32 resv;
++	__u32 flags;
+ 	__aligned_u64 data;
+ 	__aligned_u64 tags;
+ 	__u32 nr;
+ 	__u32 resv2;
+ };
+ 
++/* struct io_uring_rsrc_update2::flags */
++enum io_uring_rsrc_reg_flags {
++	/*
++	 * Use the extended descriptor format for buffer updates,
++	 * see struct io_uring_regbuf_desc
++	 */
++	IORING_RSRC_UPDATE_EXTENDED		= 1U << 1,
++};
++
++/* Buffer registration type, passed in struct io_uring_regbuf_desc::type */
++enum io_uring_regbuf_type {
++	IO_REGBUF_TYPE_EMPTY,
++	IO_REGBUF_TYPE_UADDR,
++	IO_REGBUF_TYPE_DMABUF,
++
++	__IO_REGBUF_TYPE_MAX,
++};
++
++struct io_uring_regbuf_desc {
++	__u32 type; /* enum io_uring_regbuf_type */
++	__u32 flags;
++	__u64 size;
++	__u64 uaddr;
++
++	__s32 dmabuf_fd;
++	__s32 target_fd;
++	__u64 __resv[6];
++};
++
+ /* Skip updating fd indexes set to this value in the fd table */
+ #define IORING_REGISTER_FILES_SKIP	(-2)
+ 
+diff --git a/src/io_uring.c b/src/io_uring.c
+index b670bc728..6b4448fee 100644
+--- a/src/io_uring.c
++++ b/src/io_uring.c
+@@ -508,7 +508,7 @@ print_io_uring_update_rsrc(struct tcb *tcp, const kernel_ulong_t addr,
+ {
+ 	struct io_uring_rsrc_update2 arg;
+ 	CHECK_TYPE_SIZE(arg, 32);
+-	CHECK_TYPE_SIZE(arg.resv, sizeof(uint32_t));
++	CHECK_TYPE_SIZE(arg.flags, sizeof(uint32_t));
+ 	CHECK_TYPE_SIZE(arg.resv2, sizeof(uint32_t));
+ 
+ 	if (size < 32) {
+@@ -522,10 +522,8 @@ print_io_uring_update_rsrc(struct tcb *tcp, const kernel_ulong_t addr,
+ 	tprint_struct_begin();
+ 	PRINT_FIELD_U(arg, offset);
+ 
+-	if (arg.resv) {
+-		tprint_struct_next();
+-		PRINT_FIELD_X(arg, resv);
+-	}
++	tprint_struct_next();
++	PRINT_FIELD_X(arg, flags);
+ 
+ 	print_io_uring_rsrc_data(tcp, arg.data, arg.nr, opcode);
+ 
+diff --git a/tests/io_uring_register.c b/tests/io_uring_register.c
+index a1cd45d2c..dea3b1247 100644
+--- a/tests/io_uring_register.c
++++ b/tests/io_uring_register.c
+@@ -767,7 +767,7 @@ test_IORING_REGISTER_FILES_UPDATE2_BUFFERS_UPDATE(int fd_null,
+ 			rsrc_upd->nr += !!(j & 16);
+ 			rsrc_upd->nr &= ~-!(j & 32);
+ 
+-			rsrc_upd->resv = j & 64 ? 0xbadc0ded : 0;
++			rsrc_upd->flags = j & 64 ? 0xbadc0ded : 0;
+ 			rsrc_upd->resv2 = j & 128 ? 0xfacecafe : 0;
+ 
+ 			rsrc_upd->offset = j % 3 ? 0 : 0xdeadface;
+@@ -782,12 +782,12 @@ test_IORING_REGISTER_FILES_UPDATE2_BUFFERS_UPDATE(int fd_null,
+ 						      sizeof(*rsrc_upd)
+ 						      + (k / 2) * 8);
+ 				printf("io_uring_register(%u<%s>, " XLAT_FMT
+-				       ", {offset=%s%s",
++				       ", {offset=%s, flags=%s",
+ 				       fd_null, path_null,
+ 				       XLAT_SEL(rsrc_upd_ops[i].val,
+ 						rsrc_upd_ops[i].str),
+ 				       j % 3 ? "0" : "3735943886",
+-				       j & 64 ? ", resv=0xbadc0ded" : "");
++				       j & 64 ? "0xbadc0ded" : "0");
+ 				print_rsrc_data(arg_iov, iov, arg_fds, fds,
+ 						i, j, endptr, true);
+ 				print_rsrc_tags(arg_tags, tags, i, j,
+-- 
+2.53.0
+
diff --git a/package/strace/0002-bundled-update-linux-bpf.h-to-v7.4-rc3.patch b/package/strace/0002-bundled-update-linux-bpf.h-to-v7.4-rc3.patch
new file mode 100644
index 0000000000..58ef46420e
--- /dev/null
+++ b/package/strace/0002-bundled-update-linux-bpf.h-to-v7.4-rc3.patch
@@ -0,0 +1,280 @@
+From 3072b79b182b592429351c4a69f36187ee9a76eb Mon Sep 17 00:00:00 2001
+From: "Dmitry V. Levin" <ldv@strace.io>
+Date: Fri, 13 Nov 2026 08:00:00 +0000
+Subject: [PATCH] bundled: update linux/bpf.h to v7.4-rc3
+
+Keep the local struct_ops information layout in sync with the bundled
+header so the generated ABI assertions continue to compile.
+
+* bundled/linux/include/uapi/linux/bpf.h: Update to headers_install'ed
+Linux kernel v7.4-rc3.
+* src/bpf_attr.h (struct bpf_link_info_struct): Add struct_ops.cgroup_id
+and padding introduced by Linux kernel commit v7.4-rc1~121^2~142^2~6.
+
+Assisted-by: OpenCode:gpt-6.1-sol
+
+Upstream: https://github.com/strace/strace/commit/3072b79b182b592429351c4a69f36187ee9a76eb
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ bundled/linux/include/uapi/linux/bpf.h | 120 ++++++++++++++++++++++---
+ src/bpf_attr.h                         |   2 +
+ 2 files changed, 108 insertions(+), 14 deletions(-)
+
+diff --git a/bundled/linux/include/uapi/linux/bpf.h b/bundled/linux/include/uapi/linux/bpf.h
+index b4213737d..56038eff4 100644
+--- a/bundled/linux/include/uapi/linux/bpf.h
++++ b/bundled/linux/include/uapi/linux/bpf.h
+@@ -56,6 +56,19 @@
+ 
+ enum bpf_cond_pseudo_jmp {
+ 	BPF_MAY_GOTO = 0,
++	/*
++	 * Follows a call of a bpf subprog. Taken when the subprog left with
++	 * BPF_EXIT that has src_reg == BPF_UNWIND_EXIT.
++	 */
++	BPF_UNWIND_GOTO = 1,
++};
++
++enum bpf_pseudo_exit {
++	/*
++	 * When bpf_exit->src_reg == BPF_UNWIND_EXIT, it's the same as bpf_exit,
++	 * except that BPF_UNWIND_GOTO after the call is taken.
++	 */
++	BPF_UNWIND_EXIT = 1,
+ };
+ 
+ /* Register numbers */
+@@ -936,6 +949,33 @@ union bpf_iter_link_info {
+  * 		0 on success or -1 if an error occurred (in which case,
+  * 		*errno* is set appropriately).
+  *
++ * BPF_PROG_STREAM_OPEN
++ *	Description
++ *		Open a file descriptor for one of the BPF streams associated
++ *		with the program identified by *prog_fd*. The stream is selected
++ *		by *stream_id*.
++ *
++ *		The returned file descriptor supports **read**\ (2) and
++ *		**poll**\ (2). Reads block while the stream is empty unless
++ *		**BPF_F_STREAM_NONBLOCK** is specified in *flags*. A non-blocking
++ *		read of an empty stream fails with **EAGAIN**.
++ *
++ *		**poll**\ (2) reports **POLLIN** when data is available and
++ *		**POLLHUP** once the program has been freed, that is, after every
++ *		reference to it, including links and other file descriptors, has
++ *		been dropped. Hangup may lag the final release because program
++ *		teardown is deferred. Buffered data remains readable after
++ *		**POLLHUP** and a read returns zero after all such data has been
++ *		consumed.
++ *
++ *		The file descriptor is read-only and has the close-on-exec flag
++ *		set. It is not seekable and **lseek**\ (2) fails with **ESPIPE**.
++ *		*flags* may only contain **BPF_F_STREAM_NONBLOCK**.
++ *
++ *	Return
++ *		A new file descriptor (a nonnegative integer), or -1 if an
++ *		error occurred (in which case, *errno* is set appropriately).
++ *
+  * NOTES
+  *	eBPF objects (maps and programs) can be shared between processes.
+  *
+@@ -993,6 +1033,7 @@ enum bpf_cmd {
+ 	BPF_TOKEN_CREATE,
+ 	BPF_PROG_STREAM_READ_BY_FD,
+ 	BPF_PROG_ASSOC_STRUCT_OPS,
++	BPF_PROG_STREAM_OPEN,
+ 	__MAX_BPF_CMD,
+ 	BPF_COMMON_ATTRS = 1 << 16, /* Indicate carrying syscall common attrs. */
+ };
+@@ -1524,6 +1565,11 @@ enum {
+ 	BPF_STREAM_STDERR = 2,
+ };
+ 
++/* flags for BPF_PROG_STREAM_OPEN command */
++enum {
++	BPF_F_STREAM_NONBLOCK = (1U << 0),
++};
++
+ union bpf_attr {
+ 	struct { /* anonymous struct used by BPF_MAP_CREATE command */
+ 		__u32	map_type;	/* one of enum bpf_map_type */
+@@ -1756,7 +1802,7 @@ union bpf_attr {
+ 			__u32	prog_cnt;
+ 			__u32	count;
+ 		};
+-		__u32		:32;
++		__u32		type_id;
+ 		/* output: per-program attach_flags.
+ 		 * not allowed to be set during effective query.
+ 		 */
+@@ -1950,6 +1996,12 @@ union bpf_attr {
+ 		__u32		flags;
+ 	} prog_assoc_struct_ops;
+ 
++	struct {
++		__u32		prog_fd;
++		__u32		stream_id;
++		__u32		flags;
++	} prog_stream_open;
++
+ } __attribute__((aligned(8)));
+ 
+ /* The description below is an attempt at providing documentation to eBPF
+@@ -4867,15 +4919,18 @@ union bpf_attr {
+  * 		The non-negative copied *buf* length equal to or less than
+  * 		*size* on success, or a negative error in case of failure.
+  *
+- * long bpf_load_hdr_opt(struct bpf_sock_ops *skops, void *searchby_res, u32 len, u64 flags)
++ * long bpf_load_hdr_opt(void *ctx, void *searchby_res, u32 len, u64 flags)
+  *	Description
+  *		Load header option.  Support reading a particular TCP header
+- *		option for bpf program (**BPF_PROG_TYPE_SOCK_OPS**).
++ *		option for bpf program (**BPF_PROG_TYPE_SOCK_OPS**).  For the
++ *		**bpf_tcp_ops** struct_ops, this helper can be called from the
++ *		**parse_hdr**\ () and **write_hdr_opt**\ () operators.
+  *
+- *		If *flags* is 0, it will search the option from the
+- *		*skops*\ **->skb_data**.  The comment in **struct bpf_sock_ops**
+- *		has details on what skb_data contains under different
+- *		*skops*\ **->op**.
++ *		If *flags* is 0, it will search the option from the packet
++ *		associated with the current operation.  For
++ *		**BPF_PROG_TYPE_SOCK_OPS**, the comment in
++ *		**struct bpf_sock_ops** has details on what skb_data
++ *		contains under different *op*.
+  *
+  *		The first byte of the *searchby_res* specifies the
+  *		kind that it wants to search.
+@@ -4908,6 +4963,8 @@ union bpf_attr {
+  *
+  *		* **BPF_LOAD_HDR_OPT_TCP_SYN** to search from the
+  *		  saved_syn packet or the just-received syn packet.
++ *		  Not supported by the **bpf_tcp_ops** struct_ops, which
++ *		  rejects all flags.
+  *
+  *	Return
+  *		> 0 when found, the header option is copied to *searchby_res*.
+@@ -4928,9 +4985,9 @@ union bpf_attr {
+  *		packet.
+  *
+  *		**-EPERM** if the helper cannot be used under the current
+- *		*skops*\ **->op**.
++ *		operation.
+  *
+- * long bpf_store_hdr_opt(struct bpf_sock_ops *skops, const void *from, u32 len, u64 flags)
++ * long bpf_store_hdr_opt(void *ctx, const void *from, u32 len, u64 flags)
+  *	Description
+  *		Store header option.  The data will be copied
+  *		from buffer *from* with length *len* to the TCP header.
+@@ -4946,7 +5003,9 @@ union bpf_attr {
+  *		by searching the same option in the outgoing skb.
+  *
+  *		This helper can only be called during
+- *		**BPF_SOCK_OPS_WRITE_HDR_OPT_CB**.
++ *		**BPF_SOCK_OPS_WRITE_HDR_OPT_CB**, or from the
++ *		**write_hdr_opt**\ () operator of the **bpf_tcp_ops**
++ *		struct_ops.
+  *
+  *	Return
+  *		0 on success, or negative error in case of failure:
+@@ -4961,9 +5020,9 @@ union bpf_attr {
+  *		**-EFAULT** on failure to parse the existing header options.
+  *
+  *		**-EPERM** if the helper cannot be used under the current
+- *		*skops*\ **->op**.
++ *		operation.
+  *
+- * long bpf_reserve_hdr_opt(struct bpf_sock_ops *skops, u32 len, u64 flags)
++ * long bpf_reserve_hdr_opt(void *ctx, u32 len, u64 flags)
+  *	Description
+  *		Reserve *len* bytes for the bpf header option.  The
+  *		space will be used by **bpf_store_hdr_opt**\ () later in
+@@ -4973,7 +5032,9 @@ union bpf_attr {
+  *		the total number of bytes will be reserved.
+  *
+  *		This helper can only be called during
+- *		**BPF_SOCK_OPS_HDR_OPT_LEN_CB**.
++ *		**BPF_SOCK_OPS_HDR_OPT_LEN_CB**, or from the
++ *		**hdr_opt_len**\ () operator of the **bpf_tcp_ops**
++ *		struct_ops.
+  *
+  *	Return
+  *		0 on success, or negative error in case of failure:
+@@ -4983,7 +5044,7 @@ union bpf_attr {
+  *		**-ENOSPC** if there is not enough space in the header.
+  *
+  *		**-EPERM** if the helper cannot be used under the current
+- *		*skops*\ **->op**.
++ *		operation.
+  *
+  * void *bpf_inode_storage_get(struct bpf_map *map, void *inode, void *value, u64 flags)
+  *	Description
+@@ -6890,6 +6951,8 @@ struct bpf_link_info {
+ 		} xdp;
+ 		struct {
+ 			__u32 map_id;
++			__u32 :32;
++			__u64 cgroup_id;
+ 		} struct_ops;
+ 		struct {
+ 			__u32 pf;
+@@ -7284,6 +7347,31 @@ enum {
+ 					 */
+ };
+ 
++/*
++ * Most callbacks of struct bpf_tcp_ops are placed in the slow
++ * path (e.g., one-shot connection setup or unlikely events like
++ * timers) and are invoked simply by defining non-NULL callbacks.
++ *
++ * Callbacks in the fast path, however, would incur noticeable
++ * overhead even when set to NULL, so they are disabled by default
++ * and must be explicitly enabled per socket via bpf_tcp_ops_set_flags().
++ *
++ * The flags are per-socket and shared by all effective bpf_tcp_ops
++ * programs.
++ */
++enum {
++	/* .rtt() */
++	BPF_TCP_OPS_FLAG_RTT			= (1 << 0),
++	/* .parse_hdr() */
++	BPF_TCP_OPS_FLAG_PARSE_HDR_OPT_ALL	= (1 << 1),
++	BPF_TCP_OPS_FLAG_PARSE_HDR_OPT_UNKNOWN	= (1 << 2),
++	/* .hdr_opt_len() and .write_hdr_opt() */
++	BPF_TCP_OPS_FLAG_WRITE_HDR_OPT		= (1 << 3),
++	/* .enqueue_rcvq() and .dequeue_rcvq() */
++	BPF_TCP_OPS_FLAG_RCVQ			= (1 << 4),
++	BPF_TCP_OPS_FLAG_ALL			= (1 << 5) - 1,
++};
++
+ /* List of TCP states. There is a build check in net/ipv4/tcp.c to detect
+  * changes between the TCP and BPF versions. Ideally this should never happen.
+  * If it does, we need to add code to convert them before calling
+@@ -7600,6 +7688,10 @@ struct bpf_task_work {
+ 	__u64 __opaque;
+ } __attribute__((aligned(8)));
+ 
++struct bpf_rcu_head {
++	__u64 __opaque[6];
++} __attribute__((aligned(8)));
++
+ struct bpf_wq {
+ 	__u64 __opaque[2];
+ } __attribute__((aligned(8)));
+diff --git a/src/bpf_attr.h b/src/bpf_attr.h
+index 08fc2dbf8..0a5ecccf8 100644
+--- a/src/bpf_attr.h
++++ b/src/bpf_attr.h
+@@ -462,6 +462,8 @@ struct bpf_link_info_struct {
+ 		} xdp;
+ 		struct {
+ 			uint32_t map_id;
++			uint32_t pad_; /* skip check */
++			uint64_t ATTRIBUTE_ALIGNED(8) cgroup_id;
+ 		} struct_ops;
+ 		struct {
+ 			uint32_t pf;
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
