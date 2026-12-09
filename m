Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29EC606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 22:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fJV9AZd+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9259840BF5;
	Wed,  9 Dec 2026 22:32:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RrSio7DJloQX; Wed,  9 Dec 2026 22:32:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A13040B50
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796855526;
	b=iRuk4blgSMI+6/8H53smDi8VPcR779qVZrvMC4+F5TZa/ZZ7DPJNaj5ckZU63zA0dMPN
	 YxG25+7yciJVvooc/bPu19ttFfBxU4uQ2VMk4HjMoAMMiLnYVfJCm6Tdcs3b8yPFckJ6u
	 SyMJKca8DFthGduhZo+JdLjhDkphHfim2kZOa2PKLCoyUMiKYIiw4zZT0bU5jL8qzzXMd
	 jC9KGDUqObtj120oUiz2lZa7IpYNIdwaayRfbeSIR3FTZH6CIkNLrz5SCgpyz1BMg83ld
	 asSYr342a72Cqp6K5ecYfCqgIgXR/2rjvFFzuz12RqrALtuXs+v1D3161FcnDrM6WVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796855526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=KpVPAu+NpIKFR5mL0PhbXgarRcotyshcNUXK0lgr4PU=;
	b=HhbCsMtIg2ELijMhu8B2ChiCMz1Q18TJm8KF5rTh013tLTprjg4qS+1x9l09trV2q+6C
	 Cu5ax1gdtM1NktJkqR3GDC91t3B7ethg0l3CdLopQML3jM/TpY7CptvhpVxjb23Aue/a9
	 1B2Ss8wRkobe3ltH5ZUnk1iAHV+v6u0T2frDztEjKgbMA8HbMecz17QxPcgpBxR+J7bv7
	 K28Hy++oAVWlYwInzjjufK647SKEOT3a1Wgn/9+Nb7cODhvNW7A0iuPHrOF624XOi58QL
	 M1TsuB1bYPxXKjNRH3VGiP6B8sg7EBpThnMqhhk1BB+XA1aze9vTvVwCFhyI7aSo4BQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796855526;
	bh=KpVPAu+NpIKFR5mL0PhbXgarRcotyshcNUXK0lgr4PU=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=fJV9AZd+PWkEcL64N8wKft5hAIuuUmlOncNYW6Jj+medry8XHlSHpyi33lcTATaAc
	 qb6YjHp0n/4BsZn4Tc0+UXZBr/g+oftt+ZQEmNLNTqzPbNlMSyLMYy410lKzl0ZGlE
	 GPRtOTZmNtZBMouFs/asrUGFHce2lns8iRq+vpPNxssJSfBmlnbBVbTeQNL0I8a3/v
	 4ruTM8kr/h3LoUxvwhr7LqDBkfRjovoBtWeI62EP/dK7mr2ToMcKOQ9LE7p4wIc+4r
	 jB953B6enwmDtJ0r3hTqsXDh9MHFUZPxCgpWtulTMMhxuLPvkfUmR7yzYTRCCooh5Y
	 8a7+I3MJvtizg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A13040B50;
	Wed,  9 Dec 2026 22:32:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89F4B372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:32:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6F94340610
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:32:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AQML-LeBLTS8 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 22:32:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EB066400FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EB066400FB
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:32:03 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796855520; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:Qs62S8gFvhl9lGPo4G3NMrSmQgrO
 wjtsyrfoV/mkZlmSsSYzVEVYcy3lnxr84nYGaWJwJ+gLj2qRVhttuHYFXuLi3c1DMf97PvCrXcA
 jZsrltUFkYbszd/urEu9qyW5c2X1g/II1Cd+v57vZfZJQW5hmRgWBaW8JzylIvzPQ2UC9MUUP6O
 2HcAHehXrZiLg84yfE/OaBI9XjT3HFDCnDya08e+sXuu2gQHrdq4jN1+0mc3SkwXmPKvHkQWqRr
 bOedl48U/TltnC7yhJZZQ8lAGDqHmLlvhfasW5tc9OqO1DQD3nObCvIVCV6tp0HwlztnCu6KJpL
 NTlMk2OUSiu93w==;
Message-Instance: m=1; h=sha256: 52SijwGZpXTCfPZjyAVUsOcrLXuVp73nzAHykv7aOvM=:
 PF2XFLGzXBskfWXjAJLAOC+13wa6/T9ewPF6fwFEMXw=, sha512:
 L0Vxe1YEZmz10qkTXzIj4OlTKLk15zscHH/UZlQ2E+E/IJ/L133e5Y84jZag2oeGMvoNDTm0vk9ci6ruunIcJg==:
 QF7HG0x+kjyGTEQHp4ua43oHGe2CpGO+uHEsrWeGQ2l109mubmndhF4CpKGaARHRQ2wyhdT0lvilkjFqlxwQJA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mv31c-1yS0ky1vKC-00xPLT; Wed, 09
 Dec 2026 23:32:00 +0100
Message-ID: <922a9a8c-3b62-4cc3-af6e-797fa840a3ce@gmx.de>
Date: Wed, 9 Dec 2026 23:31:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261209214837.3967289-1-bernd@kuhls.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261209214837.3967289-1-bernd@kuhls.net>
X-Provags-ID: V03:K1:Icz5SQ0EG1e+1PCDfs/B6N/Gmsw0T/QRa9EUj1Zd61GKRr6s989
 2VcKe3auD9k3hcenMS+Hk8xNX2xJoRdJ+vH/8HEk0Wk4AXEz7Jg2TT2lcyvloiTOhzXYbmt
 fw0q1aRvYqntFRMk/wmF7uxepaEPTJC5PcrT+IwLhfCRcCEommsG8aWqTgxXxU8FpBcPvWj
 wIGPJDKWEYIMdmudgoohw==
UI-OutboundReport: notjunk:1;M01:P0:GZP+RkcbnFY=;KaGDfwYA12ZTh2H6Y5qoVgiZaW7
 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
 p0zMqZ
Subject: Re: [Buildroot] [PATCH 1/1] package/dropbear: security bump version
 to 2026.95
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 09.12.26 um 22:48 schrieb Bernd Kuhls:
> https://matt.ucc.asn.au/dropbear/CHANGES
> 
> Fixes CVE-2026-146431 and other security bugs.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
> Gitlab pipelines passed:
> https://gitlab.com/bkuhls/buildroot/-/commits/c831caf306db9575ecdd2083057b5bb1d776a7e9
> 
> with the exception of an ICE in target
> bootlin-m68k-5208-uclibc/build/dropbear-2026.95/.stamp_built
> https://gitlab.com/bkuhls/buildroot/-/jobs/18820712734
> 
> which would be fixed by
> https://patchwork.ozlabs.org/project/buildroot/patch/20260607130219.1350128-8-jeanmichel.hautbois@yoseli.org/
> 
> but this patch is marked as "Handled Elsewhere" in patchworks.

That looks like you've been searching the old patchwork, in the new 
instance it's marked as "New":
https://patchwork.buildroot.org/project/buildroot/patch/20260607130219.1350128-8-jeanmichel.hautbois@yoseli.org/

>   package/dropbear/dropbear.hash | 2 +-
>   package/dropbear/dropbear.mk   | 2 +-
>   2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/dropbear/dropbear.hash b/package/dropbear/dropbear.hash
> index 3c48dfe958..9e42a80af9 100644
> --- a/package/dropbear/dropbear.hash
> +++ b/package/dropbear/dropbear.hash
> @@ -1,5 +1,5 @@
>   # From https://matt.ucc.asn.au/dropbear/releases/SHA256SUM.asc
> -sha256  e098034a843699200c8c977a991fff73159735bf795d5f72ef672c41a6b1ae81  dropbear-2026.94.tar.bz2
> +sha256  931b8ed5e8f5493951af656bf0e52164e7cc49a073f8942fabb580472680ad36  dropbear-2026.95.tar.bz2
>   
>   # License file, locally computed
>   sha256  a99ce657d790b761c132ee7e0de18edb437ae6361e536d991c6a12f36e770445  LICENSE
> diff --git a/package/dropbear/dropbear.mk b/package/dropbear/dropbear.mk
> index 63d910b48d..5a97c46064 100644
> --- a/package/dropbear/dropbear.mk
> +++ b/package/dropbear/dropbear.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -DROPBEAR_VERSION = 2026.94
> +DROPBEAR_VERSION = 2026.95
>   DROPBEAR_SITE = https://matt.ucc.asn.au/dropbear/releases
>   DROPBEAR_SOURCE = dropbear-$(DROPBEAR_VERSION).tar.bz2
>   DROPBEAR_LICENSE = MIT, BSD-2-Clause, Public domain
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
