Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713B606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZbXY6oaD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2441C85EF6;
	Fri,  4 Dec 2026 13:04:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQoeoXfBC2Ij; Fri,  4 Dec 2026 13:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3AF8860D9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389440;
	b=joTBw0uGKPsfANoIYGxqg4DEqzhXudMwsSkNphI+aIIbJnHiINp8/ILR59KqZqBOig+l
	 DO8XAZZtCMfDF25EQ5UPCyl5qIw/9C3PL41kHeRRwrK6MNzOowQFeQoxvY6xJTGGJ0mrp
	 sVs7G+r+t9Q+1apeybm3JCmB8V9jqBQou0z345ESv1uik4p1fCafVB1NUTUaS3BJn8XXC
	 VAYJt1Q4tvbuE9Il4GW+9F4yRuXdititDZYKA74hDCRjlgzdss8R6UXmP+hkt4p9aHfkh
	 ci6j8m+zds6Ml63D0hGH9YeZSEh+hNcx57WmhypYyS5cib2kuFUJNMgOZhHElKZ0PIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xnii3q52Rm4e8DP+kQwlJZvkUNwbVR5wcmgwheWu1X4=;
	b=cuBSghn3BWF/qQbv/Ghd8Ty++HisUY8zxx3HOwAtDbWBjiW2NSkuQ0KRKgMjO+LrOXNk
	 xaacYHZtneXuUpAFGs9JG9Snfx2okqmte9grDWyFx6hSEqW7DGE1gEjcLnY+0M9aOpeTa
	 xlBmEf2cZLxEzRuINqKS85yoRxKMES+t6D/BO8WQ3ZhpZUNydwg/YjYghDCSnmdW4rDVq
	 F2E6NdeF65nH6k76ZfKnsDYewgF5z2Tm22+RPfZtzRZl2RoIb2OF+DnnPsBSm7oHqxgfn
	 qluehJeq0ULmPky74Ih9KIzLlulBBYMRVUgAkAoHyl5vi5fONrMbDIwENDcFxf0Fc9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389440;
	bh=xnii3q52Rm4e8DP+kQwlJZvkUNwbVR5wcmgwheWu1X4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZbXY6oaDHLRzAakFg5OGOM743btTdlhnLo0K3L66bWlllmqN4+pVxv+RX1HOFvqzM
	 qyAEQq6A1L/DYh358kFGC/upGnF9Ebl4sJ+9A/sqVU+R3uRt8aWqOM1cF6JQrzGY61
	 BnMEDRIRlapCWvtNVdNUMlJ1Mk3/ATt2tMMegS3lp5aGAAtUbgVE5u9kc36ceUTlHv
	 03XIn68x0Z5NzaPLgbcOQ6s5aF+oZQC7zW7c07Z6vp4ddMdLcqALWa9PxzCBQE+b1+
	 fIIeGN0rfMnv3xZ8MFFRFESNSbead0iJNjbZLPOJ/m9hs6WLXaKlSDPezxY40XuX8j
	 WTiijZ+25Zzmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3AF8860D9;
	Fri,  4 Dec 2026 13:03:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6B4EE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CA71860D9
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id na8_9T3iHOPC for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1457885EF6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1457885EF6
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:56 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso3902985e9.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389434; x=1796994234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oU8DyVnUgBn74CkoUtuXxAYLDOvn4fT+9nRlJTnoqhs=;
 b=EN+JpTUu8O1ORaGz7DgrQ6QnFi5UMgyGWg/B2PNqc4Dfu0ouXt+TIX+N/Fda/x2NJ6
 ZUWMCkL3yMw5x0E/HX3lqSsZ3vkaqV63yILwPXN3y2SflIC2VqKebjus3Hquz9I4K55Y
 r8MFoYCm7Qf7yCHZbRxa5Budnejqq4LcIABG3gOQabrKaRGYCKYku/FYk0Ucg5V6Oxni
 WASu/TSZqn6ze2wmuyRWruBEUl3SutV4Z8uM8QnT8FgYHG/yd1sSTdmQankxAEcH4v/E
 2mRli+GtkFwO3hf+NESjOCUwyEXcrbguUdvPJuqI2lDrM+rHiH086hou+FEv//oYF01y
 LxxQ==
X-Gm-Message-State: APuU4Z+cwzrsuxELJdwyYkbcT9K4p9eKPNeIorLN/H+RJsUXOlifIasc
 y+51yH/6eBEX1grCh1dRKTcuAGcFSt9Y2MEYtlEOIvRX2IA0C0fx+rlG7cnqf9PYmWd+L2KBriY
 ulV+ZiFo=
X-Gm-Gg: AZFdTZcwgOnUssrXAIvVJGAKxJg4GpJr4uB7IX60NzMIbHFnZPq7nblhXj3oPUVzUE3
 UwmXu16Ld/9YTs5dwjFtCS3bqmolIWTykG/SCGpTuzY4Au3WrjYloLaqNeYwEWYnUqN0p9n16uH
 H1e8d60txKcy0oJrqBdnm7xHgNZJkYUUEVWe7Q03yhMzW736LUVO058NVD551OD9h4Ue2twq3a9
 82KaiR8vk7XfeL6RhbzCt94XxFub0nsCuFRkWjvnsUyLpJHPaoKxTUA+ljuKGIjNoXL2RIj8Ef1
 UTL1v1lYbAq0MMzrRTbqTeS0onKq8H83IJT7tjSkyO9k/ZRQq/su2pNAEIZ4rlo5sGIFYutsF5H
 Mz5DPK2at40xlm4N2hr2N9WO9xB2BSYt7dZxxNDVpmM/RpFQFQl6MZpGJbH7/ZulEEys8qEVJNF
 XK+g7dATq2YnPI13CoOJUF/RmYqSTdZk7g+63A9wb76yTbWdbjQVrRR67EHmPkBtBNX4jMa2TGM
 mstYl5U55QMRJrjarCwC6V22Bec5uYUStM7rNUy4pQp4gL7B6BUU4RSm2A9DROWBM0gXwYJfJqm
 uhHOKmQgpAcnm2lY67CcFZzXYxlr5t+i
X-Received: by 2002:a05:600c:3543:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bbeb8cdd0cmr39645095e9.14.1796389434377; 
 Fri, 04 Dec 2026 05:03:54 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm5171202f8f.7.2026.12.04.05.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:53 -0800 (PST)
To: buildroot@buildroot.org,
	Marcus Hoffmann <buildroot@bubu1.eu>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:51 +0100
Message-ID: <20261204130352.1526740-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129032838.3265767-1-buildroot@bubu1.eu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libopenssl: downgrade to 3.5.9 LTS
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> 3.6 is a non-LTS release which reached its end of life on 2026-11-01.
> 3.6.5 (2026-09-29) is therefore the last release of that series: the
> openssl-3.6 branch has received no commits since 2026-10-29, it has been
> dropped from OpenSSL's CI, and the fixes published on 2026-12-01 for the
> supported branches (3.5.10, 4.0.4, 4.1.1) will not be released for 3.6.
> 
> Switch to 3.5.9, the current 3.5 LTS release, supported until
> 2030-04-08.
> 
> Openssl 3.6 new features are listed here:
> https://openssl-library.org/post/2025-10-01-3.6-release-announcement/
> These do not seem to be widely used (or at least required) in the wild
> yet. No in-tree package seems to depend on 3.6+.
> 
> The 3.5 series needs the "Serialize install process" patch back, and the
> two other patches are rebased back onto 3.5.
> 
> Refs: https://gitlab.com/buildroot.org/buildroot/-/work_items/200
> Refs: https://openssl-library.org/roadmap/index.html
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to 2026.08.x. Thanks

> ---
>  ...ible-build-do-not-leak-compiler-path.patch |  4 +-
>  .../0002-Revert-Fix-static-builds.patch       |  6 +--
>  ...l-process-to-avoid-multiple-make-dep.patch | 44 +++++++++++++++++++
>  package/libopenssl/libopenssl.hash            |  4 +-
>  package/libopenssl/libopenssl.mk              |  2 +-
>  5 files changed, 52 insertions(+), 8 deletions(-)
>  create mode 100644 package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch
> 
> diff --git a/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch b/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
> index f4baf916e3..7474822709 100644
> --- a/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
> +++ b/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
> @@ -14,10 +14,10 @@ Signed-off-by: Peter Seiderer <ps.report@gmx.net>
>   1 file changed, 1 insertion(+), 1 deletion(-)
>  
>  diff --git a/crypto/build.info b/crypto/build.info
> -index 2c619c6..49ca6ab 100644
> +index aee5c46766..84d94aa623 100644
>  --- a/crypto/build.info
>  +++ b/crypto/build.info
> -@@ -115,7 +115,7 @@ EXTRA=  ../ms/uplink-x86.pl ../ms/uplink.c ../ms/applink.c \
> +@@ -115,7 +115,7 @@ DEFINE[../libcrypto]=$UPLINKDEF
>   
>   DEPEND[info.o]=buildinf.h
>   DEPEND[cversion.o]=buildinf.h
> diff --git a/package/libopenssl/0002-Revert-Fix-static-builds.patch b/package/libopenssl/0002-Revert-Fix-static-builds.patch
> index daeece2a0f..18030d81fa 100644
> --- a/package/libopenssl/0002-Revert-Fix-static-builds.patch
> +++ b/package/libopenssl/0002-Revert-Fix-static-builds.patch
> @@ -16,10 +16,10 @@ Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>   1 file changed, 4 insertions(+), 4 deletions(-)
>  
>  diff --git a/Configure b/Configure
> -index ac3206e..764ef89 100755
> +index 4614b5becf..cac670405e 100755
>  --- a/Configure
>  +++ b/Configure
> -@@ -1510,10 +1510,6 @@ if ($config{prefix} && !$config{CROSS_COMPILE}) {
> +@@ -1515,10 +1515,6 @@ if ($config{prefix} && !$config{CROSS_COMPILE}) {
>           unless file_name_is_absolute($config{prefix});
>   }
>   
> @@ -30,7 +30,7 @@ index ac3206e..764ef89 100755
>   # Allow overriding the build file name
>   $config{build_file} = env('BUILDFILE') || $target{build_file} || "Makefile";
>   
> -@@ -1808,6 +1804,10 @@ if ($strict_warnings)
> +@@ -1813,6 +1809,10 @@ if ($strict_warnings)
>                   }
>           }
>   
> diff --git a/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch b/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch
> new file mode 100644
> index 0000000000..176375c000
> --- /dev/null
> +++ b/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch
> @@ -0,0 +1,44 @@
> +From 4562b002366535b3d387fae7fa1dbd8e315ae142 Mon Sep 17 00:00:00 2001
> +From: Neil Horman <nhorman@openssl.org>
> +Date: Mon, 14 Apr 2025 12:23:15 -0400
> +Subject: [PATCH] Serialize install process to avoid multiple make depend
> + operations
> +
> +If make install is run with a large -j value (make install -j N , where
> +N > 1)
> +
> +We can run into a situation in which the install fails because multiple
> +make depend operations are running in parallel, which will fail due to
> +makefile rewriting.
> +
> +Serialize the install process to guarantee that those operations don't
> +step on one another
> +
> +Fixes # 27074
> +
> +Upstream: https://github.com/openssl/openssl/pull/27388
> +Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
> +---
> + Configurations/unix-Makefile.tmpl | 6 +++++-
> + 1 file changed, 5 insertions(+), 1 deletion(-)
> +
> +diff --git a/Configurations/unix-Makefile.tmpl b/Configurations/unix-Makefile.tmpl
> +index 5bf397eba0..806084ac0c 100644
> +--- a/Configurations/unix-Makefile.tmpl
> ++++ b/Configurations/unix-Makefile.tmpl
> +@@ -662,7 +662,11 @@ depend: Makefile
> + # Install helper targets #############################################
> + ##@ Installation
> + 
> +-install: install_sw install_ssldirs {- "install_docs" if !$disabled{docs}; -} {- $disabled{fips} ? "" : "install_fips" -} ## Install software and documentation, create OpenSSL directories
> ++install: Makefile ## Install software and documentation, create OpenSSL directories
> ++	$(MAKE) install_sw
> ++	$(MAKE) install_ssldirs
> ++	{- "\$(MAKE) install_docs" if !$disabled{docs} -}
> ++	{- "\$(MAKE) install_fips" if !$disabled{fips} -}
> + 
> + uninstall: {- "uninstall_docs" if !$disabled{docs}; -} uninstall_sw {- $disabled{fips} ? "" : "uninstall_fips" -} ## Uninstall software and documentation
> + 
> +-- 
> +2.39.5
> +
> diff --git a/package/libopenssl/libopenssl.hash b/package/libopenssl/libopenssl.hash
> index b7083cc3d7..3938a81e5e 100644
> --- a/package/libopenssl/libopenssl.hash
> +++ b/package/libopenssl/libopenssl.hash
> @@ -1,5 +1,5 @@
> -# From https://github.com/openssl/openssl/releases/download/openssl-3.6.5/openssl-3.6.5.tar.gz.sha256
> -sha256  a2157c2830efdec3788939b00c9b0638306d3f0bbb76dc4832ee503bb397df98  openssl-3.6.5.tar.gz
> +# From https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz.sha256
> +sha256  603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a  openssl-3.5.9.tar.gz
>  
>  # License files
>  sha256  7d5450cb2d142651b8afa315b5f238efc805dad827d91ba367d8516bc9d49e7a  LICENSE.txt
> diff --git a/package/libopenssl/libopenssl.mk b/package/libopenssl/libopenssl.mk
> index 44734d176a..d6c9a463ea 100644
> --- a/package/libopenssl/libopenssl.mk
> +++ b/package/libopenssl/libopenssl.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -LIBOPENSSL_VERSION = 3.6.5
> +LIBOPENSSL_VERSION = 3.5.9
>  LIBOPENSSL_SITE = https://github.com/openssl/openssl/releases/download/openssl-$(LIBOPENSSL_VERSION)
>  LIBOPENSSL_SOURCE = openssl-$(LIBOPENSSL_VERSION).tar.gz
>  LIBOPENSSL_LICENSE = Apache-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
