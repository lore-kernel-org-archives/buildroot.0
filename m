Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A8606A332
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EJF4I9dj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 044D585E44;
	Fri,  4 Dec 2026 13:02:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Clvbyr4PDveD; Fri,  4 Dec 2026 13:02:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5BD085E89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389331;
	b=g7NnnFJBX6kHCDsVxgt4JKgOcH6zihekofZCd6+DotX/x8LaKgfOwpabIud4lpt59q0i
	 v3jlg95t0lU7wrkxqZpKGy2T8/KLZyA1xbtiW5RJ4s+FVnjb6q3r9Jjw9pCGncev+jJEU
	 7HuQ8T9EoJ4DKz+twyoHGrYKaWwDGV8k67c4ikNcUobVgwyg2IbmQWKC1R5ofneElXjJA
	 /bZvx4QCXPSYCccXwwlf2Hz6Fsiswwhbfj3tgru+PPmR/bwSZk/8r/sjd3evzXkvBLBe5
	 gdEMWk3EC+udgKCQg/5qesI63X0mSJjVLWj4bChuF49wJHCX67m4S8FzyGVXpmpJk0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8RPKVKN4InCfjoVHzrE0kWrDaZKcklHHtQlZssncH80=;
	b=G2yrR1+nHyGnMd+xxVxRIjgmVaMHoIgcH4QnzPyHMX+7N8DPw/P/tJjA+qRFNpzfgdAE
	 Tgx1yCvC2xlJlqg1wceMFftI0dVlnWTqVY7fbeEpsVyKpk0r1z2p71BMqkMP0zX2YmBUN
	 9U+pI+ku7Hg+hjvgf3Pg6JWZQZ5paIzP6PMTmBJGZW/D+kmXH7bttFLV+NrOvgTYKEH/V
	 YBQu9oIqdq7/kIwKa5AsR/EiEvkgWePaRXc/0DX2t2/jTtLxiO5ecD2iwXRf3ClmAs9gW
	 AT6uLWNLRCf23kLzQ+Ukvzsxx33p9856qFA3i5/rz0g4GckmGKWOZUxsAZUK8Q4sqaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389331;
	bh=8RPKVKN4InCfjoVHzrE0kWrDaZKcklHHtQlZssncH80=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EJF4I9djMvCu6G2ck+TkDLDQsIcp+7lDQQ5Dl/5AhjqdwKIEhDOeZq2WeW3pQ1BJT
	 cj1OBKpI3xZwnZzq5IeguLi0TsxTSboLhHKxuZ57xn1JuqkWEoTmPv8odTOO7hy7kN
	 RJ8XvQGMNXgxT6HEA9H08cEgpLQcn+RVPYiE/vuWDYCyNVgWiWHq4VAw83mgpb/DuN
	 DQJdrilBOGPI6E3o1/siaauXyJXCyJKQUbOklBGyIYP00ZdLSHa4jsE/C1P+xgOEoi
	 QXZNUn8MD664Dd5fTUrpo3fG0L67VflBJ6LdIC8I8MDC/VjXAVhns3V5GvfOaDhWub
	 XPdu3Eal4ju1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5BD085E89;
	Fri,  4 Dec 2026 13:02:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DC2B433E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C010140E7E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sWiTbOuxtJWl for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F363740E95
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F363740E95
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:07 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so564633f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389325; x=1796994125;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ibLXno71M++++dJh25qJgyqs1Zr2/pMAVL9Sd5OlwMA=;
 b=F/J3WbzRDtqfYMeBuH8LE1hnCwJsNz2a8Q8HYhuF23dI8PqF62kOGcJAVYQI8j+0NA
 24R3JPgE4pAwZyiLGUleFXerVmFBYNvavT3a5EKIepE0rvjUFd64iY1Pe32Aa1XNVrv8
 o5HJF+tV3drxLGYHyGiUo+rLfMz97i/5r35YX+n5oJvkmyaeMgAL5C+vrq7VYFLnyKsV
 Z9XGHPPmipQI06t1mz23/Gsi9BQhNuZKcW9H2nD4vNDNb7vUdFOjnKhqJqYAbfxOsbtr
 pW6j3a6Vnz1Hqs4DhlJWASgVZZoMGYjJ9wsKd70SYuh93YV8NPN6TcWqHdIQuccKBoGH
 Bfng==
X-Gm-Message-State: APuU4Z8Z1WgT1cYS2vEHEc5fQAO/KfhovIUtjqDz8+LOLGTkuxOtJlen
 nLKlbvTpGX2O77wgJStNS1mvBZWFx/FP+nZ0huBkAwLvo1G2flGcC3BXxyA1zoKJIDsQK86s+qk
 nDYGGSV0=
X-Gm-Gg: AZFdTZcBgPV4Xo3LoVw/DdDX/88p1hkFzU0RE+mGSapEz00Z4FW/uvSj8r36OWOrpSJ
 FRsjuiRVBXmX9ksfbYRK0SGooq+Cao5JWkk6mG/VVjtAKY3PDJPnBnBXF5x9k8I3bekazMxW5Fh
 xQV3UXI4K5AOplqTPBHGATM14tEcDEa9NcYpQMzMCnEdPzCZh1VXMynrKxMnCcdxsIe3xLwqCQ/
 2TnPVyu6c19U0j2Rjoby98FTMx5WVYZVFEGkTZv33XyxafeZsesWLX7h+/GVkXTV/U0+gYVa79Z
 kRjOjM4fPyQcqGJxwWnvoUnpMPXnTXYQ7sPLrpB9dA7IM9FC2LmqKG171G9cq16TgPUHSnGXUBg
 x0Te0RqRXoAHggw5na0WWDOQ066l4OldmwVLoioH1TQ8PYcJ1G+07CGub17clVItsTtMNOjbr2Y
 gVRXKHi1dWED+miZHtDH//7fykE5uhPFPKX1vEa2UzmpMNICkyJvlRpt3F6Bm3yI+z+aFrfrPAz
 ZpHTnVONQf4LJ0Asz0yVrQRp7E0q+/gIXJWN8rCUE1PX5HGn2IrvwzM8sLp/wsG+OiU4lVie/OX
 E7AjGylcpaLv7q11on4IWMga1SOX2zQ=
X-Received: by 2002:a05:6000:18a4:b0:498:bc2a:8f31 with SMTP id
 ffacd0b85a97d-4d1e9b20868mr4070580f8f.19.1796389325350; 
 Fri, 04 Dec 2026 05:02:05 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2f5494205sm1585201f8f.6.2026.12.04.05.02.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:05 -0800 (PST)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:02 +0100
Message-ID: <20261204130204.1525559-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261022083720.2682440-1-yegorslists@googlemail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/attr: don't rely on kernel
 headers for struct xattr_args
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> struct xattr_args was added to <linux/xattr.h> in Linux 6.13, but the
> getxattrat() and setxattrat() syscall numbers can be defined
> independently of the kernel headers: musl libc, for example, defines
> them in <bits/syscall.h> for all kernel header versions.  Building
> against kernel headers older than 6.13 with such a libc fails:
> 
>   libmisc/xattrat.c:35:16: error: variable 'uargs' has initializer but
>   incomplete type
>      35 |         struct xattr_args uargs = {
> 
> Stop including <linux/xattr.h> and use our own definition of this fixed
> part of the kernel ABI instead, so that the build no longer depends on
> the kernel headers version.  The struct layout is identical to the
> kernel definition (size 16, members at offsets 0, 8 and 12) on 32-bit
> and 64-bit architectures.
> 
> Upstream: https://lists.nongnu.org/archive/html/acl-devel/2026-08/msg00000.html
> 
> This issue has been present since commit c804ebff5502 ("package/attr:
> security bump version to 2.6.0"), as libmisc/xattrat.c and its
> getxattrat()/setxattrat() wrappers were introduced in attr 2.6.0. It
> therefore affects 2026.08 and later. The maintenance branches up to
> 2026.05.x, including the 2026.02.x LTS, still use attr 2.5.2 and are
> not affected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/10926ccaf3d3212d8816f5156ae2405b469195aa
> 
> Fixes: c804ebff5502eac6e7d84129bfb2becc400898c6 ("package/attr: security bump version to 2.6.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to 2026.08.x. Thanks

> ---
> Changes v2 -> v3:
>   - describe since when the issue has been present and add a Fixes:
>     tag for the culprit commit
> 
> Changes v1 -> v2:
>   - add upstream URL
> 
>  ...ly-on-kernel-headers-for-struct-xatt.patch | 85 +++++++++++++++++++
>  1 file changed, 85 insertions(+)
>  create mode 100644 package/attr/0002-libmisc-don-t-rely-on-kernel-headers-for-struct-xatt.patch
> 
> diff --git a/package/attr/0002-libmisc-don-t-rely-on-kernel-headers-for-struct-xatt.patch b/package/attr/0002-libmisc-don-t-rely-on-kernel-headers-for-struct-xatt.patch
> new file mode 100644
> index 0000000000..9ab7a99891
> --- /dev/null
> +++ b/package/attr/0002-libmisc-don-t-rely-on-kernel-headers-for-struct-xatt.patch
> @@ -0,0 +1,85 @@
> +From 9755020b815066732677d6107d40af12a58d1a0d Mon Sep 17 00:00:00 2001
> +From: Yegor Yefremov <yegorslists@googlemail.com>
> +Date: Fri, 28 Aug 2026 23:43:48 +0200
> +Subject: [PATCH] libmisc: don't rely on kernel headers for struct xattr_args
> +
> +struct xattr_args was added to <linux/xattr.h> in Linux 6.13, but the
> +getxattrat() and setxattrat() syscall numbers can be defined
> +independently of the kernel headers: musl libc, for example, defines
> +them in <bits/syscall.h> for all kernel header versions.  Building
> +against kernel headers older than 6.13 with such a libc fails:
> +
> +  libmisc/xattrat.c:35:16: error: variable 'uargs' has initializer but
> +  incomplete type
> +     35 |         struct xattr_args uargs = {
> +
> +Stop including <linux/xattr.h> and use our own definition of this fixed
> +part of the kernel ABI instead, so that the build no longer depends on
> +the kernel headers version.  The struct layout is identical to the
> +kernel definition (size 16, members at offsets 0, 8 and 12) on 32-bit
> +and 64-bit architectures.
> +
> +Upstream: https://lists.nongnu.org/archive/html/acl-devel/2026-08/msg00000.html
> +
> +Assisted-by: Claude:claude-opus-5
> +Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> +---
> + libmisc/xattrat.c | 23 ++++++++++++++++++-----
> + 1 file changed, 18 insertions(+), 5 deletions(-)
> +
> +diff --git a/libmisc/xattrat.c b/libmisc/xattrat.c
> +index 5f6212c..c07c04d 100644
> +--- a/libmisc/xattrat.c
> ++++ b/libmisc/xattrat.c
> +@@ -18,7 +18,7 @@
> + */
> + 
> + #include "config.h"
> +-#include <linux/xattr.h>
> ++#include <stdint.h>
> + #include <sys/syscall.h>
> + #include <unistd.h>
> + #include <errno.h>
> +@@ -27,13 +27,26 @@
> + 
> + #pragma GCC diagnostic ignored "-Wunused-parameter"
> + 
> ++/*
> ++ * struct xattr_args was added to <linux/xattr.h> in Linux 6.13, but the
> ++ * syscall numbers can be defined independently of the kernel headers (musl
> ++ * libc defines them in <bits/syscall.h>, for example), so we cannot rely on
> ++ * the kernel headers to define the struct.  Use our own definition of this
> ++ * fixed part of the kernel ABI instead.
> ++ */
> ++struct attr_xattr_args {
> ++	uint64_t value __attribute__((aligned(8)));
> ++	uint32_t size;
> ++	uint32_t flags;
> ++};
> ++
> + ssize_t
> + getxattrat(int dirfd, const char *path, int at_flags, const char *name,
> + 	   void *value, size_t size)
> + {
> + #ifdef __NR_getxattrat
> +-	struct xattr_args uargs = {
> +-		.value = (unsigned long)value,
> ++	struct attr_xattr_args uargs = {
> ++		.value = (uintptr_t)value,
> + 		.size = size,
> + 	};
> + 
> +@@ -50,8 +63,8 @@ setxattrat(int dirfd, const char *path, int at_flags, const char *name,
> + 	   const void *value, size_t size, int flags)
> + {
> + #ifdef __NR_setxattrat
> +-	struct xattr_args uargs = {
> +-		.value = (unsigned long)value,
> ++	struct attr_xattr_args uargs = {
> ++		.value = (uintptr_t)value,
> + 		.size = size,
> + 		.flags = flags,
> + 	};
> +-- 
> +2.34.1
> +
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
