Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A552A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fyd+cURE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 750508100A;
	Thu, 24 Dec 2026 09:45:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mk1WVZOOUrMj; Thu, 24 Dec 2026 09:45:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8C10D810A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798105558;
	b=jE4yVuDEgYpfrwVk/SrHflE/FCUrQefxQVep4EI6ak2WqXR5gvaG9rG70lSdeaCnQsjA
	 jJm3j/UiQc1y39Y0sBTUwNECTlITY7vsY1yA7thLj/k2p98Qf8mJK0jn3meOtZAJy1UvP
	 gU+/FWZ46X0Bjc5LWi8c5LsrGB8JG0NDnz4iffKIR5ZeyMvyrLzQjTh0NMj7GwBaEaOSU
	 1ptcI3Hbs59wiH9edRyZ/zcD6/I/DYBS/01DdDXVjo+7PQPogCMlG59iESyeGvk12/Dob
	 Ggwce7TeGMqPFt8JDL9y3m0f+JSESdNqbf4mM6SpIxMN9gy1ghiKjRWNUDL5tTmhJEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798105558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wgQgesvJdmoW3lyLQBDUkuwCY3YFEl+28hkgtaKh7YA=;
	b=aHhk2b9YcU89KRXjuAOIpP1n41tOJnvjAnqkiw4CBMXA56eacOR+tb9w4ksF5WSina1Y
	 blgF/PQIx4kb/CU7tmQbONwZ/aXg2EwD9wOS3N2L8lleDtkmDxHglKg2KaPrt/EGQZ+PW
	 zkU5gYQTNbPMAHGf735d0Bra7SBSCDqYlo4ltQ7E7LrhTeLLoLSGdQFgJMaDupp3DO+3C
	 CFCoMzb/thtHTfVBd1v5Xoqa9Am4NIcPndTHSoyu5f7Xwbz3Q/JeLWwd85mSXbHK0SmWm
	 PrOAWb3RUIrg2w1EvVSzeycWonnQ6ROrPI1MhDejQ5uN1YW75aETV7T40k1pzfnd7KA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798105558;
	bh=wgQgesvJdmoW3lyLQBDUkuwCY3YFEl+28hkgtaKh7YA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fyd+cUREaieWNAfTgr13E+OpM7KY39FTe4NACGHBOxLAcp4s04KE60PKzEC79auix
	 s1jg935RT7TbzXtETg9rkY7jQmvCv3fi6+wec4+VlBRWicIzVIAntMWecfn5+3n2om
	 bWxyCMo/ykEXsTurQ8nc6NsVcX92U+i0sXoUNTJO5JtQpuWnc7q/6DXWZ0TB17dzWA
	 doOSZKc6QVxN5swJThwK2vNSAmZDOYBpj3aegKMIOTS9Gv2HlaQCEITmJZX4ZkKk08
	 ax+jEIDOqBwAk7xTLPM+GPN01GZNSv5/wWrjw8TEMeKhBvYk09drWiHKYwuoxOYLTM
	 2ywHOU3SLb5iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C10D810A3;
	Thu, 24 Dec 2026 09:45:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AFCD1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:45:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0B9C40D3C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NrNAqJNAkseh for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:45:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F0E8E40D32
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F0E8E40D32
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:45:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1AA761A1B1F;
 Thu, 24 Dec 2026 09:45:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DAB82604ED;
 Thu, 24 Dec 2026 09:45:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F2A10103C0F75; Thu, 24 Dec 2026 10:45:52 +0100 (CET)
Date: Thu, 24 Dec 2026 10:45:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzozL0S39KB2oh0@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <9630d34a20214b8681967eea28013246ff733888.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9630d34a20214b8681967eea28013246ff733888.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 07/10] package/libmemcached: fix build with
 libbacktrace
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

I believe I'm fine with the fix, but not too happy with the commit
message and comment in the .mk file.

On Wed, Dec 23, 2026 at 10:51:45PM +0100, Giulio Benetti wrote:
> On systems without execinfo.h, CMake's FindBacktrace can pick up
> libbacktrace when it has already been installed. This library does

libbacktrace provided by the C library?

> not provide the backtrace() and backtrace_symbols() functions used
> by libmemcached.
> 
> Depend on libexecinfo when selected. Disable the lookup otherwise
> unless the toolchain uses glibc, which provides the functions.

The explanation is not very clear overall.

> 
> Fixes:
> https://autobuild.buildroot.org/results/5712bca9275db3e991de389e5355ff7ce0e15a7f
> 
> Fixes: 7205df8a4f3c ("package/libmemcached: bump to version 1.1.4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
>  package/libmemcached/libmemcached.mk | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/package/libmemcached/libmemcached.mk b/package/libmemcached/libmemcached.mk
> index b72f127a1d..1ce7d0c939 100644
> --- a/package/libmemcached/libmemcached.mk
> +++ b/package/libmemcached/libmemcached.mk
> @@ -21,6 +21,14 @@ LIBMEMCACHED_CONF_OPTS += \
>  	-DCMAKE_C_FLAGS="$(TARGET_CFLAGS) -std=c99" \
>  	-DCMAKE_SKIP_RPATH=ON
>  
> +# FindBacktrace also accepts libbacktrace, which does not provide
> +# the execinfo.h API used by libmemcached.

Really the relationship between the comment and what's happening below
is not clear at all. The comment talks about accepting libbacktrace,
but then the first thing is adding libexecinfo to the dependencies if
it's available.

> +ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
> +LIBMEMCACHED_DEPENDENCIES += libexecinfo
> +else ifneq ($(BR2_TOOLCHAIN_USES_GLIBC),y)
> +LIBMEMCACHED_CONF_OPTS += -DCMAKE_DISABLE_FIND_PACKAGE_Backtrace=ON
> +endif

So overall, the fix sounds most likely good, but the explanations are
meh. Can this be improved?

Isn't the story like:

- libmemcached can optionally use libbacktrace

- libbacktrace can be provided by:

  - libexecinfo, as a standalone implementation independent of the C
    library. To support this case, we add libexecinfo as an optional
    dependency of libmemcached

  - the C library itself, but since libmemcached uses the backtrace()
    and backtrace_symbols() functions and those are only implemented
    in the libbacktrace as implemented by glibc, we need to restrict
    the detection of libbacktrace by libmemcached to glibc toolchains

?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
