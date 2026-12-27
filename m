Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F484606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sBEaYsPk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0F4B60653;
	Sun, 27 Dec 2026 20:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A-BSAO9JI73Q; Sun, 27 Dec 2026 20:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 980A16060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404800;
	b=C17fIWH271Ra9U9coFaXMNr44X66Oq16HLkwN73MwYVDDkG0p/yQsBGe1HeKQ4KmLV4Y
	 1kfuZHB8FJgMTyYVZ4oOPh/nom+aoV3R8VxD9YtlJksKwZcpmA1tX9lSXHcfL2p7dIJrD
	 lbaC5b06ylxKwCOBanct5Lhv4cA+fm6b5Ne+rGpHBFEkErk7FHAwuKifV7d/qkdGFrD/M
	 Khh/ZqXQdbP6OE6OwoexEjwI6Eui3jFRFutqftyN4sGAfAT/5QJIEXpdbzwBWczLP8CnC
	 97S2VLOfwkr8RRZiUW7Vx4zMGUFy7CdH7dk4igAN6JWJsKGVQ7C7sTthevHB0WKVwTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=n1qdgLAPHURk3wmgsqCp63p8eCdn6+tAhaPP5s4wVlM=;
	b=FewUawlNOpfug1aEAPe3DBOzT9Y0KmhlEsZT7fgJ5tKuxPBfm5yAs0jM5GhGdXrSaf8Y
	 6lbhmkJmdrpYVrBzOSDrU07ZVgiPXnPFg+gPjxEZJp9lDyF0dhl5jLS1Dktvnez5IIczQ
	 MdvkI8nQeo+Vd/Dkdajts97VOgI3sIG5z45ufUMikwCTHurUlFY8XlMKSiUCXj84nfSRa
	 Ef697Mo1zSo16n5UpLIR69gauJjIqcqAyGYUKlB6r0GWCyaVVsdprtTEOjbgQVTsksUXP
	 nhRFKH8yeS8YQ/39WQwW0zF41B1B0wS479QLgygGrBJfkbORIyg0iaPD0znvkSKC+EA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404800;
	bh=n1qdgLAPHURk3wmgsqCp63p8eCdn6+tAhaPP5s4wVlM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sBEaYsPkEDPzpAvz7ify1TWFgiPy6dAocESQW6SV2c9bbtzFXrN5zh9FKH8kh/z70
	 y8EGu243Vnfg1NuhD8y/mysWZHj1rvM8E+z6kOI7r+gzKfvPGM+gcQkO6kXQWbuca4
	 XqS6hRuFd+/AnjEQz7ae4qOCeMaAa77mRGSyVnjDaUaZY/04MHtEoOp/aLS4FwlhPG
	 tPw2tWebs7BLU2+8MtJ2u20aI/FUvo6YW2SvQW5g67ksf1iGKVhqmdc9Oqv6t9wn2o
	 PDJjaHAEZDUtdfOsbcXrdeblifM+FcAYXnUQqwPultBJAovanoYGYwHzaAdrG+OOkx
	 4Nb0e8Tdn8OXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 980A16060B;
	Sun, 27 Dec 2026 20:53:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 05C57D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EC0506060B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4eO4GYcs57xw for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0FE2605F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0FE2605F8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:53:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 59E6DC12D4B;
 Sun, 27 Dec 2026 20:53:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7FB40604C9;
 Sun, 27 Dec 2026 20:53:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B827F11550051; Sun, 27 Dec 2026 21:53:13 +0100 (CET)
Date: Sun, 27 Dec 2026 21:53:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Heiko Thiery <heiko.thiery@gmail.com>, 
 Petr Kulhavy <brain@jikos.cz>
Message-ID: <azF6bcORMbnwxNPR@windsurf>
References: <20261209214303.3306849-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214303.3306849-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/linuxptp: fix static build with
 libgcrypt
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:43:02PM +0100, Giulio Benetti wrote:
> linuxptp links its security backend with -lnettle, -lgnutls, -lgcrypt
> or -lcrypto only, which is not enough for static linking. With
> libgcrypt, the build fails with:
> 
> libgcrypt-1.12.3/src/gcrypt-int.h:344:(.text+0x4): undefined reference to `gpg_strerror'
> 
> Add a patch getting the library flags from pkg-config, and pass the
> pkg-config wrapper to make.
> 
> The backend is chosen from the headers found in staging, so also add
> the corresponding optional dependency to make the build reproducible.
> 
> 4.4 is the latest release.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a2c/a2c257c015057b0c6877f8026d74647aeb2cc14a
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Needs a Fixes: tag pointing to the commit introducing the issue.

> diff --git a/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch b/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch
> new file mode 100644
> index 0000000000..f0e4edfd69
> --- /dev/null
> +++ b/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch
> @@ -0,0 +1,52 @@
> +From 2ef5b2235dc5ec3f74fa6223c192729b9ec37ae6 Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Wed, 9 Dec 2026 21:31:06 +0100
> +Subject: [PATCH] makefile: use pkg-config to get the crypto library flags
> +
> +The security backends are linked with -lnettle, -lgnutls, -lgcrypt or
> +-lcrypto only. This is not enough for static linking, as the
> +dependencies of these libraries must be linked too, e.g. with
> +libgcrypt:
> +
> +libgcrypt-1.12.3/src/gcrypt-int.h:344:(.text+0x4): undefined reference to `gpg_strerror'
> +
> +Get the flags from pkg-config when it knows the library, and fall back
> +to the previous flags otherwise.
> +
> +Upstream: submitted to linuxptp-devel@lists.nwtime.org on 2026-12-09

Ideally, add a link to the mail in the mailing list archives. Thing is
I don't see your patch in the mailing list archives:

  https://lists.nwtime.org/sympa/arc/linuxptp-devel/2026-12/

so I assume you were perhaps not a subscriber of the mailing list, and
so your mail got ignored/rejected?

Otherwise, the patch looks good.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
