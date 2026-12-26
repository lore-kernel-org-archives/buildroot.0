Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8564B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iK9/IMKQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64939406C1;
	Sat, 26 Dec 2026 21:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aIdB6eves9Yq; Sat, 26 Dec 2026 21:46:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B026440600
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321588;
	b=cEihVD0nIcx2AyzJvgcj0h+W6fhXe0grywPLom6dDNHXONmg8tUh/xH4trIG9BpOs83K
	 Wb0ddxKc3ff+NYYSExSFhJ0i27+gkjqsotcer7Y3CZHiOpjfi97V5y/NXta4XyFqTPi9U
	 dmFVUbGPOxfaoPSnzLq2c6EDZqGXg2SQTjCO3yWU0F/lQZkW3prabqNihkJ6SPSrAu+ht
	 YwLay2cbQPmzzWToF69uoMLrYJkCfx3akEzmcBoWyWtuUUUEbpQvqpwHno2dVUcjMxqdH
	 B8iu8OL1owRuAKr0rRYjh2fXlI0Cd+eJ/ZkhUFgArv9twGO+cqTEAJVmiUUVnpVBNkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VLZ74syFZjELOf9jbAo2+z5ZmBQygDCLuqwesZv/oEg=;
	b=Hng8K3oS+gd93Gy6K2SudiMrj/o12Sjy0/1YZJwccwJIBW6WHKlfHD2hO8w0WimkeLyc
	 keN6p2eRYyDB1bGG+/4FfqWcufufJpxuBQPbMWIUDeF/bYCmJRdVsvqCal+MGOT56encB
	 gH+aMF9dVvcYRsJoKPWGdsNdJ2V7wKUbodcMuhlupf6EuQ3/e2xpA1kJ04Ux4Grc3C8JU
	 naHr6sdaVUHGzBXCctdKlVhcG4yAmOyHV55s6YXY5888V1MKwR32TVGkoU+h+12sD2in2
	 puo31N9GhMKWCs6Gy5bEF5VbzNQzfvFvdcdp1Fi9rPgjANsItJbfSg3mbYjtpDHc2Rg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321588;
	bh=VLZ74syFZjELOf9jbAo2+z5ZmBQygDCLuqwesZv/oEg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iK9/IMKQVbN+JFES8UBjShya6Hm+Yn8I0g1OQI6qLe3IxsXpRFc0eGWJgv8kUQV10
	 dub1dFYgzFxyHLjAcu5g//zc+xhFBT8CNV/+102tvFMqO3NJp4YoTJHbeUz99p7LuP
	 SNvi0lUBW8/x7MKwjVNihx0spQfLitwmTzV+njL7YETrxMNt8gna2rT7b3Nw857C0m
	 J+82pA1+FCxW0iuAt8CgimMy6rWZU3Sng/hC1yGb7p4qZBpEOwKRgVHncqwNc+d9US
	 vP7dXbOa/zBSL+Lt4VHWAKE5xy+x3yWpS4SiaKXWoFr139h3jKuijRPKwcR+SQm9c0
	 lOluWMINW6K9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B026440600;
	Sat, 26 Dec 2026 21:46:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 55D312A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:46:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3BAA580C2D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:46:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 98e-V2KaY0Ct for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:46:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4ED1480C13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4ED1480C13
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:46:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 43E16C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:46:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5547E608A6;
 Sat, 26 Dec 2026 21:46:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 88E8C1155006D; Sat, 26 Dec 2026 22:46:23 +0100 (CET)
Date: Sat, 26 Dec 2026 22:46:23 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azA1qwOsjdsRuheD@windsurf>
References: <20261104084006.1431-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261104084006.1431-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/open62541: fix OpenSSL build
 without CHACHA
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 04, 2026 at 09:40:06AM +0100, Yegor Yefremov wrote:
> Since the 1.5 series, the OpenSSL security policies of open62541
> (EccNistP256 ChaChaPoly, EccCurve25519, EccCurve448) unconditionally
> use ChaCha20-Poly1305, so the build fails when libopenssl is built with
> BR2_PACKAGE_LIBOPENSSL_ENABLE_CHACHA disabled:
> 
> plugins/crypto/openssl/securitypolicy_common.c:2630:36: error: implicit declaration of function 'EVP_chacha20_poly1305'; did you mean 'SN_chacha20_poly1305'? [-Wimplicit-function-declaration]
> 
> Select BR2_PACKAGE_LIBOPENSSL_ENABLE_CHACHA, as other packages
> using ChaCha20 do. libopenssl is already forced by
> BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL, so no condition is needed.
> 
> ECX (X25519, X448) is not needed to build: without it, the default
> server configuration only logs that the EccCurve25519/EccCurve448
> policies could not be added.
> 
> This issue has been present since commit 84ab6812ac66
> ("package/open62541: bump to version 1.5.10"), which updated from
> 1.3.15, which didn't use ChaCha20-Poly1305. It therefore only affects
> master.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f33c46fda88dae2c217082e35593c20208af0111
> 
> Fixes: 84ab6812ac661e0f4aaf0a2ab00b54ea8f50ae40 ("package/open62541: bump to version 1.5.10")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
