Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB110606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kj4RAqQG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9ECE40B59;
	Thu, 24 Dec 2026 14:45:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZ0uEVsqumCj; Thu, 24 Dec 2026 14:45:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D7B5340B64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123514;
	b=bA0imv2alEcaIUFrsVz3P7oLiejoZp9BSgJF8CEOTQStWQC7c87zUn2pzVTWWoQqgho7
	 TSHXJW20m5BRQAiGAFkO0AzQS2hY/0khPU9m4Z46igfrAg/7WJhw+ndIaanto8l61m/cu
	 8f60aADC2gQzfDqsIvOqZtNMdXDAFrCKfq7Z8dS1qMlLrxCqhWtAyDv4AivDd6IXQSU+f
	 q29ADMc5vaxI2UbSoR1C4SLDPXlDdYMLMACq/OPmxghduKYfzgsdUX1E1Sk8wkD7eBKr7
	 Snp6Foi38BCH/hpqkS9cbP2d+VwqZ8agbO0pMWKzVNyXLT4rV/kRqNltbfEdju0RLQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IV7mL/kp6RCxhbW+4UrNVASI8rl6mn7beiq1G+zzPLw=;
	b=Ck6h5UMvlWmQiEFgd4BjD846bHKuUS+6SNafzfYEyQw9GzS0bjZp37lVkdYR0FxQNbZn
	 WtQT10bSKJCKvlX7jSEqUUgt/GOMLlk7B5sZYUmAWCLghv7ndGdfGMUiSvkMd2EeuIqTB
	 1ZCLgJ99bT4lNMnF+dzc7tBEfMS9i3DLvARNbrxUdUa0RzitY8ulsXj87m6FIKXIWJOP8
	 myLUHR7+XtzwGTiVos2OIM/dGYmY79z4enWGyvB8WVATa3BR70zzKyDrnA1SYc3/L5dEc
	 vZc0/xc3/29FA+xqt4VV3Z0knK3btRhgAq1+HGAwOuejNsaXNPg5IwHEFKm6Uz6oO9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123513;
	bh=IV7mL/kp6RCxhbW+4UrNVASI8rl6mn7beiq1G+zzPLw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Kj4RAqQGuflr8sdx4rkGWCk6x9LJeQsFmG/awPiIvSJdb/DPwNDhKSuGZFzamU40e
	 yEQxoRElSreIVuxjKREto+kmUir09/vTpt6Fq8ul85WApup4+/wNiPdXyh5fZ+dQ/P
	 jA2zIF4KTWvOMzJrwIBFHDc0qH4hntM6/sEtGksTDDP6loF/36cVN0fk3MrBM/cH4O
	 zybZOGxrz2qoBXvz1uuqbRN7MI3TNsGk4BIvsM//eCdkUW7VjLmAkEVmGe+Cd/TP9Y
	 vtdr2REuGif4h2neDuemq93/WJaVvCwW35ud2I/2KSGxrPJ0Q4uRrec7/uFPrAOhg+
	 FR4oca/5NwdMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7B5340B64;
	Thu, 24 Dec 2026 14:45:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C228F22B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:45:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B384A40B64
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:45:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3_jR9SNXblE for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:45:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9F6540B59
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B9F6540B59
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:45:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A219B1A1BE6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:45:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6EB36604ED;
 Thu, 24 Dec 2026 14:45:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6E301102F1ED1; Thu, 24 Dec 2026 15:45:08 +0100 (CET)
Date: Thu, 24 Dec 2026 15:45:07 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Message-ID: <ay0v2u94OhcMPPOc@windsurf>
References: <20261023182805.474759-1-bernd@kuhls.net>
 <20261023182805.474759-2-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261023182805.474759-2-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/exiv2: needs gcc >= 8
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 08:28:04PM +0200, Bernd Kuhls wrote:
> Upstream started using std::string_view with commit
> https://github.com/Exiv2/exiv2/commit/476a5e23f9d9126942d2cfd8436ce08787d1c275
> first released in version 0.28.0 which was added to buildroot with
> commit 5e99e8a38282dbd810450c4be0156ea77e4c6e04.
> 
> Building the package with the gcc6-based defconfig
> bootlin-aarch64-glibc-old is broken as detected by the Gitlab pipelines:
> 
> In file included from /builds/bkuhls/buildroot/br-test-pkg/bootlin-aarch64-glibc-old/build/exiv2-0.28.9/src/canonmn_int.cpp:17:0:
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-aarch64-glibc-old/build/exiv2-0.28.9/src/utils.hpp:5:23:
>  fatal error: string_view: No such file or directory
> 
> The build error can be reproduced with this defconfig:
> 
> BR2_aarch64=y
> BR2_TOOLCHAIN_EXTERNAL=y
> BR2_TOOLCHAIN_EXTERNAL_CUSTOM=y
> BR2_TOOLCHAIN_EXTERNAL_DOWNLOAD=y
> BR2_TOOLCHAIN_EXTERNAL_URL="https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64--glibc--bleeding-edge-2017.05-toolchains-1-2.tar.bz2"
> BR2_TOOLCHAIN_EXTERNAL_GCC_6=y
> BR2_TOOLCHAIN_EXTERNAL_HEADERS_4_9=y
> BR2_TOOLCHAIN_EXTERNAL_CUSTOM_GLIBC=y
> BR2_TOOLCHAIN_EXTERNAL_CXX=y
> BR2_PACKAGE_EXIV2=y
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master after adding a Fixes: tag pointing to the commit
that introduced the regression. If you could do this systematically,
it would be nice. Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
