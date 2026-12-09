Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE828606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 17:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HGyXRxgH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BEC760AB0;
	Wed,  9 Dec 2026 17:41:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A2XjaGWCF6fZ; Wed,  9 Dec 2026 17:41:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EFCE60A8F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796838111;
	b=gqcGlPWQ7tSk0h6DcdeILz8ymZVLXroGwpEjpOS8kj53fnGdpv7aFFXYHwzyDlFnPR1z
	 ZocA4IEzVNyU/31S5RZx/atIdAJELmEaXBpCaFoBc/5+d24E/oNwQLYSdsZzBau6UAN1h
	 A5ALJ4bY0oPrIFEJzllCamweFHCH0bLlIQRjNI+Cgm/Qj5RwFrAMgnHIt99UnE7CtlaNm
	 cX2KGLkr5kgJbWsErTzy+VHa61ytKA76kvtoxPQRCl6vb0UZHFxJimYSQ1Ua/t4bEYlxQ
	 eqRT0mxEQzLnYsl0AMZo0RpXA4q/8TvN6kM1JtBvGf+F+m7nr2wWIo5vkosw5PNPnFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=AA19wRFqm9vhVFT5kKG6Ho+O/lbtUK0pASmj93nrk9Q=;
	b=Kxe9LbNIQhegSxCcVGhTNTubZdoMI6EzevHrrXqPojB/7NzP3/QYZ7XBqJRJA0y0hlSZ
	 9Kx/t8x9mp7iTXATk4MtWNUFwKFs9mET/iTgUhyOZ3A3vkG1ubF2p8+jcR+Y5+fHgwx+5
	 P4CVbUc1FAUAb43p6jRqB4vEtTDLTA5iPjfV9IZQVN52mMfnxE4RpRRYboxXn+l2BOs+V
	 l0HxyJXK42nEdhqgfTajTZKFGApWYJ7GfgoVWH4ueuGTHbdkcvw2y4++S5UOtf1EUQWy3
	 PKHLnleWiHMP5h3ELt721cBh7CnBf32G+qmCX9/5ttaPpdi+rCdLgn/XKzKfXSTxjxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796838111;
	bh=AA19wRFqm9vhVFT5kKG6Ho+O/lbtUK0pASmj93nrk9Q=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=HGyXRxgHj+OirXuWWZMeft9ftEuBKB4a+w/UtMb3K6vNRjkEB93FNzXz2KpNuyN7c
	 XN1305HpFf5Jej6Y+GmOb6qHTnslgW4jttf14APEdsMAxBl9rHszHqzMFS4hUjbRXO
	 4+JPGxg3+4rd6eKJSGBZotSjVKnpc/7+NrfYDL9g+0+NB4Of508JNW7rZ2WY8VLwTB
	 1ilnV8mSa8LJmflkw5r0K6+3XutsBSTKCGnWc1JZHfQKfdHbjWAVZ1vqZJ538e3cPo
	 Cb5UZeWUcZ/0M15b+vuSDx6g8GFy76U4A2oibsQDvDo9z3Nzf/lKhlim+ZxrvDYGnr
	 +aXhCeydUnyVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EFCE60A8F;
	Wed,  9 Dec 2026 17:41:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AFD2317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 17:41:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0068C81216
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 17:41:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JgAn2_ujjanY for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 17:41:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93B4A81211
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93B4A81211
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 17:41:47 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 455DB2C8530B;
 Wed, 09 Dec 2026 18:41:45 +0100 (CET)
Message-ID: <9ab208e0-e799-4517-a9e3-a22a263ff87d@bubu1.eu>
Date: Wed, 9 Dec 2026 18:41:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Knight <git@jdknight.me>, buildroot@buildroot.org
References: <20250701152609.1890-1-git@jdknight.me>
Content-Language: en-US
In-Reply-To: <20250701152609.1890-1-git@jdknight.me>
Subject: Re: [Buildroot] [PATCH 1/1] package/rpm: bump to version 4.20.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,
sorry for the long delay. I've applied this now with some changes. See 
below. Some of these weren't exactly trivial, but I also didn't really 
want to come back after 20 months with a changes requested review :).

On 7/1/25 17:26, James Knight wrote:
> The most recent release of RPM is v4.20.1 [1].
> 
> - As of 4.19, RPM uses the CMake build system; updating to support.
> - The rpm2archive tool is now a required component to build.
> - COPYING file was updated [2] to new address; no license change.
> - The removed patch set is part of this upstream release.
> - Adding a patch to deal with a CMake setup issue (fixed upstream).
> - Adding a patch to support musl without brace expansion support.
> 
> [1]: https://rpm.org/wiki/Releases/4.20.1
> [2]: https://github.com/rpm-software-management/rpm/commit/593d94ddc490a424eef31cbcf90d4ca659448354
> 
[...]
> 
> diff --git a/Config.in.legacy b/Config.in.legacy
> index 23d7da13b4..0a2db9dd76 100644
> --- a/Config.in.legacy
> +++ b/Config.in.legacy
> @@ -146,6 +146,12 @@ endif
>   
>   comment "Legacy options removed in 2025.08"
>   
> +config BR2_PACKAGE_RPM_RPM2ARCHIVE
> +	bool "rpm2archive option has been removed"
> +	select BR2_LEGACY
> +	help
> +	  rpm2archive is no longer optional in upstream.
> +

I removed this legacy handling. It triggers a legacy config error for 
exactly the configs that are not affected by this option being removed 
and there's no way to invert the logic here.

I added a small note into migrating.adoc instead.

>   config BR2_PACKAGE_LIBWEBSOCK
>   	bool "libwebsock has been removed"
>   	select BR2_LEGACY
[...]
>
> +
> +ifeq ($(BR2_PACKAGE_ELFUTILS),y)
> +RPM_DEPENDENCIES += elfutils
> +RPM_CONF_OPTS += -DWITH_LIBELF=ON

I added -DWITH_LIBDW=ON/OFF handling here, it's provided by elfutils as 
well, so the previous autotools version autodetected it correctly. You 
had it force disabled in the cmake rewrite.

> +else
> +RPM_CONF_OPTS += -DWITH_LIBELF=OFF
>   endif
>   
>   ifeq ($(BR2_PACKAGE_LIBCAP),y)
>   RPM_DEPENDENCIES += libcap
> -RPM_CONF_OPTS += --with-cap
> +RPM_CONF_OPTS += -DWITH_CAP=ON
>   else
> -RPM_CONF_OPTS += --without-cap
> +RPM_CONF_OPTS += -DWITH_CAP=OFF
>   endif
>   
>   ifeq ($(BR2_PACKAGE_LIBGCRYPT),y)
>   RPM_DEPENDENCIES += libgcrypt
> -RPM_CONF_OPTS += --with-crypto=libgcrypt
> +RPM_CONF_OPTS += -DWITH_OPENSSL=OFF
>   else
>   RPM_DEPENDENCIES += openssl
> -RPM_CONF_OPTS += --with-crypto=openssl
> +RPM_CONF_OPTS += -DWITH_OPENSSL=ON
>   endif
>   
> -ifeq ($(BR2_PACKAGE_GETTEXT_PROVIDES_LIBINTL),y)
> -RPM_CONF_OPTS += --with-libintl-prefix=$(STAGING_DIR)/usr
> +ifeq ($(BR2_PACKAGE_LIBICONV),y)
> +RPM_DEPENDENCIES += libiconv
> +RPM_CONF_OPTS += -DWITH_ICONV=ON
>   else
> -RPM_CONF_OPTS += --without-libintl-prefix
> +RPM_CONF_OPTS += -DWITH_ICONV=OFF
>   endif
>   
>   ifeq ($(BR2_PACKAGE_LIBSELINUX),y)
>   RPM_DEPENDENCIES += libselinux
> -RPM_CONF_OPTS += --with-selinux
> +RPM_CONF_OPTS += -DWITH_SELINUX=ON
>   else
> -RPM_CONF_OPTS += --without-selinux
> +RPM_CONF_OPTS += -DWITH_SELINUX=OFF
>   endif
>   
>   ifeq ($(BR2_PACKAGE_PYTHON3),y)
>   RPM_DEPENDENCIES += python3
> -RPM_CONF_OPTS += --enable-python
> +RPM_CONF_OPTS += -DENABLE_PYTHON=ON

This was by far the most annoying part. The python bindings didn't 
install correctly because the cmake FindPython module doesn't handle 
cross-compile setups it seems. And nothing else in buildroot seems to 
have run into this exact problem before. Other cmake packages we have 
expose an override switch for the python installation path, which would 
simplify this but rpm unfortunately doesn't.

I've borrowed the workaround that OE does here (and we partially do in 
other packages), by setting some magic internal python env variables, so 
the cmake module which runs the host-python interpreter finds the 
correct install path.

[...]

See the resulting commit here: 
https://gitlab.com/buildroot.org/buildroot/-/commit/685483a639839471b8387560c9702ebf9dbc09a8

Thanks for your contribution!

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
