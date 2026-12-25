Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCA5606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LM9YFkGV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 308A1406E1;
	Fri, 25 Dec 2026 13:39:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dipEcNik0pCH; Fri, 25 Dec 2026 13:39:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5CF58406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798205964;
	b=Zz1adBcBmXoI/64Og/z8zz+FNfrRkGGgA16SC0rAGiSqJQyMETilskYS1XM63og7mF4X
	 sO1Nl5PaEndqU0JfFYbtorVr0asaqbNRkgn6Srsotmr4a7/O64xDUA4o1ohlkgG9Wt52q
	 kj0AqprvEq7q6IoYE0xBK3ZvzFhiRVALDp8LByUVGHVLWl40Ol0HN5oXbxiEc3v+ZuiRA
	 5OnkHPr7SioWr5ojEb0HP5fjrHlcIfiyuJO6hEctpl3RyReotcWV0lBlgw8SZDbidOwwQ
	 6NR1jTFCEyoaJKkJSObdoHQo+9Ifenu/cjMD7mL56Tlhgc1wbuIws3hCVNvmYhYaiRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798205964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LEOvtA9RmAPyfhvTWA1B6usleCVrOL5kBym7LqLc6E4=;
	b=GBDgpSHrW8afElDxZj6ZfI5hikgS7qz2eTZ25ukFD93RTPVFLOQ3FSIBwVvDDSA4M7mO
	 xS24TowxiVmB0wVSIuxX9NfRYltmng0HVV9KQ4+kPx4cXGgnRZuDgR0w1jyxPW+OSoPq4
	 IGQAlumK+IoVafhgYqgwxNX2qlvDPow3JIF3kgp1ZwTeXMxz7jnctbpgeev4QK12QYSph
	 dlhpcB8RO8w81LX3x2oXdErkLXDvMFrR1TOzqNFEDHy2hopQGrCANEjsIOORkxSqCXmKW
	 fFThGo38et9TlXHzz4g/LP6i+bJWvT3Tonz/zwx68U92VOw7mkmJBMPs+a1JbMVQ00Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798205964;
	bh=LEOvtA9RmAPyfhvTWA1B6usleCVrOL5kBym7LqLc6E4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LM9YFkGVGzDadjKc4L9JTIkaguNzNHS5VLc0N0wE6DpnUszBJYrlMw6uQ371cxeMU
	 RxnaQLI7J+UxL1WxTtquNlrUoB0IBFZlsUE6QPynNcdH6oYqzaJp8608/cizD7/W8R
	 +uZum1mEZ8+JYYWH/NR1mcocD8FDgorW8smYXSbzzB9a1q2fbKfByeLOqCiGL8As76
	 AGQ6Ntlgaouylw5SD9dvPGGSgEGog5kZwMxcCqOwwGGwzCIMOvtUO8e5qHq9tAA1VW
	 GAXtYKz0TGyISyRePsGp5wWKZOafLPCVs6bojqmjargwB85Pagnv37JTG736aWsz0q
	 h/iIFsbt4P7XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CF58406B2;
	Fri, 25 Dec 2026 13:39:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 42BE66C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:39:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 34A62406B2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UXCjMeBg6fwJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:39:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 06C14406A7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 06C14406A7
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:39:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 16881C0D633
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:39:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0927C602EC;
 Fri, 25 Dec 2026 13:39:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 08F4011550051; Fri, 25 Dec 2026 14:39:17 +0100 (CET)
Date: Fri, 25 Dec 2026 14:39:17 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay5yAcK_oNle78Wc@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <7cbab60842ea52db40b9f58c461e5410b483bd13.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7cbab60842ea52db40b9f58c461e5410b483bd13.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 9/9] package/eigen: fix static build with
 Fortran enabled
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

On Wed, Dec 23, 2026 at 12:17:29PM +0100, Giulio Benetti wrote:
> Eigen builds shared BLAS and LAPACK libraries even for static-only
> toolchains because its CMake logic overwrites an explicit OFF value.
> Backport the relevant part of the upstream fix and disable these shared
> libraries for BR2_STATIC_LIBS.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ee7b93858f76f8573f664932c0c05db9fee7e93f
> 
> Fixes: 83142f3f7953 ("package/eigen: bump to version 5.0.1")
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
