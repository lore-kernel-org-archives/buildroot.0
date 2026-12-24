Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58537606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l6jLU0xB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 960C980F32;
	Thu, 24 Dec 2026 15:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZtUjf8Iie2K; Thu, 24 Dec 2026 15:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9D49480F2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798127311;
	b=W+m7Lb0tRs7UpVktniCuVFpIV/6cGvpOacw2h306fbN9uX/Z2PorCw5rjj3DWgB9c+ke
	 EeAPtPPVfdiiLM6ypT+MATYSFO+oPuXnVtBHJK3SJojyKvCb/KCJ//uogdc/NtIjNh5is
	 saiuczFRwYafraSOvw4QTiy0IhG4DRjU1uWKbreiVKds9ATO7ynAWIhfDUoL1UcwG9kDi
	 dBAfE4uwjwbsLJv0qhlPSlKWnbu52cDnozfcwe6tz2HjSsTx4dQ7uzk1HydgIxXPE3XcL
	 Kga+PfUe/Yq+YVuqty8mifXBzYR3vqEYxD/chd+91J1ExKdiwULdM9vCxtLyxFP2k5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798127311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dJYqhUGt306RIrmgvRggfrZseohnBJdmbfkCgvwRfM0=;
	b=o5y3xzW7IOzEOhuOOd+h6241yM7KbrZYEWVBP/bO5IEVg4Nx/nunPV34FCcpkw4maVK4
	 llpREKcmK90qjL0DqddSPZYgktCymwoIlALxETlxxyFDNSvMUyMgq30z6rOEKDNniPj/u
	 Kuc/wFfHbs+2RwpnP/2xBQKBvwR8IUSEMuxcZGY8PrWcCsC9rxT1zBJTBRgr/x92xRTl6
	 1x8W+/f5Qe7d90LFQZcGBSvDMprHD07AjxWHAAgrqnpBHwp0GprBq68QwKp3dcbFlbJ/e
	 CgxeX+DOQjGx1SoD5B3fZUudFtUgX9VPK/OguAheUo0KBRqQ2knmXY+5oYIFs5mytDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798127311;
	bh=dJYqhUGt306RIrmgvRggfrZseohnBJdmbfkCgvwRfM0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=l6jLU0xBSle1MUAUzNmbp8qXVKE0xBqpOo+trX9kdddQwHiAx4XlVPn+7b32l1v/Z
	 H7n5ElozKpQZb9ECyJBJEawzTbi8B8kxc1OU2to/FIvKwBQrH5HVTlaZtnKEVFDGig
	 KwGk+nkCXX/QfYTUFrYmSOzoIp8egs/gWAKsp2b09JpEwkM7sWj01wz0CSs/D/ORJ9
	 Lpryiv1RAaAXxhYIkqMGU/mhGFh50SRmpdOWaU1FH14ct92zzRsNEBaeG+4RUqxCrG
	 UTnBtOZFDhWnySvmwTeTTjbcOjCsmSyDS6ROFSewvn/r+EsJ+eTHoa5L0xMLVnLbW6
	 F87s1YpSvWUFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D49480F2C;
	Thu, 24 Dec 2026 15:48:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DF3DA389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:48:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D097D405B7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:48:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGvuAtH8OuNu for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 15:48:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 584C5402CB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 584C5402CB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:48:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B8E5DC0D61D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:48:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 612DC608A0;
 Thu, 24 Dec 2026 15:48:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9AD12115500CF; Thu, 24 Dec 2026 16:48:15 +0100 (CET)
Date: Thu, 24 Dec 2026 16:48:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <ay03DW8HBDM4FuJE@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <79b051bb5d8cf3114367776a67cd359054a0c65c.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <79b051bb5d8cf3114367776a67cd359054a0c65c.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 5/9] package/libkcapi: fix build with older
 host compilers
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

On Wed, Dec 23, 2026 at 12:17:06PM +0100, Giulio Benetti wrote:
> The bundled AX_PROG_CC_FOR_BUILD macro reuses the C standard option
> cached by Autoconf for the target compiler. This can pass -std=gnu23 to
> a host GCC that only supports -std=gnu2x.
> 
> Pass HOSTCC directly to make for the docproc host utility.
> 
> Fixes:
> https://autobuild.buildroot.org/results/623dd25e889971e6c3fedf36866ff1bc2fda7914
> 
> Fixes: a6e8c07a330a ("package/autoconf: bump version to 2.73")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
>  package/libkcapi/libkcapi.mk | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/package/libkcapi/libkcapi.mk b/package/libkcapi/libkcapi.mk
> index a113eb7b01..85ef2d236c 100644
> --- a/package/libkcapi/libkcapi.mk
> +++ b/package/libkcapi/libkcapi.mk
> @@ -16,7 +16,11 @@ LIBKCAPI_CONF_ENV = \
>  	ac_cv_path_DB2PS="" \
>  	ac_cv_path_XMLTO=""
>  LIBKCAPI_CONF_OPTS = --disable-werror
> -LIBKCAPI_MAKE_OPTS = CPPFLAGS="$(TARGET_CPPFLAGS)"
> +# AX_PROG_CC_FOR_BUILD reuses the target compiler's cached C standard
> +# option, which the host compiler may not support (e.g. -std=gnu23).
> +LIBKCAPI_MAKE_OPTS = \
> +	CC_FOR_BUILD="$(HOSTCC)" \
> +	CPPFLAGS="$(TARGET_CPPFLAGS)"

We're already passing CC_FOR_BUILD at configure time. I'm really
surprised that this is the behavior of AX_PROG_CC_FOR_BUILD. I have
not been able to reproduce the issue on my side (-std=gnu23 doesn't
get added). Do you have a reproducer scenario?

I _think_ that the issue is probably with the AX_PROG_CC_FOR_BUILD
implementation, and perhaps updating its implementation to the latest
one in autoconf-archive might fix the problem?

Could you have a look?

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
