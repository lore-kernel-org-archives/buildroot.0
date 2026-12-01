Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15ED606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FNYs+/H3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABEFB6081A;
	Tue,  1 Dec 2026 13:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IgqCrbwm-4ed; Tue,  1 Dec 2026 13:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE688608BA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796131572;
	b=n7zWeOVyB4u7MTvxq3kPtHNOCZC6eN71Hc3ZuYSFUaP5UBkW/9qTlqF/u1v7CxlmUTd9
	 8wWiabdjHxi3LQAmsdh4MFVxN6+1ww5mKRfxBjHGpkKck4A46u8tfunkZr9vTItIlM4CY
	 h8YhHlyd60AvhQABrqUY8pTffxTDgii6OJO90cyzr93vY+7HVwn6yJjKm8XqH7L1ElZH0
	 f8g/sC+5C8cOqWULIz9d0qUe+zMb2qmp7GAyxJqocbKmLmSOzZTJVmbQhUso4AoEN3sji
	 2V7xwIlyCtbuBsa/FSTtFG/8ARouRIB3F/2ROGnkj4z1cnWvyQd5BDntEt8VrlFuBwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796131572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=/QKQLgzCAWP3JcmEZenXwOQjc3y3Y0MVqoMTK8l5s4k=;
	b=sW5/EKQ2i8UGthIP0Jla6wbb1ZArLQ1+aM7DJl3bJn4XctmqFgN5MLhHwB/W1gKCrNew
	 He/QMRMt/LTw3aCIpbLROm2MiBOdgWl21TwnebUddM+kzZ4QIezDRz3vgVc3gU3l3RmoN
	 i+GNGdwU0EGViFNdjERr3b6ngxvUbE8DhnFB1dWaOVEH6FL/hTISaqcF/Rh0YZ+fTSn59
	 MY8RFERb6UEi9qNSvOK7C6qhXNVlRqIDIv9m1phuUbEd6JNPc0WIh5TlpZrB6UsV6iDdr
	 gKs9Pk2bQ4Clb5XVswRNcZW52vr7F0/1TJD4cWq4dwdbUnBKQGFM8q7wjno56XSB/kA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796131572;
	bh=/QKQLgzCAWP3JcmEZenXwOQjc3y3Y0MVqoMTK8l5s4k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FNYs+/H32+0CTRQVUYcMaGb+G/waN7HMTJ/GT1KMx2C2S5pLqZBH5OAJSt/GqpCQ/
	 f6lDnePYAFsPntcTqQBB4BL9jz01w6d6oZizQedNbvOOMi5Xq5m65b27m94YFWRDAs
	 zC8Rom8fKQnxLPjSDOMottF2lcm0WzKxGGtRMuLTJOI6SwALr6K+rHcVxmXWI4rGGx
	 kSX4t21uocbWyUl1NY0tHD/OQEhdVvjjMQoxmajkrgWXdmJRTV75ECcrfSc2+3Y9Zu
	 OyNxnPwzzfTAej6Y0SrCmnzqzQ/5i+DvAxeHFCthkQXCmStGxDF/b5GVPpsMF3fmHx
	 SsNBTlpwTsdUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE688608BA;
	Tue,  1 Dec 2026 13:26:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1880749E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0967C40645
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Ti80F65UPdz for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB61540525
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB61540525
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:26:09 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 653E72C8517D;
 Tue, 01 Dec 2026 14:26:07 +0100 (CET)
Message-ID: <b86204f7-6b6a-414a-871b-f4dc1c48d03e@bubu1.eu>
Date: Tue, 1 Dec 2026 14:26:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>
References: <20261129201350.1163690-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261129201350.1163690-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH v2 1/2] package/systemd: support building
 for musl target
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 21:13, Fiona Klute wrote:
> Set -Dlibc= according to the selected target C library. When building
> for musl, libucontext is required, and libxcrypt (which requires
> glibc) is not. Some systemd features are not available on musl,
> notably all NSS integrations (because there is no NSS), disable them
> when building with musl.
> 
> The option to build systemd with musl has been added in v259. Since
> v261 musl >=1.2.6 is required, so toolchains with old musl versions
> will not work.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---

Applied to next with a few changes, see below.
Thanks for working on this!

> This patch only enables building systemd for a musl target, building
> host-systemd on a musl host has additional requirements that require a
> bunch of additional patches.
> 
> Changes v1 -> v2:
> * disable NSS-based services without glibc
> * remove unnecessary condition on "default y" for
>    BR2_PACKAGE_SYSTEMD_MYHOSTNAME
> * set gshadow and idn options depending on libc
> * require BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS to select systemd as
>    init system with musl
> 
> v1: https://patchwork.buildroot.org/project/buildroot/patch/20261105100736.3688772-1-fiona.klute@gmx.de/
> 
[...]
>   
> +comment "services using NSS and NSS plugins need a glibc toolchain"
> +	depends on !BR2_TOOLCHAIN_USES_GLIBC

I added a comment for each disabled option on musl instead of this.

[...]

> --- a/system/Config.in
> +++ b/system/Config.in
> @@ -120,7 +120,7 @@ config BR2_INIT_SYSTEMD
>   	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
>   	depends on BR2_USE_MMU
>   	depends on !BR2_STATIC_LIBS
> -	depends on BR2_TOOLCHAIN_USES_GLIBC
> +	depends on BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)
>   	depends on BR2_TOOLCHAIN_HAS_SSP
>   	depends on BR2_TOOLCHAIN_HAS_THREADS
>   	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
> @@ -129,10 +129,11 @@ config BR2_INIT_SYSTEMD
>   	select BR2_PACKAGE_SYSTEMD
>   	select BR2_PACKAGE_SKELETON_INIT_SYSTEMD if BR2_ROOTFS_SKELETON_DEFAULT
>   
> -comment "systemd needs a glibc toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8"
> +comment "systemd needs a glibc or musl toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8; with musl also libucontext"

I removed the "; with musl also libucontext" part again here. We 
normally don't mention architecture dependencies in comments and it made 
the line a bit long. (18.2.4. in the manual has something about this 
"since it is unlikely that the user can freely choose another target".)

>   	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
> +	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS
>   	depends on BR2_USE_MMU
> -	depends on !BR2_TOOLCHAIN_USES_GLIBC || \
> +	depends on !(BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)) || \
>   		!BR2_TOOLCHAIN_HAS_SSP || \
>   		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14 || \
>   		!BR2_TOOLCHAIN_GCC_AT_LEAST_8 || \

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
