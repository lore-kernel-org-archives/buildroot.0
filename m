Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FA6606A330
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NWxBRFHm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C10CF86125;
	Fri,  4 Dec 2026 13:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kECBU-f4yUvZ; Fri,  4 Dec 2026 13:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C89A2860D9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389446;
	b=s1g9i9vdihSIyCueMX0sH/H9/M4fW1oai01IFx5/rx+1AuOI/CPvz8rqzGHXV18nOcJ5
	 h8nPPVwrN+bRV/WsdVclOdh9z+Lu481LWhSkaCjr6HQKW3PCj5WcpOL30yWdaShg1qvdw
	 IOPTeiMrOtqz9QyoIY/kWJadcXRMOR90HbzAFfR4ZX6W6G6+wRjmxknhdSNo21lO4DWqn
	 wyi7V165nbjoRv+aNr4WfF+QZFm3TD9kiGHsorNbLRFpPaP6+xNy0tBl2AJtyJpwL1NXI
	 jhQ3Py794UWBah9sUM83nBYShmZ1bds8nk+dHCEEcneaOo7CRue4mDGA4b+97DU2NmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tix4OTsqJveHRDenvDd5ej//2OqBEFM0mpurDgsCeKE=;
	b=johdXfHDvNL6Xlf4qzmFb+KznjHL/Gw8CZymMHAB6vcVxoN5Yg5uuxFdyhp1auE4eD+T
	 eWYRGMUdb1uV20D4R4U3o2xV3dz82FCXSqZpCKktJfTbbTJCnOeO3cR7p2O0F5Brr52Is
	 x5XUZnG43cYov+5GUdHLFu0xH8hLEymgPzsZZxx7+1JFVOjflCv4mtrvUmZpFq6Uj/1i3
	 YWRgn+O3WpCd40rljtFLkyiAa0bjZJjuyuGgtIcNbqpAfEIfSs0A64ecvxH18gwfiySMi
	 AvTAymUAEiOKCHO0eVginxCqbssOHWfUEna82986kBkyFtit+nvlO2cMVb0l+VCBSkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389446;
	bh=Tix4OTsqJveHRDenvDd5ej//2OqBEFM0mpurDgsCeKE=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NWxBRFHm5irNTIweHB9wGDnDmAolrmSOokKQR4P8YZ4QXD84oXRtkp9J2ApuuBUYf
	 Hm+n09YV+CoR3vws3U4d8cQqJmXrL3c0Sl15Mmmk9/gCCU8jkUqiuDxo/IiHRoJDs4
	 rYtA1h9V50Fev3dagIzcPY/yH0/XSg0bnCr3nREWOH4DzuFXJHRdywBmUGKSMxqaY9
	 cKhHRpjFKs23hsEIjR5PXTmldag3ZSxUrfzyh5xoELulmZ+yJsGb2ER50N2B1PwFF+
	 XoPYJHDho4NZXi5X2u/L75BARP6QeR2TVhgccYj09r9u/2X+My2xml7l2owsGElK1+
	 ets0Gd//c6Uqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C89A2860D9;
	Fri,  4 Dec 2026 13:04:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 249ACA11
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 22C5640EB5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yxap_iuCxbNy for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E123D40EAB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E123D40EAB
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:03 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso871157f8f.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:04:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389442; x=1796994242;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YfgYC982xhIOP3UwooRxBS9VjdeDPdhtPP+riTg8HvU=;
 b=qd+NY2wwwFoCh+5W5W4MxS8PuQn8R0335D0ZTK2rWgkilw9E3wX7HyqdhqdNf7KFfL
 0wKPj1U6Eg1rEJRYzdvCSsmqB+BUGpN/Z9P0/KVW7wa1MI0SSNtQJkPL2UDhwWUmOtFa
 xkUre/RR9ObVO77amKC7TNZ2z4XrifNWFWfIBAb0v90CRBd1B69mw6FZ+p2n6ltBEK1N
 V69RGt1uSl10CHepY/y3ZbGnPLq6ukqy+IOwlbTKFIOUPPPLiJMLhJgFzO4WIQqfHQoo
 r67FSN0bPRL0wONFWJQWQndWdXJBQBZe+ZjJtnb9iirb3pd+ZAWZoHw6fzMIG1xKcDXJ
 1lww==
X-Gm-Message-State: APuU4Z94bvS2+26fjyqsSe8vdZ2GB1ponSFy3lWAxKyFhO8agj68f88I
 Dytz1vhHlS6s6mTutYnCHZzzJ9E8QLMkt/ca3TpwTjnzVka/37MvOn9Rn1P5rQsbj0ect99GEuo
 Mu6ZSyZY=
X-Gm-Gg: AZFdTZfH27SEvMqodcthWwZI3RHSrXe8LfqvD+0AHFqqJNQiOvttegpFmBWjawCvCa2
 6ZQ0jbVzm9gzMNV6um+UpLb/eGR3XFKR0mjHhpnorLjkVEqVdY2RV7be3D63uNXujXZ8DOSUEH8
 irNoFxBQrBLjn27EpvHuo4l81S+vtYy3DpBxjQCJpycB0owlBi/bn/2SbCxazxiQ/T8fZUUPbcF
 hwRN21urm2xqL9z+JfKAeQ7oe0aZ4s+dsPMiKwXSwycxn6Mm1O96z+7gp4xIKgWb31Er8lvFuWu
 1lhUHPEj0qwbRm7xfVkZgtDJ3ZYlr5E1a3JOvJjobJ//jdQf16yoet89ozy9b9f2PhdkspnAcj4
 jttKNwq4+gHyatRSwL86QRPDypqlrNQwX5oTStCKXjU1CxXjl3+VLYALdeQd3nzPLz/qpWsThwl
 wdj3JBW0zUH1jxtobxBtU8Zi/gZqR7BruHJSmtJslJqz4Rksgq4+eaMwbjiwW4HKvRz+NUHPYfU
 ZxPNZ9c5rnwHPHnMtqY7dqHSP/RnJDnlGAyHO9NnlwdnJyJZa6WTejdwrmjW56XTMPeZNUPvFyc
 NO2bZdOFY5juADMhoeoDWzEE6JpvApg=
X-Received: by 2002:a05:6000:4387:b0:4a7:9630:7b4c with SMTP id
 ffacd0b85a97d-4d1ebab702amr3921539f8f.47.1796389441671; 
 Fri, 04 Dec 2026 05:04:01 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm4181560f8f.31.2026.12.04.05.04.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:04:01 -0800 (PST)
To: buildroot@buildroot.org,
	Thomas Perale <thomas.perale@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:58 +0100
Message-ID: <20261204130359.1526805-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130091841.320135-1-thomas.perale@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2025.02.x] package/{glibc,
 localedef}: security bump to version 2.41-182-g43be9fab8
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
> Fixes the following security vulnerabilities:
> 
> CVE-2026-115819: scanf %s and %[ one-byte buffer overflow in wide character
> conversion
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0027
> 
> CVE-2026-121758: ISO-2022-CN-EXT decoder may read past input
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0030
> 
> CVE-2026-126765: Double free after allocation failure in glob
> https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0032
> 
> Commit 2.41-165-g629565b0c91dc326ac622b05982f21a374cd03c4 fixes
> CVE-2026-86805 and commit
> 2.41-166-gfa3ea0362354af7370abb5fe8c6f31a32a73af8e fixes CVE-2026-89092
> so add an _IGNORE_CVES entry for it.
> 
> (alternative to commit 617d752736368050b9a2d9e5dd4e098961a7580e)
> Signed-off-by: Thomas Perale <thomas.perale@mind.be>

Applied to 2025.02.x. Thanks

> ---
>  package/glibc/glibc.hash       |  2 +-
>  package/glibc/glibc.mk         | 17 ++++++++++++++++-
>  package/localedef/localedef.mk |  2 +-
>  3 files changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
> index ef88727f24..3ec8fd7d7b 100644
> --- a/package/glibc/glibc.hash
> +++ b/package/glibc/glibc.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated (fetched from git)
> -sha256  3b461d3756c69afc8391fcfa34d303631eb64f7ede2d2a04ce37ebd008aff895  glibc-2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da-git4.tar.gz
> +sha256  42e6c6bb1bc92c39c97dca4679924a59deedc6e8525ab4a2c6f5445cd26dbbc6  glibc-2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582-git4.tar.gz
>  
>  # Hashes for license files
>  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
> diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
> index 3ed1fc1e46..15d3100aea 100644
> --- a/package/glibc/glibc.mk
> +++ b/package/glibc/glibc.mk
> @@ -7,7 +7,7 @@
>  # Generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
>  # When updating the version, please also update localedef
> -GLIBC_VERSION = 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
> +GLIBC_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
>  GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
>  GLIBC_SITE_METHOD = git
>  
> @@ -90,9 +90,24 @@ GLIBC_IGNORE_CVES += CVE-2026-80489
>  # Fixed by 2.41-173-gbbdd55995f66a155ac043a49a8084e2414f96cde
>  GLIBC_IGNORE_CVES += CVE-2026-84243
>  
> +# Fixed by 2.41-165-g629565b0c91dc326ac622b05982f21a374cd03c4
> +GLIBC_IGNORE_CVES += CVE-2026-86805
> +
> +# Fixed by 2.41-166-gfa3ea0362354af7370abb5fe8c6f31a32a73af8e
> +GLIBC_IGNORE_CVES += CVE-2026-89092
> +
>  # Fixed by 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
>  GLIBC_IGNORE_CVES += CVE-2026-100290
>  
> +# Fixed by 2.41-175-g759bf2d1d3d2c3826f315dd88ee4a595d2aa9d88
> +GLIBC_IGNORE_CVES += CVE-2026-115819
> +
> +# Fixed by 2.41-177-ge9a244233876ecaa18f6f7a63400965cad1123e8
> +GLIBC_IGNORE_CVES += CVE-2026-121758
> +
> +# Fixed by glibc-2.41-180-g8ce0d03441c00092fb8388be62a9f0138d7ec86a
> +GLIBC_IGNORE_CVES += CVE-2026-126765
> +
>  # glibc is part of the toolchain so disable the toolchain dependency
>  GLIBC_ADD_TOOLCHAIN_DEPENDENCY = NO
>  
> diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
> index 9467ae1b85..d58658a78a 100644
> --- a/package/localedef/localedef.mk
> +++ b/package/localedef/localedef.mk
> @@ -7,7 +7,7 @@
>  # Use the same VERSION, SITE and LICENSE as target glibc
>  # As in glibc.mk, generate version string using:
>  #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
> -LOCALEDEF_VERSION = 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
> +LOCALEDEF_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
>  LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
>  LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
>  LOCALEDEF_SITE_METHOD = git
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
