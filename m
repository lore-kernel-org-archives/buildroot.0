Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5987606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EAuLtM8+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A5DE40D21;
	Thu,  3 Dec 2026 21:15:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zK2Qp_CSZA9j; Thu,  3 Dec 2026 21:15:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8FD0740D0D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796332539;
	b=HoI3jZtSn8+VLZROq1HfF+5GFF3KP5bR9wZ5bYdOKcAR9zR6gi/KZMgHHXXztd0ur1eX
	 s1P+VeK1sC3jh+bY2bu6Iq13W4a0H8TwL5IXTkaHgp391UUZDtxbuyTTyrzWniCaSVmBV
	 PJvjLtkLaf8CdNb2Fm2nLn8C/ujdm3idx8F/xurG8C9j8csg5hKoW0u36czYW3LepC31j
	 18I11AzSnOAiRLapEjVXPXp18iHbxXp8cRF59fbd+/OzjHJ82fdjtvGCBbKoGOfD0TYCl
	 ripYBYfQYLWC2aS95gsoDZiwuWEdprZFKUZ6StXCS5EyrEWEa1kRuYZ0xFZ7fkEmuzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796332539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=1ZZNA0GAEnjG48m41BqL4olKQnjI6VG548cJQqeRNh0=;
	b=sPRETa5GDh1EP1bcCwvexPSI5kL9lkpKLwLOli8+d9epi6BcvG/dA0T9D1fpZzbpQPvP
	 bno2ZOUlb9FSAj6XzEiIvtCNFDoz3qXcVkWxY69J7X1Sa5dgVj78eRQC89GUKR4PclGyQ
	 ptrS6SV+zn+DWGbRfUGlgSPJcUHsOlBKXfgp59vSkpTIe5kTN91bQgtal5+3Aoyc6MVcF
	 YbfVh6LUmaUl6SiIU/J2Vok1+SKALEvp2nN7wrllUAdhf4hYCVSzFJIu08WjJvAj4NXgb
	 NqqPdH2AKMZHo84ipShiQ01DbyNgyacXoQQ3MzTlMb00+TPmHN1Ilg0+9rnmsI/uGTQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796332539;
	bh=1ZZNA0GAEnjG48m41BqL4olKQnjI6VG548cJQqeRNh0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EAuLtM8+4YQGOUpXlHPBHiWw8/jpAvOtGujKrYGjO70dWsKBE70CYZ9aOujR3NhoE
	 3Lgf9JLyMdXJVVuOodHzjtx06y4Vfk1xA8U+BfoUnqCf9ELDg2tvIVU8TpgGaWw6di
	 tl+e8w6Ujh/5J7n+fH5WS4xmMcQlhvmxCqBY4bESQyBdVg/7wPKq3kS59ZKCyfz2zR
	 F/ZMyR0UEsL3qcIHoiRpHIXdG4SgOrg92g0ANERXpktZUKtPl3i/oNozF3CKBSlOut
	 ZLvG76eouqLAq1o6AMHhx8aMoAI6lSlcG+58TVVWX6RwqwSnNy5fqKtgAoHmcxrt1Z
	 ZugP74+lZEjIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8FD0740D0D;
	Thu,  3 Dec 2026 21:15:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6802539B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:15:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5A18840D0D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9vioJLQN08rx for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 271AB40D05
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 271AB40D05
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:15:35 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 9C2F7780517;
 Thu,  3 Dec 2026 22:15:32 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 03 Dec 2026 22:15:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 22:15:32 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-55-james.hilliard1@gmail.com>
References: <20261201020116.1873731-55-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <25a94dfc2ad29764e2758eb3e091acd5@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-versioneer: bump to version
 0.30
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

Thanks for the patch.

On 01/12/2026 03:00, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  package/python-versioneer/python-versioneer.hash | 4 ++--
>  package/python-versioneer/python-versioneer.mk   | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/package/python-versioneer/python-versioneer.hash 
> b/package/python-versioneer/python-versioneer.hash
> index 44cbeb1593..4693fe9fab 100644
> --- a/package/python-versioneer/python-versioneer.hash
> +++ b/package/python-versioneer/python-versioneer.hash
> @@ -1,5 +1,5 @@
>  # md5, sha256 from https://pypi.org/pypi/versioneer/json
> -md5  1703d6ced3656553066fa71e42c5eee6  versioneer-0.29.tar.gz
> -sha256  
> 5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731  
> versioneer-0.29.tar.gz
> +md5  d4259c263e8cfd1f0465c3d2bb7e2d9c  versioneer-0.30.tar.gz
> +sha256  
> 697506f246140c80859e5ea4b1433fd80eff649a806e7cfc853f64fb3fc056a8  
> versioneer-0.30.tar.gz
>  # Locally computed sha256 checksums
>  sha256  
> b5065838cbac452dfc855ba6e6e031481ad2c68406f70d21ead9321374653e6c  
> LICENSE
> diff --git a/package/python-versioneer/python-versioneer.mk 
> b/package/python-versioneer/python-versioneer.mk
> index 5dbf0dd1c2..1492e5575d 100644
> --- a/package/python-versioneer/python-versioneer.mk
> +++ b/package/python-versioneer/python-versioneer.mk
> @@ -4,9 +4,9 @@
>  #
>  
> ################################################################################
> 
> -PYTHON_VERSIONEER_VERSION = 0.29
> +PYTHON_VERSIONEER_VERSION = 0.30

This new version breaks the build of python-constantly.
Maybe it needs to be updated too.

Could you have a look please/

>  PYTHON_VERSIONEER_SOURCE = 
> versioneer-$(PYTHON_VERSIONEER_VERSION).tar.gz
> -PYTHON_VERSIONEER_SITE = 
> https://files.pythonhosted.org/packages/32/d7/854e45d2b03e1a8ee2aa6429dd396d002ce71e5d88b77551b2fb249cb382
> +PYTHON_VERSIONEER_SITE = 
> https://files.pythonhosted.org/packages/72/74/a699f62f1d63d47e375987205bd63f02524b06447337d7443ff9cbeeff5e
>  PYTHON_VERSIONEER_SETUP_TYPE = setuptools
>  PYTHON_VERSIONEER_LICENSE = Unlicense
>  PYTHON_VERSIONEER_LICENSE_FILES = LICENSE

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
