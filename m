Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913F8606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 20:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JS/HFJ8N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 40C9740708;
	Fri,  1 Jan 2027 20:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O1SBQT_vZcNW; Fri,  1 Jan 2027 20:54:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E3F3B4058A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798836898;
	b=A5xvCGUgRnl69kgMUY4Ir1yBRvJsbZZbDZOi+GYcYkpRv/DzDDYzoMd8CDKuoOszvpBA
	 k57/sCazfNHgSmJWLawjfn5jqLoWXp2eC5qRT06nQWDufa0/Ev1FTCXxeRe4PZlfZ7GlP
	 XkdUej+3YLuZ1Pxv0q/Gbkr9ASs3g3pKfnBy2hNBMOJ9bQtl0zU5Zkzgi8Xnoug+026tw
	 GyTZb7nV3CPwtvNRH2eoMa4+ah24m+UhsvInz0Lb6nx0i0VGxUCZ1alZxQ5T3JgawA6iX
	 xb+BJF3vk7mOHjbrfgLLEmxelwkTrRmYQ64j3e5+HP5FLHlATgNY+9zObJvUJSNfL0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798836898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W7tPSX0SWEOgHEI2zgfyjJjT4Eh9hDQmeWmT1Oc0j4s=;
	b=Mm4P/x46PTuZhqGsy1FovPP/zBxRNPxh97LFFQseYndu0fN3YonkyI7ZcFnEAvCYZxRa
	 ELQnt8PKnkKvMgxmoxqZTMPdBDOcs9YX4mfW0YK8S8PLiKwxgMJWz/xT+JoxWvbozWtpW
	 TctWAuGzDPKv592RVtvB250oHn5+ojeegIkpD/a4vIR3i2grBZqbi08MBQoM/tMACD3BJ
	 Vp9N94wqZjsyo3QExNllMYOzZy+sPnnHGaPLSBVGShw5gR9gjmjgiMiVPJDnLQTD3Luvl
	 mKLrpkWrHm4aI/kF3C5RFs1j52BLgjr0ONLWiOlSzofPJ6HTFZMlCJrHTNlJ3ZJyTFQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798836898;
	bh=W7tPSX0SWEOgHEI2zgfyjJjT4Eh9hDQmeWmT1Oc0j4s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JS/HFJ8N+UMzUAlZCultrsQe9Yth6QJLA5pXnrOeTrA97Ld0gaZe6Z9oMKLVV8JAt
	 IpD/zTqU+jBsio3FX30Ful65+yWfMlz9Esy07zRU1Z9NqNMYCyUHPJslv3kQ+fMNjE
	 0efBgUNWFPvyvg5CQLqmIL/HEoVJc0vgrCaCFV+mro/6gRDTsMPnKohRqo69/6NBFH
	 i0AnUJHifQuF4uYyo5S7oD/qUqf5+s+ZQRsjtqbryghmHWp966Xcv6Q3enzSxmrgke
	 mIzlO3rbtAUI2CBgtkSshvZSZ4t6h94hzqs0bGKapfOVme2b/HL/wo/PoYAesEEHH0
	 PsSkeNkRKDeOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3F3B4058A;
	Fri,  1 Jan 2027 20:54:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7798D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 20:54:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B14AD400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 20:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l60aeH4SsSaT for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 20:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1CAA440076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1CAA440076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 20:54:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DCBC21A0184
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 20:54:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AA9B2608D0;
 Fri,  1 Jan 2027 20:54:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DD51911550051; Fri, 01 Jan 2027 21:54:49 +0100 (CET)
Date: Fri, 1 Jan 2027 21:54:40 +0100
To: Gleb Stepanov <gle8098mail@gmail.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
Message-ID: <azgSDiLPCCU8q_Fl@windsurf>
References: <20261116141523.64979-1-gle8098mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261116141523.64979-1-gle8098mail@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/jemalloc: add option to enable
 heap profiling
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 05:15:23PM +0300, Gleb Stepanov wrote:
> jemalloc's heap profiling is disabled by default and must be enabled
> at build time with --enable-prof. This patch adds
> BR2_PACKAGE_JEMALLOC_PROF enabling the feature.
> 
> To collect allocation backtraces, jemalloc 5.3 picks the first
> available backend in the following order:
> 1. libunwind unw_backtrace() (disabled by default)
> 2. libgcc _Unwind_Backtrace() (enabled by default)
> 3. gcc intrinsics walking frame pointers (enabled by default)
> 
> libunwind has to be requested explicitly with --enable-prof-libunwind.
> It is typically faster than _Unwind_Backtrace(), which is designed for
> rare C++ exception unwinding, while libunwind caches unwind
> information. Add BR2_PACKAGE_JEMALLOC_PROF_LIBUNWIND to use it, which
> is available when libunwind is enabled and defaults to y.
> 
> Signed-off-by: Gleb Stepanov <gle8098mail@gmail.com>

Thanks for your patch, which I have now applied, but after doing one
change. See below.

> +config BR2_PACKAGE_JEMALLOC_PROF_LIBUNWIND
> +	bool "use libunwind for backtracing"
> +	default y
> +	depends on BR2_PACKAGE_JEMALLOC_PROF
> +	depends on BR2_PACKAGE_LIBUNWIND
> +	help
> +	  Make libunwind the preferred method for collecting
> +	  allocation backtraces.

I've dropped this option and directly tested whether
BR2_PACKAGE_LIBUNWIND=y in the .mk file to decide whether to use
libunwind or not.

Reasons:

1. We more commonly use this kind of "automatic" optional dependency
detection in Buildroot

2. When we don't and we add a sub-option like you did, we "select" the
needed libraries instead of "depends on" them.

3. But switching to "select BR2_PACKAGE_LIBUNWIND" here requires
replicating all the Config.in dependencies from BR2_PACKAGE_LIBUNWIND,
and they are quite numerous

So instead, I reverted back to the simple solution of testing
BR2_PACKAGE_LIBUNWIND=y.

Thanks for your contribution!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
