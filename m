Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CF6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 16:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DpNUKbpc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 733A480DC5;
	Thu, 24 Dec 2026 16:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id awdcjVr_ViuT; Thu, 24 Dec 2026 16:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8B1A780DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798130596;
	b=jvuhir11Ijd4KRKMLESB0jWOwLtzlS8zbJsT1U9D7dE3s829+JX47yQ0HoJLiM+ZD5Hc
	 SiDyUEERlIDuMr2PROV2Yja+BJUN2D3wmYOy/jxUGF4iF6Mvbya9jbCVe2iBAo9XQaehG
	 X4ZpIslj0sjOT5sui/Gn0vPJrB2dQ8JJQCLyJe7rEsrnaOGJlbM3rdNITIJL5Y4+CCdy8
	 lO2fRaGCqjuZULRAs5vY0X7ZpoA7M90pC6jb+hpUjzknPIVB9c2YeCgd2dIgVJ8oWAsPm
	 ogePc5qKdmUVHmITpprql13aQNeNJZiYfBfv88iTQEY7HCLgrLLDT/L0Ot9KZFHQP8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798130596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rDJJOj1O/Kkyi7e60J3lqNbeZsknJm4657rSVxzsrco=;
	b=r1/M5XIy8L2Kq9ZhGGj7Au4UOtSimT2dLq310zrYCyXGGViobAILU2y86x/7+ZfnqRKa
	 SDs41iBmasHec8TLFi2WwE1wanuZ3u5SybiBInz6yRnBYTMf31cUvsBoU5jyhaOmkLjoQ
	 pNO3PKyc+cbGuD0mmwvaL5wjqbCq1YbifVQQzntDYNmxRhmtY4Uz4jshXhcjCFQ5qxU/V
	 Su6oywva6i4RPC80Z9Wj1/Lh2XAVk8xemEGxMcbgkCF3U9M8UU8ECsVWCZd5k5RG33sRH
	 ExqR1EVE4jMa4O24TjR9L05x0Mth4IZNyzjeipE8mLb0vrZes4YiZMlVRCoz/ggVk5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798130596;
	bh=rDJJOj1O/Kkyi7e60J3lqNbeZsknJm4657rSVxzsrco=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DpNUKbpc5G/yMZqm1kEUUc0qqS4ZOIPawE/Pw80SQsgUoiMw/q+gpx44hA281vmUS
	 Q6vNNrR92zdO6ZmrIs6QOhL4Ni/brZl3HjK80Ei28KQLY0g+P6XyGxvnavV7K1zQvq
	 xSNIkwK2Qy+tFAqFFRgTIv6RK02F5m01FVVIbJ7wsRoLV7o1JqMfODnMQ9OPnP89OZ
	 FMFrusC7D+ac4gHEu5qjN3sl3gixdk586xlN2v+Axd2mWttOFFxi8Jkw8ZKPTD+X3U
	 ljyPmyxHlfLLR7WrbjhpRA5JDuiq/IbhpCf5uEJIqpxt6rabPiNEkkjn5WynQ8CDCL
	 iPA93H1m5hCSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B1A780DD1;
	Thu, 24 Dec 2026 16:43:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96FEB3C4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:43:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7D08B80DC5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8wlbzxUmTqu for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 16:43:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 846FF8082F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 846FF8082F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:43:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6EC914E41A93
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:43:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4425F608A0;
 Thu, 24 Dec 2026 16:43:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8215E11550068; Thu, 24 Dec 2026 17:43:03 +0100 (CET)
Date: Thu, 24 Dec 2026 17:43:02 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay1Lkfuv_i-jTU2Q@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <1a699f9a13a6d4e58961b17ceaa14310629a1109.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1a699f9a13a6d4e58961b17ceaa14310629a1109.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 6/9] package/lirc-tools: fix mplay build
 with musl and GCC 14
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:17:26PM +0100, Giulio Benetti wrote:
> Backport the upstream fix to use a null pointer constant instead of
> -1 as the sentinel for pthread_t, which is a pointer on musl. GCC 14
> rejects the implicit integer-to-pointer conversion.
> 
> Fixes:
> https://autobuild.buildroot.org/results/8119375a11701977b1be68f313b1909fa1fcf8a6
> 
> Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
