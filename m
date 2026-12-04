Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A95606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Uq+r56Wf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36E7E40E96;
	Fri,  4 Dec 2026 13:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RTJ2xS7E_sOc; Fri,  4 Dec 2026 13:03:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C11740E80
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389422;
	b=E3fU/y9ZiF6MDqBoYkT+cflKbgoBs0IglYjTKfCuBsAfJSHx3OEhUijv0nxkbbApXRoA
	 pi6/cNI1hnf0dpbi2C2S+HH4KvJE5ChrlGxMte+auAuCUS1X1wXjK59+14I/3UZC/rTeX
	 Roj7vPm6PzTopw9bLSNfSgR4cHnsc6U9R4ATVsPlwtR5U8KmIITLpIPZldaZxm0+ZC5HO
	 fs/Tsf2zLr9TKy5Ezg05pI7bERjPi+LB94zSHCcS3Sen9k4zNhe77vDHEYSdNi4+CYAqi
	 omHYC3KCL36BL0z94d+tNkG5pi1LiArRILZv5PYdSl7U8xVkgh0670/PNgOQU0YP9FQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VEtA0y2zr1gI15B3THaVkuKMkfoxsEZMB+hX80sFFH8=;
	b=aBS/nlpXfW4EHnpLM4dnuReepG5+ZuGiAgVD0sUFcaDsrKcrITPZ4KIxtWt7uqrah8Tf
	 PAM27a1UwxuvjDdoW+ACXT/ulRUukbUe/OHgeunYelsG3znxK6D6wgg7Yz1zXPbNLIaRG
	 WDRz+7njWJLjnUQlKMQzB5/39Hg6odP/4KJJN1y+K4w/WCis3xhjxO0PzVeeu1PI6Nx8M
	 1AY43zMwV+Fo90X8sVyTqS/l7lO2fauDw4cpK6+aa6O+JPnGgRQL0cMCIH4dbIVJJeZyr
	 LhTPEYF2cBw2DUFO/Eb/AqQobfoybiYLjDf3Ky2qAQn9ZxdBWTXaao60wTE0QZPhnOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389422;
	bh=VEtA0y2zr1gI15B3THaVkuKMkfoxsEZMB+hX80sFFH8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Uq+r56WfvU49TODXjZofuGJ1gu1fs4D6pdtGigD5UsGdmDdhhWBwbapGgj3vJoCH4
	 2ias4dOradLIS9X8/IaF/dafcBUCpHEcFe+GgrX2zEprXzkM77sB3HXS3yp2m+GNcu
	 lOW5zmzjlOmIqMkzEriwwk4lfjmKS/gMCA+ngMKxkLaVGcB8zevvP0C3exfw4IC9rQ
	 F7UdURKbStxg+C3GhsuLjjAtN8rAScyJBKSPljk/vrH0N2cZhw++7p33ozQXDVILDD
	 ihBppoJU2ZCVxNegGzaZheJNEu8Ig9frhHzMKlRk/oDOKf4ZbDS/Q7frS2dXYO3f00
	 H9Oe/SSov2mHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C11740E80;
	Fri,  4 Dec 2026 13:03:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5323FE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 44E5261BF1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JyaE0fJt_3wC for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2244A608B1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2244A608B1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:38 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so7126835e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389417; x=1796994217;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D4O4AS+hk7BVof9LmEE9foz4328fuqeQqBWjW7CXkCw=;
 b=xPu7gSD6C/TLWwQX2/3a7DtnarM15+DZ4O/VyWqs3w72lJVhs4gOQRjm+EzvsQx/so
 pYaScJPOSyHCZvCMpoAhlBCKIzvInLc7f3KCKq/bhoOyQ8plOatEgG6dWRaXu+XKTINq
 kg6zppN08xfQCYH4pLZz50rby6lK70/z4eUz2hevixw4VIgsMmT/a6JRw7w0uouSrzJj
 TKeaEgHzTCla3WvJBsHyTb6XHAXA0i3VeIqR8OnPNITqSCtlLwiMCPV6pYaWALpVbQJF
 dILa6jbNab46JgDL3ID3xYwuACPhJCkJaiS9Kjh3w4Tz1Sqjrtl1d8uxr7gvNT9d3Jyb
 tHPg==
X-Gm-Message-State: APuU4Z9vu11s57tgNhz2SZ0Cjb2rfUw2xQnj+zJOODAEfV3bI6dGEBrB
 fUnNCTsM8wIX6tnb3ycwhZP/3KMGZi7xCAZsSi2CJilafwqlyOrI0GucRK7GSYsr1YGxYqapQdE
 aFVyf9Ok=
X-Gm-Gg: AZFdTZcqSMXbXlQN9KF4G6A7BDGlgc+4pDmWvmPJgOwOeo9CKXCMGErLUeLllDc3Lx4
 wr2UXaqiAI7akl8KKugZGwDcFwUGezPOG3M5XJTNfDpjjHB4uTnrOAwh7A45iO/KBqaMoPn1jK1
 dMjSIwNumdm5Qpoilq+Aoo/2+vbG6eVFKmNPIEWCOSwqLWyaza5igUttKYAnE+8kLGkTuwwUrG8
 xMJB7wI86AZ1HeUSWS3I9Vn/s39Beopup085jkVAL1fK6bNaSum0RV9dUQe8o0+gdE+jWoJwJ+v
 Fjh4Acv9yK/bZdoAbZKH14YLh3OjDOJYLSFXUFMU4wEWSpZ113ScRBpAwLpl+hLuR1fN8H3/mfN
 ON0DJFfRUzx2GRv4/h/q4oslmqDa1mBAGWlmTZyKihZOkh9il4LqRgVlGlJGWug5goGLjoP3BOa
 USrz5dm2NUKtL8xbtvRzmKxLI4pW0lpgQuyNQhFjbBWANurR6741u6he8SS9KyGF5yz6co5a5M+
 FBCwmPSQ8hqvllz48Xh+lXO06F5UbgKI5uw1GY7pvug0z9vAHPK2i8TEn5pvQY14lswQ/fZUSY8
 K/OO66lLpCI5EXfCUJi1owNx9Hsa0A0=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bbeb913aadmr37874775e9.34.1796389416857; 
 Fri, 04 Dec 2026 05:03:36 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00890bcsm146382065e9.7.2026.12.04.05.03.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:36 -0800 (PST)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:33 +0100
Message-ID: <20261204130335.1526463-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127082141.697043-1-chakrabortyshubham66@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/zstd: security bump to version 1.6.0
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
> Fixes CVE-2026-124851:
> https://www.cve.org/CVERecord?id=CVE-2026-124851
> 
> For release notes and full change log, see:
> https://github.com/facebook/zstd/releases/tag/v1.6.0
> https://github.com/facebook/zstd/blob/v1.6.0/CHANGELOG
> 
> Tested using:
>  utils/test-pkg -c /tmp/zstd-full.config -p zstd
>  (Result: 6 builds, 0 skipped, 0 build failed)
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/zstd/zstd.hash | 4 ++--
>  package/zstd/zstd.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/zstd/zstd.hash b/package/zstd/zstd.hash
> index 2cd26ffc77..1135f2ec48 100644
> --- a/package/zstd/zstd.hash
> +++ b/package/zstd/zstd.hash
> @@ -1,5 +1,5 @@
> -# From https://github.com/facebook/zstd/releases/download/v1.5.7/zstd-1.5.7.tar.gz.sha256
> -sha256  eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3  zstd-1.5.7.tar.gz
> +# From https://github.com/facebook/zstd/releases/download/v1.6.0/zstd-1.6.0.tar.gz.sha256
> +sha256  2ba599ae2a257976278e7e71e998433a387bfd18aa7b78678229fd5d84f5e9b8  zstd-1.6.0.tar.gz
>  
>  # License files (locally computed)
>  sha256  7055266497633c9025b777c78eb7235af13922117480ed5c674677adc381c9d8  LICENSE
> diff --git a/package/zstd/zstd.mk b/package/zstd/zstd.mk
> index b0fbf3a1a5..f70e0860ac 100644
> --- a/package/zstd/zstd.mk
> +++ b/package/zstd/zstd.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -ZSTD_VERSION = 1.5.7
> +ZSTD_VERSION = 1.6.0
>  ZSTD_SITE = https://github.com/facebook/zstd/releases/download/v$(ZSTD_VERSION)
>  ZSTD_INSTALL_STAGING = YES
>  ZSTD_LICENSE = BSD-3-Clause or GPL-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
