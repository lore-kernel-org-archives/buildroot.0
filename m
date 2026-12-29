Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0576E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s8VwEKJN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C03B9404F5;
	Tue, 29 Dec 2026 21:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uUWtdJuA4M1R; Tue, 29 Dec 2026 21:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BD8434051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578159;
	b=s1OhXEiDcFade+sCRcN2qDr/pI0K8NInCUOJ5w5fk/CXqMFtEigEy2w7m1Slyff041XR
	 T6ylMJluilAfhxgpMJ6CG0uewV6dXnzWkKvFjCN+bkY9iQWJFkORNg71JqvKgU3cTPw5c
	 UXjzNfyIOuYDOFN7mtaUI1OwGxZCkBbsC3mlX74u5wv9PoU4BDnNuB3V9qTwdEkWB3Ce+
	 rTaqbN6Pj4yDYwPOi9uy6ZsgjO9tYU6DynMHHfxpfVmlJgi/iVMupcUGdqqnzDtsaLS6p
	 Yus4RUGbWEPqXkw8EY5Xq281MhI+QnXO85+Cg+T2fjfy2fbHQGt1T9siu11bUCWQV9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EtcBZgwD98JT4lz8tj6b8DVwT3vz8P4HX4j96t2SLdk=;
	b=YP1NnND180VerwsgINRF2Q7VQXnwFGDE//XUBc5+Qq5566vZSOZgeMadpBKlem8t1dEM
	 izD9bd8v5mG7TzTJlXZQpc8ZfYQh+HPdPLV030JrQpKOHJnsHTP17dg5JP/BKr8IcdNgN
	 kyzKGMb5c+TbBOKEopI3/1wktziCatiMQuoOQ5NmC4TqLh+I70R7rcFypE+mD1OSMk85z
	 P0YWWVVoCovY3ifiHRdXOjKLW36qyb52TpDnBHJlPLMx3bCHQc6YaND6VL9TEXKSjWohA
	 14h/M2D9k13sNN5+VAMR9HgPh/gVruAaUYQgLpTg7maccOsSdLixFGhLvT/2v1eWhrQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578159;
	bh=EtcBZgwD98JT4lz8tj6b8DVwT3vz8P4HX4j96t2SLdk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=s8VwEKJNP1/rOIHuZbm8mBkaMbwO0aRn8FIBV/SqfK0h8I/YmslLITObqKAU1w7zx
	 t6aKNZWw/0Y1NJiQdez3emVs/i1PS7wPOoyzDM9G8JvXUvXVB21rkK6iNRbLcoB32X
	 e5tFbC8kIBaNYqi7In9oOjt8dVtLHPVvYF0eMBEso3aZ2viBMTF5dbNAhHsxCuFAVX
	 TUpMDlYO7+llk5vfMKlB89H8ZKvt0nzEq3ZH14S4aDmLGL1B5UAuY/fKpGe9KmB0f2
	 p/MJM5gsdD3KZkucdM4fS78X6DsD4rOqvo+C/RxI5RYbZ+mJaZvS+nQduYaS1uLC51
	 4ZnEwqDUjeLkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD8434051A;
	Tue, 29 Dec 2026 21:02:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34C852F5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:02:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 10D2C808C5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N-nQdbhTJRdF for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F2AD7808C1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F2AD7808C1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:02:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9FF0CC1BDDE;
 Tue, 29 Dec 2026 21:02:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5274F604CB;
 Tue, 29 Dec 2026 21:02:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3BA8711550051; Tue, 29 Dec 2026 22:02:32 +0100 (CET)
Date: Tue, 29 Dec 2026 22:02:31 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQfgpWU_eDh54g9@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-7-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-7-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 07/11] package/seatd: bump to version
 0.9.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Sat, Dec 05, 2026 at 03:03:05PM +0100, Thomas Devoogdt wrote:
> Release tag:
> https://git.sr.ht/~kennylevinsen/seatd/refs/0.9.3
> 
> The new libseat backend calls fork(), so the package now needs an MMU.
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

Applied, but after fixing a few things.

> diff --git a/package/seatd/Config.in b/package/seatd/Config.in
> index 5473b237cef..c7ea750f377 100644
> --- a/package/seatd/Config.in
> +++ b/package/seatd/Config.in
> @@ -1,5 +1,6 @@
>  menuconfig BR2_PACKAGE_SEATD
>  	bool "seatd"
> +	depends on BR2_USE_MMU # fork()
>  	select BR2_PACKAGE_SEATD_BUILTIN \
>  		if !BR2_PACKAGE_SYSTEMD_LOGIND && !BR2_PACKAGE_SEATD_DAEMON
>  	help
> @@ -21,3 +22,6 @@ config BR2_PACKAGE_SEATD_DAEMON
>  	  Build the seatd daemon and support for it inside libseat.
>  
>  endif
> +
> +comment "seatd needs a toolchain w/ MMU"
> +	depends on !BR2_USE_MMU

No need to add a comment about MMU dependency, it's an architecture
dependency.

> diff --git a/package/weston/Config.in b/package/weston/Config.in
> index 0cf20670e5b..78890ae4105 100644
> --- a/package/weston/Config.in
> +++ b/package/weston/Config.in
> @@ -1,10 +1,11 @@
> -comment "weston needs udev and a toolchain w/ C++, locale, threads, dynamic library, headers >= 5.0"
> +comment "weston needs udev and a toolchain w/ C++, locale, threads, dynamic library, MMU, headers >= 5.0"
>  	depends on !BR2_PACKAGE_HAS_UDEV || !BR2_TOOLCHAIN_HAS_THREADS || \
>  		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_0 || BR2_STATIC_LIBS || \
> -		!BR2_ENABLE_LOCALE || !BR2_INSTALL_LIBSTDCPP
> +		!BR2_ENABLE_LOCALE || !BR2_INSTALL_LIBSTDCPP || !BR2_USE_MMU

The correct way is:

@@ -1,4 +1,5 @@
 comment "weston needs udev and a toolchain w/ C++, locale, threads, dynamic library, headers >= 3.0, wchar"
+       depends on BR2_USE_MMU
        depends on !BR2_PACKAGE_HAS_UDEV || !BR2_TOOLCHAIN_HAS_THREADS || \
                !BR2_TOOLCHAIN_HEADERS_AT_LEAST_3_0 || BR2_STATIC_LIBS || \
                !BR2_ENABLE_LOCALE || !BR2_INSTALL_LIBSTDCPP || \

Also, you forgot to propagate this dependency to wlroots reverse
dependencies, such as cage and sway.

I've applied after fixing those issues.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
