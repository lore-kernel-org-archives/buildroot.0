Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E5E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 20:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B7o1T/hh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB4D1409F1;
	Fri, 25 Dec 2026 20:55:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3gaocW_DUef3; Fri, 25 Dec 2026 20:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3544B406ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798232150;
	b=X/BvrGzsFuaoQI3/vJjhlQG9X11ijjXZ0V2iPu3xZIHGKl6sHinIiNU7lrJjUtwUJSK/
	 r4zXilnLeLkt2T5FKZb//K+JKVKvtKphJB2M9JMF/2Zane3IWGX1ju8ENKcPinRHofAbI
	 JSUvipFpM8TsYAslDAh1sjMGc9xAvgFretOeYSTn6dd0uHkaTHG4npxEKrvSREUZKlfrI
	 iBTLq+9pCKRuObtLgdUvNFdC49PZUPfGwO4tl7K6V0pJ3EVxUy79XrGSPeQmEAMC2opNI
	 Ts8vIw095EHrv7gGFdrXA41wsWyf0buSF0T89zOHAs0GcOLBW6KwnGw3715AU/NyetQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798232150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rJRspqUD4lmaDznrtqCKKg9OYBSNVxoplq1VE9jk4+E=;
	b=sEPyJb+/rk6hHlJQTQv8dBvband2S668MWAozLRW5t8lt5OtylixY6+IH18+PG91accy
	 dSwrNqobXK0cOp+Awcn1iTRqP8ihCCo6z5M4fQjprn5vi0f3Uvm7w54TxTNFE+PfgHsln
	 ++9YB8i9I5KL/GHMkVilZ1YxFGgR9RwNvG69vDe81xD4wwjjxBs+rxtOaiicTFjl1VB0L
	 G2nFARDSasgWyVzUzBMT4wx1tolRm0jcRLs/kCkexnX0Uvty19rcZQMvNjdgsj/JX2e3a
	 axNVhZNiJmnivuQwgY1pgWFDo19NSX4/vW8jjZgqdcVqmS+PXXudA7L7zxYcmUJaVUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798232150;
	bh=rJRspqUD4lmaDznrtqCKKg9OYBSNVxoplq1VE9jk4+E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=B7o1T/hhemiX9YiBc09T4TwoTIgmlklascaU26v2qutN5daY7fl+IpMW164O4sH32
	 cl91IDZpNCACpFk90fE/wxRE8XDCFiymietxJDJBY173+SQ258n+dIdZ2/pil+AY7R
	 3mwRs1xTNO9wBZkOCTDcc/sKYNU4eH552LAcfZHJcIgYK+2blyuc2Ew24U1EeXTDuP
	 K+p2Am96umlj82oCe5Fe8DWVfhEEB5xKSUgqYyIqL3YgtsYZ5g504jkiQ7EKqyZgEE
	 3quTsUPgLopdfNLRck/OHJhgAsJ6pSmsRGTicnBxyIos0ngvJAHLSSkJmzOpvY3Ffo
	 sNLE74WGN8enQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3544B406ED;
	Fri, 25 Dec 2026 20:55:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 08A56389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:55:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E3C4560649
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:55:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ecFTRzGcOIft for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 20:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0AF006063E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0AF006063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:55:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 480061A1C15
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:55:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0EE1C602EC;
 Fri, 25 Dec 2026 20:55:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F204E11550051; Fri, 25 Dec 2026 21:55:41 +0100 (CET)
Date: Fri, 25 Dec 2026 21:55:40 +0100
To: Andreas Mohr <and@gmx.li>
Cc: buildroot@buildroot.org
Message-ID: <ay7Xa6W74AWcO6ZB@windsurf>
References: <20261225182204.10120-1-and@gmx.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225182204.10120-1-and@gmx.li>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH/next v4 1/1] package/cryptsetup: add argon2
 implementation choice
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 06:22:04PM +0000, Andreas Mohr via buildroot wrote:
> Support argon2 implementation choice for less dependency and lightweight builds.

Could you provide some numbers? libargon2 has no dependency, it's a
generic-package, so it doesn't even need to build anything in terms of
build system.

So what is the actual motivation for this? Do you see a sizable size
difference? Build-time difference? Performance difference?

Indeed, we generally try to avoid using bundled libraries, so there
must be a strong argument/justification for us to use a bundled
library, and even more so to provide the choice between bundled and
unbundled.

> diff --git a/package/cryptsetup/Config.in b/package/cryptsetup/Config.in
> index 50fa2540ad..90e2fa4f09 100644
> --- a/package/cryptsetup/Config.in
> +++ b/package/cryptsetup/Config.in
> @@ -10,13 +10,38 @@ config BR2_PACKAGE_CRYPTSETUP
>  	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
>  	select BR2_PACKAGE_UTIL_LINUX_LIBBLKID
>  	select BR2_PACKAGE_JSON_C
> -	select BR2_PACKAGE_LIBARGON2
>  	help
>  	  This tool helps manipulate dm-crypt and luks partitions for
>  	  on-disk encryption.
>  
>  	  https://gitlab.com/cryptsetup/cryptsetup
>  
> +if BR2_PACKAGE_CRYPTSETUP
> +
> +choice
> +	prompt "argon2 support"
> +	default BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
> +	help
> +	  Use cryptsetup internal reference implementation to save space on embedded systems.
> +
> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
> +	bool "system library (default)"
> +	select BR2_PACKAGE_LIBARGON2
> +
> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL
> +	bool "internal reference implementation"
> +
> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_OPTIMIZE
> +	bool "internal optimized implementation"
> +	depends on BR2_X86_CPU_HAS_SSE2
> +
> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_NONE
> +	bool "none (not recommended for LUKS2)"

So apparently, libargon2 could be made an optional dependency, so that
would perhaps be relevant, i.e:

- Drop select BR2_PACKAGE_LIBARGON2

- In the .mk file, put:

ifeq ($(BR2_PACKAGE_LIBARGON2),y)
CRYPTSETUP_DEPENDENCIES += libargon2
CRYPTSETUP_CONF_OPTS += --enable-libargon2
else
CRYPTSETUP_CONF_OPTS += --disable-libargon2 --with-luks2-pbkdf=pbkdf2
endif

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
