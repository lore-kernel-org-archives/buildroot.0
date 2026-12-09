Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F6D606A330
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 14:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FhIwW5/w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86C1380BFF;
	Wed,  9 Dec 2026 14:28:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5ylxqXyvFLs; Wed,  9 Dec 2026 14:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B83780AD0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826514;
	b=UfKOlv6aE162BMlSJA7NydupbdJvQDTSlJszpIhsOP1BiKN5lCHXFgUBkQr7aJNPTYq7
	 jCmkRrHhmAHfasweeZDLimKTr2F3JSvDOuD1hM9IVqkfOBJnqwHDgrQY2QePA7pSmDzRK
	 1O/AzJ+1P0Pp+7Y2zll5s6cSPMoPtQEkGHLsclLI0TbC96ZRI43XqKSoQtpvG7d9Tc9cu
	 IwJBsUtjliumccCHXRQmtONO5kJx1vekTsE2Gps+CvxhObXiQaxVa0n2XBj2AF/UQj0Mj
	 T4ZzMb6vmugLQDkI3QkMTaOQpWIsRn7YNkBuQ/hao/AQNlVlvsvjt/e7yfwGHQQm9kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=WfXT+1WJaBnQ/5jg0MlC29/9V8aGpnOfcMmgBxQvf5I=;
	b=AJsiu6678o/IOyGL8LZOkmYJFeFeRX4LCmQR7FU67xk+gfbBQa28EBhKOAfbZAi2vwHo
	 +8pMpCL9yyIm11Nf+nSyhYu28RF8uEBYCMeCJcIV9wwgqEfgVX6bWJDgsjwvzAuSWVMh7
	 4jbMCXX0n7N1CxMCV9685nGjY0q07eBLF0nrBFUKhahTl5q1Ei7LXYIhWtz40p1w0aPVb
	 OyYHNqm+BueBsfpG4+Wg91V2oBN0Bp6TgzpJTeMmH1QJLuVEktw57MsjWb8NG2uvbHH93
	 wxY12YjscP6OznPOPwGdFEOCmYh7m+lcb+4ymbW5zoKByhb+kSGa4GBEfW73K+lKbPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796826514;
	bh=WfXT+1WJaBnQ/5jg0MlC29/9V8aGpnOfcMmgBxQvf5I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FhIwW5/wIDfAL9rS2UrW4T752k4wGZ0WdQg3C8VDfVy03BPceqI23Q3BNVbSy8ROo
	 /SNYaxnEwuZXF8R5SUww8+FPdkSz7whIBiPsySrpatFXBCN+jKpnkuZQ30qzOoEe+F
	 Lu+EaSLCZEN7gvm1XLtplkbNdU5EptAznD4CUyNkUKCD+ZF3xy7fVaQ9WV8SOzlFbm
	 Mby8cgtWX+Hssrt6W22NbxbkmuJIFYC784/H9pTT4cDrC/buyzT0DYozwa8x6FT0aZ
	 Vt9ybZmM4ekJh+AJlOZeoh7mRwfxnlImj7sdpknV3IuiArJdDFpCwNPgrr+/Nn8KzR
	 /dN2/tx2sbPcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B83780AD0;
	Wed,  9 Dec 2026 14:28:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B3A4317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2D14B80AD0
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4P7Zgk3NoQvP for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 14:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A86F180AC6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A86F180AC6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796826509; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:r+hTTF26PlloQrgzv9qPDwYtVJpn
 ASse+LJB7sLGnkSE9kqtzahHCmQymtTTqg3Nhi/rBs3Eap2M/FuNLacn+jI13/LRmMBVQoxmlzB
 gVRtClXBpyDtk3NUwkckFIqk9rnjSIOHaWC1REUimeZ1tdycWcGOUg5n8/l0OyUpuGOhCZ1gge+
 Uu85P1g/cwPGg4t5/hQZwcVyMkr/fOrrqp7nP9271yg1t0xh2RVW0BpFCbEYgrhPBsGQToXJDnt
 AZ+icQmGNJC9z7EfI4E5IBB4xXi/8lXE0RtjOm7x6695Vw3edlMRQxxpK5QeyiyXZGs+9sfbDWL
 BSox791+Om/baA==;
Message-Instance: m=1; h=sha256: U7MIbk9yTm1T+i8UoFk+3O74zBIKT/BuEn/vISu+IM8=:
 ZA4jP82T2WDVP+Sxm8UNOFtIfPzJJl0KlRqcB9D3G38=, sha512:
 HB1EF/BUEG2wi8zSc9R5wfnSKZ4taa648ztZoqf+62Wdn3Jj+vjopuMqRbseGqOamczNc0VFOS+OO0SyU4K5jw==:
 0Ul2EkB8Yt9lZnKEl/Pk6kuRlS3IXCmh8mpsI1BaD8LPjqfiAsSLke4BahoQXtY18AVeV/Kjjnr0hHS4d8tEww==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MrhUE-1yG7442kOy-00gE2f; Wed, 09
 Dec 2026 15:28:28 +0100
Message-ID: <159e2435-b760-495c-ad32-32352088177b@gmx.de>
Date: Wed, 9 Dec 2026 15:28:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261206190022.372767-1-ps.report@gmx.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261206190022.372767-1-ps.report@gmx.net>
X-Provags-ID: V03:K1:hEYdBVAr/4xkXhJtfvugV5SagNjY6pBIh3Jgzsn7+JoMDqwZUvf
 AYn0ihtIAH/WHLH2S3GB9ErsuRV4kIbgHkqDEAHgm2ueIuXEdx58AqR3BL3vxJemyLMxbpW
 0cJ6AMlPiULPfUTOir6W531QT3XXjfgo3eKBlFwyIJ3Nt46sUxFQqD+VPtm5mrUePl8QBKd
 aj08eOObep/KVqOwjO2Fg==
UI-OutboundReport: notjunk:1;M01:P0:HY1sTdTO7rU=;fmR9XbXh2QtgBTbD+H355AbiWfI
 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
Subject: Re: [Buildroot] [PATCH v1] package/libffi: bump version to 3.8.3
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 06.12.26 um 20:00 schrieb Peter Seiderer via buildroot:
> - bump version to 3.8.3 (for details see [1], [2], [3])
> 
> [1] https://github.com/libffi/libffi/releases/tag/v3.8.1
> [2] https://github.com/libffi/libffi/releases/tag/v3.8.2
> [3] https://github.com/libffi/libffi/releases/tag/v3.8.3
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

I've marked this as a security bump, some of the changelog items link 
security advisories (of varying severity). It'd be helpful if you could 
do that in the future where appropriate. I've also edited the commit 
message a little so it doesn't repeat the title.

With those changes: Applied to master, thank you!

> ---
>   package/libffi/libffi.hash | 4 ++--
>   package/libffi/libffi.mk   | 2 +-
>   2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
> index 2a98652d2d..3f9b215d8b 100644
> --- a/package/libffi/libffi.hash
> +++ b/package/libffi/libffi.hash
> @@ -1,4 +1,4 @@
> -# From https://github.com/libffi/libffi/releases/tag/v3.8.0
> -sha256  7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4  libffi-3.8.0.tar.gz
> +# From https://github.com/libffi/libffi/releases/tag/v3.8.3
> +sha256  ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2  libffi-3.8.3.tar.gz
>   # License files, locally calculated
>   sha256  17b64dc60f3b6897a60f971e288b973f655c2edcdf08b25f3c3dd5549857881c  LICENSE
> diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
> index e022304193..05bb2b7aca 100644
> --- a/package/libffi/libffi.mk
> +++ b/package/libffi/libffi.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -LIBFFI_VERSION = 3.8.0
> +LIBFFI_VERSION = 3.8.3
>   LIBFFI_SITE = \
>   	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
>   LIBFFI_LICENSE = MIT
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
