Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F137606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 12:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nTH2mnDq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DED044046D;
	Wed,  9 Dec 2026 12:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ji1tf07eM0Al; Wed,  9 Dec 2026 12:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD7CA40412
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796820954;
	b=pJ9DpQZqb2pVodG0bnUPiqHRC+aIEm/oODmRb9ZBrS6wqjThnWBNYyOnRFheBGN3m2MI
	 KXxvloL78XV7E6/JX1iNKxeWNLAVDH+cRfHvEew9I+iQ9EuoFLuRn/TMHW4qW0MK+lv97
	 aiowP8ByhOgRCz/QM3oFE6oaFPYlg0i3kx3qXkjN+hfgnkxRoelI+ZMGb8JxD5tPug6g6
	 ax4sIoDAgNIvqFnmi6VLsLah4demPyBdLDWYRrHlo1aZHh68ZVZyq2Xigj/XUQRD8yBTW
	 KgpAMI3p8cRjkmsLNwRvFvXJewCidiKi75tOuwX5p1ap11NfjwXz8s9oJCnv59lnDEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=2Zk8PiH8ao/AgmjvgUSyZcUFz9Z+8DUiuGsDLrRe6Gw=;
	b=HROTUY+TcA2jdygMuPtPlg8P0MgJz3WVp/fDqhkhs42oT3bPRbihj+d0a8Vo8CWQ/OR+
	 CzTp7ZSm4v8t0cxsQyoZKeKXEauD8zHKc+FdqKuvWTw5+/okRMpfA+XQNBV7WFfuD8Po9
	 r/2MvpZhnINLt3u2kg0J30EdiSFRU0lILjcrtxl0ggJxDtgZIdXVe3QNggOpMB0C30kBj
	 GU5cuaOmGirKRhB09fd5GFtRYud1jPnk8ASqZkML++CbPqO0ANOaCY+CrXPaW5Yxuo3ly
	 ED2qGu1SewB8bX17uQLrP1U9nM7CHTzVFFA9WDRh50kpk9vLH8+sSjtRfSgROVmfoBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796820954;
	bh=2Zk8PiH8ao/AgmjvgUSyZcUFz9Z+8DUiuGsDLrRe6Gw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nTH2mnDqFkehblIF12aKkan7mwqhtHe6sdKEeOVjkvc5o65sWnhATf7Hpv4qXkCBg
	 q6pOqzxOfF+zFwrx2/4YYN0CFcSLhn4UIOwzgIsctJ5+G4wvgdu3vlys6q9HdLpQ31
	 6QRqNWkutDqBtxppB4zfLoOLvDnO4sv1u1K2aOycnzCSWp8wWLfnvfWlxRwd+5XuaI
	 XXDIq8CGJ4Wa2uEFeuIx3XmmjZGsM4xUNCNqVBXg6/HrM6UQ0/Dec7v2PZMOPwt7oD
	 Mcth2/MwKbRm4ud7l5YYxxZQVJeI//ZuRHjOeDyzsHP6tTuMR35xLt2xWyapwsdFrG
	 HLP4GyBjdwYwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD7CA40412;
	Wed,  9 Dec 2026 12:55:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 18C271C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:55:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0A82E40412
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:55:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Svip431oivep for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 12:55:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D7B6402E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5D7B6402E7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:55:49 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796820947; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:FLjYTX/iyQ3msNxODiAspOuB5sK3
 oWyUra1+8IinP+uRsKhqGs5aVrfAB2TUYwmlaVOMbftI7hjKks+46FEdJ2aN70BwOL4w4+thdNH
 0vJEH2O/6t5W5w7sO70Pg8zowgP3PufbUmrElvWXSmA/DpROTC+vtTUCh51KoB3G9iG6xz4qTsQ
 NKGU3tWE95BBymuq3fVzPPzD8mUMv5V8RyL16OZD/4kE7nN4Ih2wwxWqfLmricBsyepe4d/jYYs
 e27EbEeXFhb687zXO8ZzXhTk9kDkQm4HGe88G2BUKRxIdsSHbuwp6U2IDP2UO8CMlqH9FjrMqiZ
 +vM9qfxZHqh2Hg==;
Message-Instance: m=1; h=sha256: uABmKkXueatfYujvoQ77PJaApCiSDGZPaSnb/41tWEw=:
 kU2YLw3562DN5bG3PwlDMXadKYPm5LBEwn8bFOWNQcE=, sha512:
 mIptt4X+CJd3M6BuTGJmuPm/gOXq1xciubA0u/MAnsuD71V3DFT/Jf150AB+PGeAtE0KiTMxDivw8kTCwDZ2Tw==:
 0P6QzugXBlSwDd4LP1faTcbF6zB3QMrJTFb+N/2cbMPMCA4K9CsL/2muqPtp8kAbWsqia4TkNToz3a/6he9zPQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1McYCl-1y9Dqv1dWv-00iT8p; Wed, 09
 Dec 2026 13:55:44 +0100
Message-ID: <474a4317-c419-4513-80ec-0f90588f8c86@gmx.de>
Date: Wed, 9 Dec 2026 13:55:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
References: <20261206175902.235188-1-buildroot@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261206175902.235188-1-buildroot@bubu1.eu>
X-Provags-ID: V03:K1:afv2Aeo8VrFXlLzcCS8zQI+O4iQXeFWEhyrjpQMblfStdGaHkc5
 It0Ym/RpOK7wtxK1+P3wzgN9DfqCEuSycAKIhgut4+vAQ4lfsDqLyXqFUKeYs6hnKzrX7+b
 MWdayeCMx7qwxtKTkgKBbX4vxmYp7CGR+cYU25VpY5t8bvm+oqYB2y7TvaVWhVVkCtQ/Zl8
 w6niphHGktzoLrwWhPGMw==
UI-OutboundReport: notjunk:1;M01:P0:TVKkJCh86+8=;PA5rnOUmVhdYBlpXUzF7LnmsFmc
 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
 9scfpv
Subject: Re: [Buildroot] [PATCH] package/tpm2-{tss,
 tools}: fix Kconfig logic for OpenSSL and mbedtls
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 06.12.26 um 18:59 schrieb Marcus Hoffmann via buildroot:
> When both openssl and mbedtls are enabled, tpm2-tss.mk prefers the
> openssl backend, but Config.in forced
> BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL only when mbedtls was disabled. If
> another package enabled BR2_PACKAGE_OPENSSL with LibreSSL as provider,
> tpm2-tss was built against LibreSSL and failed:
> 
> src/tss2-esys/esys_crypto_ossl.c:566:26: error: implicit declaration of function 'RAND_OpenSSL'
> 
> Instead we force BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL whenever
> BR2_PACKAGE_OPENSSL is enabled, matching the backend selection in the
> makefile.
> 
> We also flip the dependency on FAPI support from !mbedtls to openssl,
> which now allows building fapi support when both mbedtls and openssl are
> selected.  This was unavailable previously even though the build already
> selected the openssl backend in that case.
> 
> And finally this makes the dependency on not mbedtls in
> BR2_PACKAGE_TPM2_TOOLS_FAPI redundant because BR2_PACKAGE_TPM2_TOOLS
> already selects BR2_PACKAGE_OPENSSL.
> 
> Fixes: 5394df640091 ("package/tpm2-tss: add Mbed-TLS crypto backend support")
> Fixes: https://autobuild.buildroot.org/results/25c/25ccfe3c614851d4b11b7f0a4b6f8c4e87bc62a2/
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thank you!

> ---
>   package/tpm2-tools/Config.in | 5 -----
>   package/tpm2-tss/Config.in   | 8 ++++----
>   2 files changed, 4 insertions(+), 9 deletions(-)
> 
> diff --git a/package/tpm2-tools/Config.in b/package/tpm2-tools/Config.in
> index abe6aa5689..0dcf176dfd 100644
> --- a/package/tpm2-tools/Config.in
> +++ b/package/tpm2-tools/Config.in
> @@ -26,16 +26,11 @@ if BR2_PACKAGE_TPM2_TOOLS
>   config BR2_PACKAGE_TPM2_TOOLS_FAPI
>   	bool "fapi tools"
>   	depends on BR2_TOOLCHAIN_HAS_SYNC_4
> -	depends on !BR2_PACKAGE_MBEDTLS # tss-fapi
>   	select BR2_PACKAGE_TPM2_TSS_FAPI
>   	help
>   	  This option enables Feature API (FAPI) support in
>   	  tpm2-tools. The FAPI tools are prefixed with tss2_.
>   
> -comment "fapi-tools not supported with Mbed TLS backend"
> -	depends on BR2_TOOLCHAIN_HAS_SYNC_4
> -	depends on BR2_PACKAGE_MBEDTLS
> -
>   endif
>   
>   comment "tpm2-tools needs a glibc or musl toolchain w/ dynamic library, wchar"
> diff --git a/package/tpm2-tss/Config.in b/package/tpm2-tss/Config.in
> index f4bd8c3cdb..66088acc33 100644
> --- a/package/tpm2-tss/Config.in
> +++ b/package/tpm2-tss/Config.in
> @@ -2,7 +2,7 @@ config BR2_PACKAGE_TPM2_TSS
>   	bool "tpm2-tss"
>   	depends on !BR2_STATIC_LIBS # dlfcn.h
>   	select BR2_PACKAGE_OPENSSL if !BR2_PACKAGE_MBEDTLS
> -	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if !BR2_PACKAGE_MBEDTLS
> +	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if BR2_PACKAGE_OPENSSL
>   	help
>   	  OSS implementation of the Trusted Computing Group's (TCG) TPM2
>   	  Software Stack (TSS). This stack consists of the following
> @@ -37,7 +37,7 @@ if BR2_PACKAGE_TPM2_TSS
>   config BR2_PACKAGE_TPM2_TSS_FAPI
>   	bool "FAPI support"
>   	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # json-c
> -	depends on !BR2_PACKAGE_MBEDTLS # configure: FAPI has to be compiled with OpenSSL
> +	depends on BR2_PACKAGE_OPENSSL
>   	select BR2_PACKAGE_JSON_C
>   	select BR2_PACKAGE_LIBCURL
>   	select BR2_PACKAGE_UTIL_LINUX
> @@ -55,9 +55,9 @@ config BR2_PACKAGE_TPM2_TSS_FAPI
>   	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_FAPI_v0.94_r04_pubrev.pdf
>   	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_JSON_Policy_v0.7_r04_pubrev.pdf
>   
> -comment "FAPI not supported with Mbed TLS backend"
> +comment "FAPI support needs OpenSSL"
>   	depends on BR2_TOOLCHAIN_HAS_SYNC_4
> -	depends on BR2_PACKAGE_MBEDTLS
> +	depends on !BR2_PACKAGE_OPENSSL
>   
>   endif
>   
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
