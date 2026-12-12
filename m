Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2FE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TtO43Ft1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B78AF8101F;
	Sat, 12 Dec 2026 15:47:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZlgCchS4vkLb; Sat, 12 Dec 2026 15:47:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E944B811EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090454;
	b=rLnbeNpfp/4L+tSTT70BWPnxrtg9mJ8YxtEnTqG2QJqkbIEYWQycRdslKm/oDnd7z2za
	 nUbmTHzqqEJC4lFfJ/66UaJS7GZ5VdEcP6nVlRdxHBCMoSe9NddsGF4SZZ10cdrbzySrw
	 PrUdktvChDgnGL2BV4vsR8vQHpe2BHu8Re/HGRZq0w41ihDatlBJJ/ekXam+uG841LJ1X
	 1NNDbm/mRzRLuYlFcVBX4odCGKdi2WFg0k+MB/yrZgEOj2eHwIS4AuwRAWrlUmMluMJbq
	 /bqR5U4jOW4HDwTji5FeCYMovI/jBBLhaytm/Q7wBo3CGTEiFAox8S+S6FLfzVjdVjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=XVN2X4EjDQq8L9qYjiGe52VHFmRVyU85a7fyP4xV9mA=;
	b=Cy+LzSGV9iYO3rb13CDauBjgVb+hHSqmLnGkZAy6eCGTVMyDDdxaXy/pdc7T2stsQNSe
	 hDX/5wQYpL+bx63e14Li4C+hdHQSQSmqJhdNUsoo5IvpMZe4jdYm/wo+UpZkjJTjrxRFl
	 tJv9Igv6gdpxsb14KSQDuLuurNZNPZG+mOkHG3LWmke5Q6+341JsrGKsrHL0U44O6NdzO
	 0C0Z2OP4THXH3yzAsj6kj7H1SjPWEf/HlXRrGsLwctBm6npDY61dL+xgBjPt7dukK8jjs
	 WwRLYxxy8amdUVJ9s0ucBHgW1mpPj2/6vtAEdagP/rgRYdA6LaH4bO8h/9m96QQ4pPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090454;
	bh=XVN2X4EjDQq8L9qYjiGe52VHFmRVyU85a7fyP4xV9mA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TtO43Ft1PYzd6y0CjSJSjdQPgcwDD2NLMYFmbORYxLlKkBtMR6QyHVPSny4kd5Rx+
	 qbo2Riv5R+aGBfeeIdvMgydHjI0oOaFo/sNq9gdVMzeWytBVkXFOryGCxDzcGh0bl6
	 N6KQvc983+1Y/Lq+HtgTbb++7y2cP6dLgwAsfgp3+YwubOxi8NPcvxBHGFo2YS3HjR
	 Aol38BXTh7mAZUipM2hyVN0ef8P7LHFgSBtK4uit9HsefRQ2cFS/btscK8d00f30DR
	 tgW04IKCS0lvd3VnpDEa7SwGLzpRoHDzcxf+E/ZHwb+aXVE8VG1fiCOKCsiy0Q2gPS
	 XEc/UCax2lSBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E944B811EA;
	Sat, 12 Dec 2026 15:47:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CFC4325E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:47:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1383811EA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:47:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a4fot8SRj7Sn for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:47:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 497D08101F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 497D08101F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:47:30 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797090448; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:VKEwqLfcRYNkSeD8U5ICxSL+uKa4
 IFYupetd0jF2CcUqb3ohuEk3dPcIlYCK+LpNJa39efolK4l3ghEHNNDcbuLoeL54xjsDJ6cgFag
 6bXp+9LjS9WrBEazElC6qqwci7GhR9Sl6L80pDkznAgmBA3gkFL3wfNmaLq+Y3BJe8T3CIXdvph
 fVH1xquDLLkOzznk8zt4LNYt3KLvJ5+XUjiGjRD21am4RrIbkWZsnUs9PTwfJpy3yQQLcv26dVF
 M236pnK7uG41dAccUtsAY8HXo8qTM7vGtelNpaf8kuFzNxNGLO+amj7f0mRmP+WbcwzqnsNWKSX
 zYJ9spJ2626XDA==;
Message-Instance: m=1; h=sha256: gY2U7xM3jylLVq5pAsCjt+nKB9V9BdW2yOa0mOLYLHM=:
 v4kLHT3witqhaztzhq9oP60Hlznin2NgE+3WEf3ZQ7g=, sha512:
 v0n3jHYBJA3PO/v9w9K+2wRGEu40953spODxNl/6vpL0LPhXr/yxbXN+Dh0IQQWQJRFheBdja/VfSsPo7rxRHA==:
 YGdbAWzp7hJdVQIhyvZHae2Sc0DTTD+aZkTOlrVCiscF6yy+wflnBuQR5W0oixBXJomQQm1wI2waf6Y5ILvC5A==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MIdeR-1xfPb30dRF-006j7z; Sat, 12
 Dec 2026 16:47:28 +0100
Message-ID: <2ecbad86-8cf4-44cc-936c-55e71646d066@gmx.de>
Date: Sat, 12 Dec 2026 16:47:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
References: <20261212143458.2171871-1-buildroot@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261212143458.2171871-1-buildroot@bubu1.eu>
X-Provags-ID: V03:K1:Iqzumlm7GU7YE+ozQyYl60qtNgUMpz2LBQ4rNu2TS1T0bKVXkIm
 6r7vkf4MPE7ybwNlHvtSbIdozhzbr+nEa8yx1MbwORt3bozqySvtUD3huHr1Rt781DZjq0m
 5hgkPlSYnFRyzdbKFzCRLghC3tqK7jMMMwGtBAI9Mxf65xwBEX7tKaHcmuYVpJ5Ji8GPWqP
 7zPdcTJRHQ92qI31uS+Aw==
UI-OutboundReport: notjunk:1;M01:P0:KeiUMCXwWJg=;XvTILL4SCYukNgYMhjydASCeDoB
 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
 X8CxKcuMia8OfM3qg+QGtTmD
Subject: Re: [Buildroot] [PATCH] package/qemu: disable Xen for host-qemu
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

Am 12.12.26 um 15:34 schrieb Marcus Hoffmann via buildroot:
> host-qemu's configure automatically enables Xen support when it finds a
> Xen development stack on the build host.
> 
> host-qemu has no use for Xen support, so disable it explicitly, as is
> already done for the target qemu.
> 
> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/12
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thank you!

> ---
>   package/qemu/qemu.mk | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/package/qemu/qemu.mk b/package/qemu/qemu.mk
> index 35484f62cc..c15d4f22fd 100644
> --- a/package/qemu/qemu.mk
> +++ b/package/qemu/qemu.mk
> @@ -546,6 +546,7 @@ define HOST_QEMU_CONFIGURE_CMDS
>   		--disable-plugins \
>   		--disable-png \
>   		--disable-vnc-sasl \
> +		--disable-xen \
>   		--enable-slirp \
>   		--enable-tools \
>   		--disable-guest-agent \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
