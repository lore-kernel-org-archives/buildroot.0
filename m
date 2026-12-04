Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521DE606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aI0fXrxJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CB9F61CF8;
	Fri,  4 Dec 2026 13:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cW80ss1wy1v3; Fri,  4 Dec 2026 13:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECB8F61BB6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389462;
	b=lf5CvuZsL4OHjVz/hckE7AwONBFNuH28GUeOTGjp6tpasWpo0g8pq9WFJUUYUGYH8afI
	 dCmia/1ACFNMyqUpsLADVM6BQhY7LXaEZoYLkNOGW16yFCxRu82S2+KyUxXvFbVJ3oOe6
	 iqOkT7spCw4NaDmSOIc17nC2pXXRX6vIsNsYVI4/aecRYOVpnoYJNjpTwgcQyLhq+7H4q
	 VjGssRbr/KP5OvS9aL1CK9ESlWhtLhL9Dh4O6PJ0SnB1G76BY+dboMEjRVMW5ntFtpxlb
	 hAUNvMLkm+0tYKOexd13EWwJNTOFHEZy2y3A1jjyIr6+5A3p7JcgrQICPNQFlZvsFQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yHY1GtHEcgemS6ulWnY5ADpYtdpiY4ipuNqcfXKSjDo=;
	b=BLcmHHZWe77Nxmml1gCLYmmGBjBM/9WuCeXTwvTv/vunW43tpg22iDUJRvxDYIYiwVYO
	 jo4l4u/cW6ZtBJkXOJNDkw1dSN6dTtZBKVzHLkqaNTr6uxzkP/itzRYefITU3Mu6TxzhZ
	 ZTYJS/wVJcBeGQ15Rs3VWpVQU0TFX32fXxYaEu3NlfZfVInbdGQBH1B5JRaLLQEeiyXfo
	 nj85H1dCzeykiTYtFS1o/T7qldk783hxjExDaHyjUCBKzXGBIgXfdSUHLyb7F2aAqKDcy
	 yfvHrdEIHsNAMvgqVRBqOQDU5Y4hIkrwYa9d+4yPqg1LaD5PoPN0K7/OMSpMd2LVJNg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389462;
	bh=yHY1GtHEcgemS6ulWnY5ADpYtdpiY4ipuNqcfXKSjDo=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aI0fXrxJ04piJe7J0QOoXvVQG6grxom0q4bLvdxqPsoZFZPNDW9tPt5kKf9V7YehK
	 fFXnNaU8YNbqgO9pjTzb0Rp+2w5zHeMGIUHkdb7rsVWsrGxjCSKeiAYGR/RLR2XuvR
	 GoqAjG4bfwgtPtpjnhFE5iY/w6My4kpOIYK6zQqeYnyR6g+Nau5b2oZ7QUgyD4c+Pe
	 Uuk0A+dobP0rXqekjf3BAYeiYbMTjvaskxk3F0fecEK4hnqmFGG7HbSOiEO9Gas5eB
	 lE4BM63vyGv0ZzRPLvBOS4JgQLOPvaI1GIYOWF64JKeZjqVRvRhzU5hLXT1LPmUgGT
	 eNA+xJbrHPdhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECB8F61BB6;
	Fri,  4 Dec 2026 13:04:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F19EE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60BCA40217
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KrQm8bybWXa for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5868840954
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5868840954
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:17 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so838922f8f.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:04:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389456; x=1796994256;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GerVOhgwipORA/8Flrn4mMxDiAQtdR/easjGsxmJack=;
 b=hVK1p5eobm8E/Q0BSGx8pSJeHKgIICqeGVYuuGpANOMAz2sTKiBlYOKML+rx3ddWv9
 FTGQJfTCA6VYF9DLvf1s69jB8vs+SFfuAo+LvgsS6zvE1a7x0bhH/nepKmDJjAQIRjXJ
 UHzapMPhihzYWmsvHLdVUxVVSFWuKEmSS7wd1oeWoor4yvEjCPesxsVgo/DJhmvvE/WE
 3NEegD8Ci3HMyrM2e8qGZ/hJomE6MSU0cRrRHA3q2qpxLipw5324eqWbc7OkGFiIQUD/
 tMdpx1EkNliH6qT7tbsbQkA8VedG7rj8FZGbJ0EP0wK8Uxj4GZzv5CjtD58JGUGcj0H8
 NNPQ==
X-Gm-Message-State: APuU4Z94qr0lfL3GAsg/EfAH/3uJnoQNHcDNsugPQ1HB6YcqBMame6fs
 k04jyjCJBQ2S7U9aJh5dYpFkyuDJFsUA1UrF41gOyWGHHytG0l4cqBDgogk7m8AFnD9kebXZjK/
 TAQIcFfw=
X-Gm-Gg: AZFdTZekEa5MB/z3vR0lkdTiQxSVLSjeFEjFt/+TFs537FAH8yvssCADl74TqsEifjC
 FSpuCpBt64eRFgF9D2CIpWO2uryf8VOF9yVNwcsPO/S45BxVAjIe1j/gnqYbaq5j0l46k+FdTjL
 0VMWmM4EHLO9BLG0jyELkv2sqZ4yb4Ku89a9tdEmYz+Z/mJutXRnIPZUKZQRsO5guDFfsFWm1oo
 EKI3FH25lUK/IFeeydDMpAnjjM/Un6i4buK8JaYU1trcLpYnlrPSqCQjgp9l0n53dJDqGIJSgAF
 /skzkfUIQ3dFEB9IabOcAwUSE9PBt/7okmnbEYGPg0PjveVvgfy4sHxlOuUmFJ3FpW4tX4ukiai
 5f5obn1kXKUi/5g5h7bJx9FFlqX9mZwrT9g3uNU0KubNjsNhub9R0GTzddKzI8JdZr6B0mPOqsh
 ElBHyEfM85/E0ac1NA6moOCNPZbn4+87avPk+CW3dfIktF9dVd5WmUXSW6qVgkVobQDj52PxFt1
 pVOa+POMFA/dj0+AHflkrCiBz8+cLW/R4C+t94Bd90GLLK/ydnFQmbYzHPdZ6SQW41mSNtRm91T
 A592JoXwOQbrbXGKruP6dsoYLR/feqanVORPKhlSxEPfQ+4gzubfdQ==
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr3986904f8f.28.1796389456133; 
 Fri, 04 Dec 2026 05:04:16 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a604csm4255670f8f.4.2026.12.04.05.04.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:04:15 -0800 (PST)
To: buildroot@buildroot.org,
	Waldemar Brodkorb <wbx@openadk.org>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:04:13 +0100
Message-ID: <20261204130414.1526960-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <awg9hZZwc-YoI9tH@waldemar-brodkorb.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/perl-cgi: security update to 5.02
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> See here for the Changes:
> https://github.com/leejo/CGI.pm/blob/master/Changes
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

Applied to 2026.08.x. Thanks

> ---
>  package/perl-cgi/perl-cgi.hash | 4 ++--
>  package/perl-cgi/perl-cgi.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/perl-cgi/perl-cgi.hash b/package/perl-cgi/perl-cgi.hash
> index fa4544493c..f03ff862b8 100644
> --- a/package/perl-cgi/perl-cgi.hash
> +++ b/package/perl-cgi/perl-cgi.hash
> @@ -1,6 +1,6 @@
>  # retrieved by scancpan from http://cpan.metacpan.org/
> -md5  ea0c7b5b002f100f23b11ac9487088a9  CGI-4.72.tar.gz
> -sha256  babc1ca72db188083a1c3812debe88c4473b943b1f7c662281cd57c580a8bdd9  CGI-4.72.tar.gz
> +md5  4646759262a5b2b778406e51e69b45fb  CGI-5.02.tar.gz
> +sha256  47637ad0413c527e00e1249d14dba0c234073ad4bef09746fafd73dd85ded665  CGI-5.02.tar.gz
>  
>  # computed by scancpan
>  sha256  55a4d9005df91f82cd19aab29c3ad64c1a2e2d69a069f76570ee679bedd6b351  LICENSE
> diff --git a/package/perl-cgi/perl-cgi.mk b/package/perl-cgi/perl-cgi.mk
> index ca6968125c..10dd0214a4 100644
> --- a/package/perl-cgi/perl-cgi.mk
> +++ b/package/perl-cgi/perl-cgi.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -PERL_CGI_VERSION = 4.72
> +PERL_CGI_VERSION = 5.02
>  PERL_CGI_SOURCE = CGI-$(PERL_CGI_VERSION).tar.gz
>  PERL_CGI_SITE = $(BR2_CPAN_MIRROR)/authors/id/L/LE/LEEJO
>  PERL_CGI_LICENSE = Artistic-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
