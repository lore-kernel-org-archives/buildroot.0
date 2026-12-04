Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE53D606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MtpOeoWy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC4B740EAE;
	Fri,  4 Dec 2026 13:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vtPxVlqyRQ1E; Fri,  4 Dec 2026 13:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DEF1040E99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389403;
	b=iIUTTkl33VLJykXMQw+by42zfG6+bE/AbK6NrVKVrAAROK01a7DuNb+nsX1YnhY0KClr
	 L7sqCvNcN1Buvti4qHhZ62PdRwCN6mF8/coftmKUj3+BG+xdmy9DZUScRB+xCAhEY66cY
	 /KpujeFMOQTJkU0EVmdJ3Pqs6vCe6lu5Y6WbJq3JkXMeslJjmvek+FhzTnbSEv1upCgZO
	 Fu7MpzemK/a72zJhg4mqo7Z4KXw59/JbqITztLPA2phe09gRAx4QkVR0a405z8t9DGpI7
	 UdXjrrjV+3ccx4qu/bR4gIxWk+HgDOazn1kKCAifnrvmg7znoECvQIwkV/GZjqH1GbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mKcMmCdON7q62+q3VkNRl6IjbaVYzUfvqKlg14od6fA=;
	b=DWOrHSMdwYl5aNVvpf34RcHy9xSUy/xO8r/a5pxL3S9qMfDkEzyBCWV357/USaL2RQlZ
	 bylAvPL4Mk2jOIIdA4AoOSJqBdMHjJ5d1tIYisQlH2iKvcZtQjzEMXNbfitULc9+bb/pM
	 2OmQrhMzd7wTb/VMdKonY9nHj9UlvatD8e06iU90btJQsjrCAZ16KNjnzyoXw446a7rSw
	 jKk4D9d88MSInktlYU82SH+9NdVNmbJln34VJXGcwVucAQpbn4+laXuao/Nn1XtYYKv5C
	 gyRTrWBQK0hncwX5DlH5oV1kNFWAPqNEiXen52m6+FzdOZnQjT3Tvetgx7XrdxdXvyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389403;
	bh=mKcMmCdON7q62+q3VkNRl6IjbaVYzUfvqKlg14od6fA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MtpOeoWyKpLIfGww8PitpgeISLSwAAHjVvZU16z+i7jlW3Y1WA/1nKCOOR8NFWNOv
	 IzdgTDQ7gO4baOmqRUHDdngIHooPDXA98Mh6E2ocjQR+3WJdgEP/8fe6WogPGefSVl
	 O1D73jH6uysXOz6DkI/WwqDD70gMZkGY33VkSX63jBzfcBa51TGXHLz3oZNa+fS1e0
	 o0EGe370h97Jg+wRHoFljYhklO7FwNzk18wuqKT0hWP/nJQe0La50N5KGZyb1st8UB
	 ldlSMZEyCWVSU32lcusC4nzCFAMVlHGDB8drXKu3jVZYkFKTLrb79w9m4vgzbighTs
	 E6oUlj7HA+NWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEF1040E99;
	Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D8DA19D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B99C640048
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1lMN1XMZhaK for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7FF5840A05
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7FF5840A05
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso488525f8f.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389396; x=1796994196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nDKwPQi4qi7D5em+uO1u9dCgAKcmDztvfX5yxZxWghQ=;
 b=10DbVyGsUU7XbrzJ3mmQW4/mPfTwIcn2HS26lM0fEf3z/K/2hAx0qmfZQRbH7Sp3qq
 BchRvF9/EP36YYkw6oEnRLmUu4trIogd9YPBdM3TizMzbZp/kSeHg27YEQ00lRGATTUv
 Sj7hBw6Fz0wsFFaDY3ig6FVhfAoU95QU35v50/3wKBDznVZ3Ea0syuUViacpyrdnVwfU
 PaKOkeVIuzC97DgXTo8+tVJVUP7YCUWFn6My87iDs13+OF6sqVKJAkXUjNno9+0bOhc/
 zeH11HGapguZVLfy88g7UfDZkWh9vvYJZFOsylEyzHCH5fzM8q9g94wAmm/drdMMMuYx
 KewA==
X-Gm-Message-State: AB4q+uEqHzCkpizbU2h2VKAo+FnH5GJ57xfvXhjRccMEuMuUhrF/6Cgr
 piL4zUvBvr0+KWhAd+1Ry9v/UmKT5fULmgIUh8R3JHK5VkAjkuwUk2SrSX/ChVNg4CP5dV6K8op
 UUoHsRZk=
X-Gm-Gg: AZFdTZdSDbeZnAfoWTxh76EyV3baZWvl42Vfc8bxiSyzSMfHf9rwVsyCJNs5rmXIy0j
 evRTRxdU5f6ZObtpKuUqqm8k0BvaT3TmhCZDIZZMzkW5W58evjOKTo4a9ob7NvHeTvYbt8nlb67
 eQA/zTLAWX8oBATbYOq9PhGVkxXhwhhPAvK31Vfmrltm25tiVOy2pbGwRyom1xlj5VI2MXRgaeW
 FqwH8maXjLyZm7ZZ8NVMoZNL1IhY91p58cmK5NtkEiH8H1tHDugUJBZqzQLJcqeCKShLQKCfRex
 HMvkUiYZY6ATDRyRkdmiluLhBA0KvaFf/ghmWSDi7F87usqLTv5YZvicgBOK3Y2xcIo4JTapl9p
 bCxhFcHyF78su2pX4a2BQUvU+rGV07im8sLYNWApPyTc5F4AmgyklrKGDYTSYk3IYipfFUsgFsl
 zV2fl2ocKZ5+/TVrcTzeUt5cTlXa5xFZxCMq8SKxXJ077VsCg2t4thz5OwV8jwgpw0pyY21JBy0
 OFxcD/hSm95yTyFWJFpS6BhgLTypAOfl7/qh7ORAQ6OdokjcDkBAjChdshfWqwUltKwc4Gtg3J3
 KALq8NVgUdgTgjYgOAan9Bcea27mn7w=
X-Received: by 2002:a05:6000:2990:20b0:4a5:2e5b:51c2 with SMTP id
 ffacd0b85a97d-4d1ea3be91dmr2851329f8f.29.1796389396194; 
 Fri, 04 Dec 2026 05:03:16 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm4963803f8f.45.2026.12.04.05.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:15 -0800 (PST)
To: buildroot@buildroot.org,
	Marcus Hoffmann <buildroot@bubu1.eu>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:13 +0100
Message-ID: <20261204130314.1526253-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126104311.1514091-1-buildroot@bubu1.eu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/gnutls: security bump to version
 3.8.14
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes the following CVEs:
> 
> ** libgnutls: Fix crash on certificate list memory allocation failure
>    On allocation failure, the certificate list pointer and count could
>    get out of sync, causing a NULL deref or double-free during session cleanup.
>    Both fields are now zeroized before the allocation.
>    Reported by Joshua Rogers of AISLE Research Team.
>    [GNUTLS-SA-2026-11-18-1, severity: low] [CVE-2026-127039]
> 
> ** libgnutls: Fix crash in RSA-PSK username copy memory allocation failure
>    A missing return on a failed username copy could crash the handshake
>    when memory allocation fails.
>    The error is now propagated, aborting the handshake.
>    Reported by Joshua Rogers of AISLE Research Team.
>    [GNUTLS-SA-2026-11-18-2, severity: low] [CVE-2026-127040]
> 
> ** libgnutls: Make name constraints deinitialization idempotent
>    If reinitializing the name constraints were to fail due to memory pressure,
>    the verification context cleanup
>    could have freed the same internal lists a second time,
>    crashing the application.
>    The deinitialization functions now clear the pointers after freeing.
>    Reported by Xuqing Yang.
>    [GNUTLS-SA-2026-11-18-3, severity: low] [CVE-2026-127231]
> 
> Full release Notes:
> https://gitlab.com/gnutls/gnutls/-/blob/3.8.14/NEWS#L8
> 
> Backport an upstream submitted patch[1] to fix the build with nothreads
> toolchains which was introduced in 3.8.14.
> 
> [1] https://gitlab.com/gnutls/gnutls/-/merge_requests/2192
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  ...hreads-toolchain-after-gnulib-update.patch | 75 +++++++++++++++++++
>  package/gnutls/gnutls.hash                    |  4 +-
>  package/gnutls/gnutls.mk                      |  2 +-
>  3 files changed, 78 insertions(+), 3 deletions(-)
>  create mode 100644 package/gnutls/0001-fix-build-with-nothreads-toolchain-after-gnulib-update.patch
> 
> diff --git a/package/gnutls/0001-fix-build-with-nothreads-toolchain-after-gnulib-update.patch b/package/gnutls/0001-fix-build-with-nothreads-toolchain-after-gnulib-update.patch
> new file mode 100644
> index 0000000000..a370cd0bd2
> --- /dev/null
> +++ b/package/gnutls/0001-fix-build-with-nothreads-toolchain-after-gnulib-update.patch
> @@ -0,0 +1,75 @@
> +From 1a149254ee82a50dc9633fc60a94df1a480a124f Mon Sep 17 00:00:00 2001
> +From: Marcus Hoffmann <buildroot@bubu1.eu>
> +Date: Wed, 25 Nov 2026 19:05:00 +0100
> +Subject: [PATCH] fix build with nothreads toolchain after gnulib update
> +
> +Gnulib made including glthread/once.h from glthread/lock.h conditional
> +in [1]. This was synced to gnutls in [2] and first released in
> +gnutls 3.8.14, so starting from there the build fails with a
> +nothreads toolchain:
> +
> +    In file included from rnd.c:26:
> +    ./../locks.h:77:9: error: unknown type name 'gl_once_t'
> +       77 | typedef gl_once_t *gnutls_once_t;
> +            |         ^~~~~~~~~
> +    record.c:2181:8: error: 'errno' undeclared (first use in this function)
> +
> +Gnutls directly uses gl_once_t from once.h, so include it from
> +lib/locks.h. Additionally two .c files relied on getting errno.h
> +through gnulib's lock.h, which the same gnulib commit moved to the
> +corresponding .c file, so it's no longer visible to use. Include
> +errno.h directly here.
> +
> +[1] https://gitlab.com/libidn/gnulib-mirror/-/commit/250881c4f839e18737a1d6d807337a76015cc722
> +[2] https://gitlab.com/gnutls/gnutls/-/commit/2635e27c1845f656f0a502854065f8b23ec2957f
> +
> +Upstream: https://gitlab.com/gnutls/gnutls/-/merge_requests/2192
> +Reported-by: Bernd Kuhls <bernd@kuhls.net>
> +[Drop bootstrap.conf hunk from upstream patch that's not relevant for
> +building from release tarball]
> +Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
> +---
> + lib/kx.c     | 1 +
> + lib/locks.h  | 1 +
> + lib/record.c | 1 +
> + 3 files changed, 3 insertions(+)
> +
> +diff --git a/lib/kx.c b/lib/kx.c
> +index 4f417a20a..aa940f3e1 100644
> +--- a/lib/kx.c
> ++++ b/lib/kx.c
> +@@ -36,6 +36,7 @@
> + #include "state.h"
> + #include "datum.h"
> + #include "mbuffers.h"
> ++#include <errno.h>
> + 
> + /* This file contains important thing for the TLS handshake procedure.
> +  */
> +diff --git a/lib/locks.h b/lib/locks.h
> +index 0e6275bb0..160e65598 100644
> +--- a/lib/locks.h
> ++++ b/lib/locks.h
> +@@ -27,6 +27,7 @@
> + #include "gnutls_int.h"
> + #include "system.h"
> + #include "glthread/lock.h"
> ++#include "glthread/once.h"
> + 
> + extern mutex_init_func gnutls_mutex_init;
> + extern mutex_deinit_func gnutls_mutex_deinit;
> +diff --git a/lib/record.c b/lib/record.c
> +index 67b0f7c55..dd3eec4f4 100644
> +--- a/lib/record.c
> ++++ b/lib/record.c
> +@@ -55,6 +55,7 @@
> + #include <xsize.h>
> + #include "locks.h"
> + #include "system/ktls.h"
> ++#include <errno.h>
> + #include <intprops.h>
> + 
> + struct tls_record_st {
> + 	uint16_t header_size;
> +-- 
> +2.56.1
> diff --git a/package/gnutls/gnutls.hash b/package/gnutls/gnutls.hash
> index 99a721d208..cd8a1ade12 100644
> --- a/package/gnutls/gnutls.hash
> +++ b/package/gnutls/gnutls.hash
> @@ -1,6 +1,6 @@
>  # Locally calculated after checking pgp signature
> -# https://www.gnupg.org/ftp/gcrypt/gnutls/v3.8/gnutls-3.8.13.tar.xz.sig
> -sha256  ffed8ec1bf09c2426d4f14aae377de4753b53e537d685e604e99a8b16ca9c97e  gnutls-3.8.13.tar.xz
> +# https://www.gnupg.org/ftp/gcrypt/gnutls/v3.8/gnutls-3.8.14.tar.xz.sig
> +sha256  7e2d258071f5db9620aa7ff34259331d004f7beafa3eb18560cfaf60acfbf02a  gnutls-3.8.14.tar.xz
>  # Locally calculated
>  sha256  3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986  COPYING
>  sha256  20e50fe7aae3e56378ebf0417d9de904f55a0e61e4df315333e632a4d3555d95  COPYING.LESSERv2
> diff --git a/package/gnutls/gnutls.mk b/package/gnutls/gnutls.mk
> index ae1caaa221..492e19e65f 100644
> --- a/package/gnutls/gnutls.mk
> +++ b/package/gnutls/gnutls.mk
> @@ -6,7 +6,7 @@
>  
>  # When bumping, make sure *all* --without-libfoo-prefix options are in GNUTLS_CONF_OPTS
>  GNUTLS_VERSION_MAJOR = 3.8
> -GNUTLS_VERSION = $(GNUTLS_VERSION_MAJOR).13
> +GNUTLS_VERSION = $(GNUTLS_VERSION_MAJOR).14
>  GNUTLS_SOURCE = gnutls-$(GNUTLS_VERSION).tar.xz
>  GNUTLS_SITE = https://www.gnupg.org/ftp/gcrypt/gnutls/v$(GNUTLS_VERSION_MAJOR)
>  GNUTLS_LICENSE = LGPL-2.1+ (core library)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
