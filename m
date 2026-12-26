Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3348D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fUqOShkk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0833840659;
	Sat, 26 Dec 2026 15:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZwl02BKFzBX; Sat, 26 Dec 2026 15:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14494405C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300269;
	b=TpFeoQWkOJLsBE5AE6yzJCxXIq0o3ZuBcSM9kUsnws90X3clRoqQ+s3iljfM2lm4QnP8
	 z6qtjxKq2GqiglDctwO2Ux86zC2+O7h42SOG8M/H3vHMVsFbT2pN6x1Pb0G8od85uLLeO
	 nML6khlLhX0TiV1Co/1p0MSrd0XL0NJjTOCNT7RCaMLijdW7V6/WlIMRyJCXLqzTNk1m/
	 r3sGyETaZy/8yQV9M+TU78OHwnEJqtLKOiYxvnc0TpPozpFJsOhtvn2wCYRGaV3KLot4p
	 gf+nyZLDtEFljml/tUBwOzbdWk9tau9Qd9tqdNw5RE3ic4HZzFlIEieB3xXQsJzs1Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DAbUgsHkVt0MXWpUCIPxtrEGs/4FIo65CdH546jmKyo=;
	b=aVO6uwEdXgH+fpHDcJ7jYZkrnZRK2DTVWJN3WLfrx7J+bR8OGPRLzFOLfJJyBhoXN9hF
	 DZyWc3+1aIS5wjpIz0L0fQogYdym49T9uaV0bRI7GW8xkAVCM8oOx0yopoohzZRvgEmnQ
	 0g8FwJ/nleFLbZJ9uX1xgrz9VUasz4L6vJn2LjHuT5c5rUOkU1t1eiT+3b2weN+0oC/Ok
	 NoVPIl66uRuj36UkNR/SnaVw6HCCJe2TedGd28anN98pWG7vVHSrIuJYf3g2ifJhM2uqT
	 XEP1/YiIYjb2Y58cgeMeqb+n5Ut8f/DkLn3U5KMVt93+cGaplYsnQyWen1t6wRaum7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300269;
	bh=DAbUgsHkVt0MXWpUCIPxtrEGs/4FIo65CdH546jmKyo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fUqOShkk9dLoPnhg+jEjiW+/NWt86USlnRpRUo4lWq9iM85LZRq/FVa2I3JcEVU7M
	 5bWMkoWIlq2g9Eb8bZKKAWlz28QuwDEC0pEDHdFic+VDJKc0iwrDOENzO9P1xk5IwX
	 jloA1G6/5aOgn1DjD/jR1m0OYNnDBYB430zLEUixoX7ql9fuXL194itQJ2CYBtASBl
	 vOoNdPaFlzuNIsHQKZv3nzvA1VfcpJHg9rad1+gcckZ8a1PpJ9cQ3DIJKGRWjCdFDV
	 XlE6i1nj8I6GtLJ8OcjvpiryF1cf6X5PX6NaGbNg8EVJ3XSbsji175sF30Y5Ujm4s1
	 pE/3fTlu/ygOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14494405C9;
	Sat, 26 Dec 2026 15:51:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D42175
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:51:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02D8D400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:51:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pMF5MRUv7zzc for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:51:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4DE0A40082
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DE0A40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:51:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5125A1A1C43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:51:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1CEAE608A6;
 Sat, 26 Dec 2026 15:51:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9968B11550051; Sat, 26 Dec 2026 16:51:01 +0100 (CET)
Date: Sat, 26 Dec 2026 16:51:00 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <ay_hiVcbTpBawl2x@windsurf>
References: <20261124104128.840156-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124104128.840156-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH next] package/openmpi: bump to version 5.0.11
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:41:28AM +0100, Yegor Yefremov wrote:
> Open MPI 4.1.8, the last release of the 4.1 series (January 2025),
> fails to build on 32-bit targets with GCC >= 14. In the internal copy
> of PMIx (and the ORTE rtc/hwloc component), find_hole() passes a
> size_t pointer to use_hole(), which takes an unsigned long pointer:
> 
> hwloc/hwloc.c:641:47: error: passing argument 3 of 'use_hole' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Fixing that is not worth it: the build then fails in ROMIO, where on
> 32-bit targets MPI_Offset is a 4-byte long while ROMIO's ADIO_Offset
> is an 8-byte long long. That is a real ABI mismatch, not only a type
> warning:
> 
> mpi-io/get_posn.c:55:33: error: passing argument 2 of 'ADIOI_Get_position' from incompatible pointer type [-Wincompatible-pointer-types]
> note: expected 'ADIO_Offset *' {aka 'long long int *'} but argument is of type 'MPI_Offset *' {aka 'long int *'}
> 
> Upstream no longer builds or tests 32-bit configurations and dropped
> 32-bit support altogether in the 5.0 series, whose configure script
> fails when sizeof(void *) is 4 [1].
> 
> So bump to the current 5.0.x release and make the package depend on a
> 64-bit architecture, excluding the MIPS n32 ABI, which has 32-bit
> pointers. This also covers the previous exclusion of 32-bit SPARC,
> and makes the MIPS32 Fortran cache file unused, so drop it.

So it means this version bump would have to be taken in our 2025.02
LTS release?

> diff --git a/package/openmpi/Config.in b/package/openmpi/Config.in
> index e64eb81c3e..911ccaa594 100644
> --- a/package/openmpi/Config.in
> +++ b/package/openmpi/Config.in
> @@ -1,7 +1,12 @@
> +config BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
> +	bool
> +	# Open MPI >= 5.0 no longer supports 32-bit builds
> +	default y if BR2_ARCH_IS_64 && !BR2_MIPS_NABI32
> +
>  comment "openmpi needs a toolchain w/ dynamic library, NPTL, wchar, C++"
>  	depends on BR2_USE_MMU
>  	depends on BR2_TOOLCHAIN_HAS_ATOMIC

BR2_USE_MMU and BR2_TOOLCHAIN_HAS_ATOMIC being architecture
dependencies, they can be moved under
BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS, simplifying the dependencies in the
comment and in BR2_PACKAGE_OPENMPI option itself.

> -	depends on !BR2_sparc
> +	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
>  	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL \
>  		|| !BR2_USE_WCHAR || !BR2_INSTALL_LIBSTDCPP
>  
> @@ -13,9 +18,7 @@ config BR2_PACKAGE_OPENMPI
>  	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
>  	depends on BR2_INSTALL_LIBSTDCPP
>  	depends on !BR2_STATIC_LIBS # dlfcn.h
> -	# from the configure script: "Sparc v8 target is not supported
> -	# in this release of Open MPI"
> -	depends on !BR2_sparc
> +	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS

You forgot to propagate this new dependency to BR2_PACKAGE_BOOST_MPI,
which selects BR2_PACKAGE_OPENMPI. The lines:

        depends on BR2_USE_MMU # openmpi
        depends on BR2_TOOLCHAIN_HAS_ATOMIC # openmpi
        depends on !BR2_sparc # openmpi

can be replaced by:

	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS

and also on the comment.

> +# Use the bundled copies of hwloc, libevent, PMIx and PRRTE, so that
> +# the result doesn't depend on which Buildroot packages are enabled.

Do we have a good reason for this? Indeed, we generally try really
hard to avoid using bundled libraries (to avoid duplicate code, to
make sure that when there is a CVE we fix it in one place instead of
many places, etc.).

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
