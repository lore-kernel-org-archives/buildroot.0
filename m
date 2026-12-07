Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F5A606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 20:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UdKlTPC9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9A9580CDE;
	Mon,  7 Dec 2026 20:07:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lLaV-3m7yt6N; Mon,  7 Dec 2026 20:07:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4FF6880B09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796674062;
	b=k+yzDvODC9rHEEGH6HwVHGzZ+JWlkJq4HQDB82VD0Qa8JQiWUSYMzXrEvPz2OHU13Ybt
	 +xlpMR43NUJc4Gg91CQ8AIhAAVD0gqvnS63UnThdMQcKpQsIravERKIYLDFFYpwltdnJi
	 1OLQVwFKo65sTFJ6MGJm5bKeRifKrOspj0GpLlbJA17HSdiqIZ7BxBYmUDy/7eg1USeLg
	 FNCWu9Z5to9/kCMlQugyIbpoR3smxy+tEdiZeRUqhB9HCvjfcTm0VKe6itqQZHjj9XtJJ
	 WSsKsPUkarlf5AnoibIsnnea5UjLjrjDoitRvq9Ox39PO2crWy8wu9aGIz7L+Ay89yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796674062;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=41gK/Rud5UL6mJ09T3wvUiQ5hP1tJqNdpF8QbFZCUS0=;
	b=qh+DIvyWKoKUXO8ufdLy7q7uyvygoQidxI5tzdjDF73V7cC3Lvamh2IdmT7VAXpBb4LU
	 Ep4H/4rHwYDFeocYNigTUvAM1+1vXSfF+XX+k27FWtuMjZwaOEAfjIKrL0a0S38ARnPt8
	 F+sLexfXl1t63X7nMEkZ7MbLujQutcUiPwBOXOrOuA5je4ZrPDOH+bFrr+p2jvv+j4MUk
	 YBh4/vglhHtezkviV2Z8RrG4L3WbcAnD3+7wVpoG275heWyq+KTj8mgyWE4LZZ8dteI/O
	 qVPnQwrgLau6vKkOP0oVP36QTStzNii+DAhrt8M0r/KjE8uAeMhq83irBXrrdQQr2hQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796674062;
	bh=41gK/Rud5UL6mJ09T3wvUiQ5hP1tJqNdpF8QbFZCUS0=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=UdKlTPC9LsOvm6j1kG59gOwvblRQp4QhOcayYB96QwQdCqU2OoIxwbP178vTEVmgS
	 oVOTAIi795YbyoEn9gcFD64H5ywCU/xBb9dBdVGyeIkGoXmI/258P6cc7U19wAm1c7
	 DdPlWET3hMTR62b9Xzc+ovTU6HlJhVXbWWEULxMG3bCPGjCQKBGPIgpuBRgdo6FoUJ
	 bDm85CcGoEqwV3DWKvp/8RCWxw+UsAwB5O0w/zw07j6UgwlBPLbhljPfBB75nrsmXt
	 RgXEmthzRPJ5pZ8Jp0P5xUpE/9wFfFjNwbxq3bhdKBipa1QJa1TQL0lwy3RP0CVqd1
	 A0EwzI5/LWTGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FF6880B09;
	Mon,  7 Dec 2026 20:07:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ADBE549E
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:07:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9395C605DF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:07:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D8KGAc2mSIQP for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 20:07:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29C0C605D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29C0C605D9
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:07:36 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796674054; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:TzOcW3VSFDCi+/d3iqzg5QrtJFu1
 B6c1eBEVAi36JmOSRM7hU8Mi3qbX9z5MRvtvIcaSeAcf5rh2kUpmrtFytlcf6zUzaLnsJBTP+jz
 1nX9CnUg1AW3HifafwUQl6JGfFXMjCN58/TzP3SqD1pp+8WZLOOPb4lggErVBYxXxQ+i6eBTIBl
 mJ4WejE9gN7vF1gggLEeX7N73YWtV8z9QgtDvkwHSMzTmTJH1k0ICel/oF7Ttk0sG5komCZ0R6z
 aeGPYEhOtxoMOC7cnDjLq7J5g2G1kgk6ky2T+Z0FG8YnbSHYQyDZDh8P2LxxsFPVrzB2i1lGNr5
 3q/k9nuOn2B7Ow==;
Message-Instance: m=1; h=sha256: tkns6KQmXo2x0/RMPuJsPqJp6Sl7YYdcDrc7FwiOOlU=:
 0k4H8/E6gHyE276wcXfGv/6rb4oryk1go62PJ8HFaB4=, sha512:
 UpqrTY3/yUYyFtxlYm4AqXfz0QmmGM0I4wq3GWg0kW2tSfZ34RzJe8BakwkNKwAhWxsGJbUwIttO6K+X3l91WQ==:
 4ZjxTu+K9atkp4yS3eVXWAafC+VnZg6BbhSRu6OLb70rFZjKH18tX47VU88KJ5pt+gWNMsFLM6Ggh8IfCAS2yw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mw9QC-1yQZI93wf6-00wZLN; Mon, 07
 Dec 2026 21:07:34 +0100
Message-ID: <36ffda7c-e8ec-4562-8977-97c1fe62e179@gmx.de>
Date: Mon, 7 Dec 2026 21:07:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261207194022.67633-1-bernd@kuhls.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261207194022.67633-1-bernd@kuhls.net>
X-Provags-ID: V03:K1:IebaWkDMUlN7quo9DZXhvAXO3sqLej/ivtnOPyO4YMm/WfOUE+8
 8U+xzfccn9dJGe20h7x/46or+lLgaMRx4RdpnDWoyHAAO+H3MbEMcSdN5cmOow6/tU30HUL
 rtr7yfo1dZoUEpRfSIyBB/nmALbF9BmLPQBp9BRUNYo8lpZ2ZZVDOoVwZ8U46hBDmSgnpEI
 3afbQeoVi5c6iq0KdDcUA==
UI-OutboundReport: notjunk:1;M01:P0:1I5raqjVs+c=;kmP4uSFtwsQG4BkhegrlI1jmYhq
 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
 6YYNVS+V+rZ0eW54joypIws6R4YaBDIRuCBTA==
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x,
 6.18.x, 6.12.x, 6.6.x, 6.1.x series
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.26 um 20:40 schrieb Bernd Kuhls:
> Update the latest kernel releases to:
>   - 7.3.7 -> 7.3.8
>   - 6.18.66 -> 6.18.67
>   - 6.12.120 -> 6.12.121
>   - 6.6.163 -> 6.6.164
>   - 6.1.193 -> 6.1.194
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thank you!

> ---
>   linux/{6.1.193 => 6.1.194}                   |  0
>   linux/{6.12.120 => 6.12.121}                 |  0
>   linux/{6.18.66 => 6.18.67}                   |  0
>   linux/{6.6.163 => 6.6.164}                   |  0
>   linux/{7.3.7 => 7.3.8}                       |  0
>   linux/Config.in                              | 10 +++++-----
>   linux/before-6.17/linux.hash                 |  6 +++---
>   linux/from-6.17/linux.hash                   |  4 ++--
>   package/linux-headers/{6.1.193 => 6.1.194}   |  0
>   package/linux-headers/{6.12.120 => 6.12.121} |  0
>   package/linux-headers/{6.18.66 => 6.18.67}   |  0
>   package/linux-headers/{6.6.163 => 6.6.164}   |  0
>   package/linux-headers/{7.3.7 => 7.3.8}       |  0
>   package/linux-headers/Config.in.host         | 10 +++++-----
>   14 files changed, 15 insertions(+), 15 deletions(-)
>   rename linux/{6.1.193 => 6.1.194} (100%)
>   rename linux/{6.12.120 => 6.12.121} (100%)
>   rename linux/{6.18.66 => 6.18.67} (100%)
>   rename linux/{6.6.163 => 6.6.164} (100%)
>   rename linux/{7.3.7 => 7.3.8} (100%)
>   rename package/linux-headers/{6.1.193 => 6.1.194} (100%)
>   rename package/linux-headers/{6.12.120 => 6.12.121} (100%)
>   rename package/linux-headers/{6.18.66 => 6.18.67} (100%)
>   rename package/linux-headers/{6.6.163 => 6.6.164} (100%)
>   rename package/linux-headers/{7.3.7 => 7.3.8} (100%)
> 
> diff --git a/linux/6.1.193 b/linux/6.1.194
> similarity index 100%
> rename from linux/6.1.193
> rename to linux/6.1.194
> diff --git a/linux/6.12.120 b/linux/6.12.121
> similarity index 100%
> rename from linux/6.12.120
> rename to linux/6.12.121
> diff --git a/linux/6.18.66 b/linux/6.18.67
> similarity index 100%
> rename from linux/6.18.66
> rename to linux/6.18.67
> diff --git a/linux/6.6.163 b/linux/6.6.164
> similarity index 100%
> rename from linux/6.6.163
> rename to linux/6.6.164
> diff --git a/linux/7.3.7 b/linux/7.3.8
> similarity index 100%
> rename from linux/7.3.7
> rename to linux/7.3.8
> diff --git a/linux/Config.in b/linux/Config.in
> index 8a51157adf..f97dd3c7ea 100644
> --- a/linux/Config.in
> +++ b/linux/Config.in
> @@ -169,11 +169,11 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
>   
>   config BR2_LINUX_KERNEL_VERSION
>   	string
> -	default "7.3.7" if BR2_LINUX_KERNEL_LATEST_VERSION
> -	default "6.18.66" if BR2_LINUX_KERNEL_LATEST_6_18
> -	default "6.12.120" if BR2_LINUX_KERNEL_LATEST_6_12
> -	default "6.6.163" if BR2_LINUX_KERNEL_LATEST_6_6
> -	default "6.1.193" if BR2_LINUX_KERNEL_LATEST_6_1
> +	default "7.3.8" if BR2_LINUX_KERNEL_LATEST_VERSION
> +	default "6.18.67" if BR2_LINUX_KERNEL_LATEST_6_18
> +	default "6.12.121" if BR2_LINUX_KERNEL_LATEST_6_12
> +	default "6.6.164" if BR2_LINUX_KERNEL_LATEST_6_6
> +	default "6.1.194" if BR2_LINUX_KERNEL_LATEST_6_1
>   	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
>   	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
>   	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
> diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
> index 452493471c..9b98c36b59 100644
> --- a/linux/before-6.17/linux.hash
> +++ b/linux/before-6.17/linux.hash
> @@ -1,7 +1,7 @@
>   # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
> -sha256  00cef364529fbbb19aa0b69b28292af615d60d395caff411c76c753e3292ac24  linux-6.12.120.tar.xz
> -sha256  08ca57ee614714958ffc6aa6451e34fb96fc398001e7e16ff7fc6dbfccb94688  linux-6.6.163.tar.xz
> -sha256  e47276bbbc8aa191c5421ff2f6e0da87e25073042bc242e4afb1e53ab4ddcd80  linux-6.1.193.tar.xz
> +sha256  7b2d2012e6ec4014dd5c4762100e110bc48ee03852ca687afde8a21e85d62608  linux-6.12.121.tar.xz
> +sha256  ec336ffa3bea57563b6ef880f7b2c4fa34b1ecb3e99a0fa5c70e2f5091111aa9  linux-6.6.164.tar.xz
> +sha256  d89a1bde5bb55bd15cb2a25403b71b16f34df137108280469c69323ba3ab155b  linux-6.1.194.tar.xz
>   # Locally computed
>   sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
>   
> diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
> index 11357fea5c..739f512381 100644
> --- a/linux/from-6.17/linux.hash
> +++ b/linux/from-6.17/linux.hash
> @@ -1,8 +1,8 @@
>   # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
> -sha256  c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d  linux-7.3.7.tar.xz
> +sha256  92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec  linux-7.3.8.tar.xz
>   
>   # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
> -sha256  ec20b4abccab56c0656ae93aa869d650b3436edb6a88cf557b66fb44911811a9  linux-6.18.66.tar.xz
> +sha256  5101aecb9198c8153f6915b5f5186333b8e5f01b7f19ae465f39c14dc3a0a54c  linux-6.18.67.tar.xz
>   
>   # Licenses hashes
>   sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
> diff --git a/package/linux-headers/6.1.193 b/package/linux-headers/6.1.194
> similarity index 100%
> rename from package/linux-headers/6.1.193
> rename to package/linux-headers/6.1.194
> diff --git a/package/linux-headers/6.12.120 b/package/linux-headers/6.12.121
> similarity index 100%
> rename from package/linux-headers/6.12.120
> rename to package/linux-headers/6.12.121
> diff --git a/package/linux-headers/6.18.66 b/package/linux-headers/6.18.67
> similarity index 100%
> rename from package/linux-headers/6.18.66
> rename to package/linux-headers/6.18.67
> diff --git a/package/linux-headers/6.6.163 b/package/linux-headers/6.6.164
> similarity index 100%
> rename from package/linux-headers/6.6.163
> rename to package/linux-headers/6.6.164
> diff --git a/package/linux-headers/7.3.7 b/package/linux-headers/7.3.8
> similarity index 100%
> rename from package/linux-headers/7.3.7
> rename to package/linux-headers/7.3.8
> diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
> index ee40c95208..25356d1a3b 100644
> --- a/package/linux-headers/Config.in.host
> +++ b/package/linux-headers/Config.in.host
> @@ -466,11 +466,11 @@ endchoice
>   
>   config BR2_DEFAULT_KERNEL_HEADERS
>   	string
> -	default "6.1.193"	if BR2_KERNEL_HEADERS_6_1
> -	default "6.6.163"	if BR2_KERNEL_HEADERS_6_6
> -	default "6.12.120"	if BR2_KERNEL_HEADERS_6_12
> -	default "6.18.66"	if BR2_KERNEL_HEADERS_6_18
> -	default "7.3.7"		if BR2_KERNEL_HEADERS_7_3
> +	default "6.1.194"	if BR2_KERNEL_HEADERS_6_1
> +	default "6.6.164"	if BR2_KERNEL_HEADERS_6_6
> +	default "6.12.121"	if BR2_KERNEL_HEADERS_6_12
> +	default "6.18.67"	if BR2_KERNEL_HEADERS_6_18
> +	default "7.3.8"		if BR2_KERNEL_HEADERS_7_3
>   	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
>   	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
>   	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
