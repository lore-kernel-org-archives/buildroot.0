Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C955606A68A
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=reynTRv7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F19E80C77;
	Tue, 29 Dec 2026 12:52:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id va723j2ma_hd; Tue, 29 Dec 2026 12:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E07780C6E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548776;
	b=i9pb2KxHIINTkeXchANJehaUYKS0lBdSwWF6Q1DnGGoRtxKngFM3a5T0qglNUptHcan9
	 IQB+Xyn1442LVv3eM5TSRzNyiaJcsK/nk4pt/WP6i/6vrIbV1yCVX8j1w9szrLY+XJmcT
	 uP87lQRAuzg62o72QtO2j6Lv2Pw6ZnVq2/rsN1Nu7tIouB6EPwiAVbPTSCQ10Lgyi9Sol
	 eDKhIhCk5XNXy+cantEwNKMbuIF0QZLUt1DdzNhiDqvlnkB3fdVXn/4TbpZWcRaFqdP4N
	 NZqKTObjHxrK6E8RmBLSIcAopQvcjyyhYGdXB9q0ySqRt/yp3X8/YFHja/Tj9slBsGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:In-Reply-To:References:User-Agent:Date:Message-ID:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1D984hI1AFTGMrTfzO3SySjv3lUQdZ0vR+p4c8ql41c=;
	b=XztWjLi0A0NmVkXYOVuQpYrnnb05JAX+0aW1Af5aZS2Xyv45iOaiY4LFnGf8BE7z9K0J
	 qPuqqG+u1ZwBqYG8w4Jm6Bw1t8CQfJqK/JmUpg2y23yWaDYRWkIlG5nO1a2NV4lcwh1Xp
	 e1f/DRoJgutEDG0QaSdCp4jhiFf+dEccKrcctSdnaGyEH8KLegsKpqEYI0pHmWZMSIQgw
	 qmWZrOCAlZ6hCnwSH8e8VB2cA/nKjRaijkmls9+BT4I2uHsrDbPEfKrbKceT5JlIYW3fC
	 EpfNBGddBVXkeubkidKLmBxgMGFAXopLMm5CnvszsXCxbR2DOaUSjuXB7OXIsbvl/6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548776;
	bh=1D984hI1AFTGMrTfzO3SySjv3lUQdZ0vR+p4c8ql41c=;
	h=To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=reynTRv7biyquAVmvK4aYg/VgRK9keQ++8XHIPz8q3hzQwIaLUtcTNAr8AzQ6lXrK
	 yI/6bby9AVbGbY26Au5p1Y7nfUHx0AmSgki+76g9DLsYjcuhHVLC4un2hDS8EJS2P6
	 8mLlHGReG5krZ/FaqmAgsTnA4KrsL4DGYG0oNi7Lw9Yih3ZU7nfeDqvSIKLmhBF6/I
	 3EZZr5O0SSbt3P+qVsHk2LpdNljvx6GGiLJheDmp/aoNBGFq8iPpQ7MH96v+9iYle0
	 RsQCZg0gpVw2BnfdA8pM6Q2SXmrEYUjvVxVWXhXxKoj2HxQVYdDFxnEzWqcbwkUMfb
	 EfdIK4WD3KWZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E07780C6E;
	Tue, 29 Dec 2026 12:52:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C07C0296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A661E400CC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vrb8L5IZ3HKe for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 97F7F4006F
Received-SPF: Permerror (mailfrom) identity=mailfrom; client-ip=84.110.109.230;
 helo=mail.tkos.co.il; envelope-from=baruch@tkos.co.il; receiver=<UNKNOWN> 
Received: from mail.tkos.co.il (wiki.tkos.co.il [84.110.109.230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 97F7F4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:52:53 +0000 (UTC)
Received: from localhost (unknown [10.0.8.2])
 by mail.tkos.co.il (Postfix) with ESMTP id 0E3604403F3;
 Tue, 29 Dec 2026 14:51:59 +0200 (IST)
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261229122629.3921987-1-angelo.compagnucci@gmail.com> (Angelo
 Compagnucci's message of "Tue, 29 Dec 2026 13:26:29 +0100")
References: <20261229122629.3921987-1-angelo.compagnucci@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 14:52:47 +0200
Message-ID: <87qzf045b4.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libcurl: set CA bundle with GnuTLS
 and mbedTLS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Baruch Siach via buildroot <buildroot@buildroot.org>
Reply-To: Baruch Siach <baruch@tkos.co.il>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Tue, Dec 29 2026, Angelo Compagnucci wrote:
> When cross-compiling, the curl configure script does not look for the
> CA certificates. With GnuTLS or mbedTLS, libcurl then has no default CA
> bundle, and HTTPS fails even with the ca-certificates package:
> - the certificate of the server cannot be verified
> - only programs that set the CA certificates themselves work
>
> Pass the path of the bundle, as already done for OpenSSL and wolfSSL,
> but only when ca-certificates is selected. Without the file, a default
> bundle breaks the programs that set only their own CA directory.

The last sentence is not clear to me. With this patch applied we pass
--with-ca-bundle unconditionally when OpenSSL or wolfSSL are crypto
backends. When using GnuTLS or mbedTLS we pass --with-ca-bundle only
when BR2_PACKAGE_CA_CERTIFICATES is enabled. The reason is that GnuTLS
and mbedTLS crypto backends break when ca-certificates.crt is not
present. Is that correct?

Do you have any insight as to why GnuTLS and mbedTLS behave differently
than OpenSSL and wolfSSL?

Thanks,
baruch

> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  package/libcurl/libcurl.mk | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/package/libcurl/libcurl.mk b/package/libcurl/libcurl.mk
> index 0fe0cf741c..fad83f035b 100644
> --- a/package/libcurl/libcurl.mk
> +++ b/package/libcurl/libcurl.mk
> @@ -65,6 +65,9 @@ endif
>  
>  ifeq ($(BR2_PACKAGE_LIBCURL_GNUTLS),y)
>  LIBCURL_CONF_OPTS += --with-gnutls=$(STAGING_DIR)/usr
> +ifeq ($(BR2_PACKAGE_CA_CERTIFICATES),y)
> +LIBCURL_CONF_OPTS += --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt
> +endif
>  LIBCURL_DEPENDENCIES += gnutls
>  else
>  LIBCURL_CONF_OPTS += --without-gnutls
> @@ -72,6 +75,9 @@ endif
>  
>  ifeq ($(BR2_PACKAGE_LIBCURL_MBEDTLS),y)
>  LIBCURL_CONF_OPTS += --with-mbedtls=$(STAGING_DIR)/usr
> +ifeq ($(BR2_PACKAGE_CA_CERTIFICATES),y)
> +LIBCURL_CONF_OPTS += --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt
> +endif
>  LIBCURL_DEPENDENCIES += mbedtls
>  else
>  LIBCURL_CONF_OPTS += --without-mbedtls

-- 
                                                     ~. .~   Tk Open Systems
=}------------------------------------------------ooO--U--Ooo------------{=
   - baruch@tkos.co.il - tel: +972.52.368.4656, http://www.tkos.co.il -
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
