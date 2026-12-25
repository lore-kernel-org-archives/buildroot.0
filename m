Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F578606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CbLViFcr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BFCD80E3F;
	Fri, 25 Dec 2026 13:59:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sBZ_jUJ2lav5; Fri, 25 Dec 2026 13:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5AC8B80E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207166;
	b=Tmg9W+tIRddlVlySjqAhZmGRK0GCzbjeiQVeYI01L3GoUgj1kU8WbbkIeY9bW5cjDEV4
	 HOVyNXm+3QrUWM8f5icuPPBELhtuMuLMW0DMVjRIiweB0iqiD76+JIItQxlvegrnOgjdZ
	 Vb00Y7jGtufZTA9yCCVeACvOS71fNRFGab0BWjfaPwyMv9Ybw8yCzB20RISCSqJbGPDMb
	 DhvSObEpoRleWack8WFNCX3453qP+D79zYZ+XNkXBzPZmxeRpWsFDlvHRShFsRh23axhq
	 vf1tjg7C5tWk0tRcCG5yfghQAs1EB2JbrA+ceDnqLjkKTIvNAn2JcTU5oeye2QI6dlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WJdRcKUgXAFZ/fVEkd9+B6OqJ1eXUoyEmIhEw48iJj8=;
	b=dIFsv6Vv4V86c7Q9uypIZlYrGwyWuQLbeENieTsyBTCIpl1b+IBZ+VLg3y3p4Bl02sjO
	 6sNgLlkoJf9OFOpYZ0ShIR28TVBPDbGOAA8L/PYUsK3G7+B1Vor68lmOD6PI7yKyM6PmI
	 HuHihekIzz7O6mzsDZgZlpFy8FpLM/broaUvGLHScfFmCsIrgkqyJ7RzA7I+3X8vQsYbe
	 VZfCzUCRkibhzCMhAb/d6HXtZQhRS7lX0eASKXdRonZYdCp4VWNrenUajV3MEhtEgweQG
	 M+G2YdSmza3IxwxcTLSO1S/9jFa7O3dbnjKsCP9Zgq/V1Z6PEhbffaE8PR7kNzjTftg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207166;
	bh=WJdRcKUgXAFZ/fVEkd9+B6OqJ1eXUoyEmIhEw48iJj8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CbLViFcrJzSRlU7Atp4kYv9liSI6NDPa2eakl1BGUqNa+jjs71TJfqrb96ixuheie
	 b6igbXm7NDXYPHbXTm94a6AzW5Ud8DiyS5HX22bwWjeGeCO7TLqL2H+INM36WFwyHK
	 VYbnqzakNiXOzm0399m1MO2TwTCKYa/E31kVu/LhMi6L1XM6wcey+EMvjXXpOWoffe
	 r9PQa4FKDf+Ev/6YCiupnWUcXrUpQZtykAcBktway17EihGWvPzPFUW8aKH5oqrar7
	 VB1UmEp7+QFiq+6q381okHNrRWsUe65vrSAX6QhPBno1S2/ZBrfdiGY/CijEFcFy7u
	 LO6M5QdLGhySw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AC8B80E1C;
	Fri, 25 Dec 2026 13:59:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A649F6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 97F8E80E1C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A-hZoe3fnab1 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:59:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 91CD080DFF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 91CD080DFF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B15C14E41AB8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:59:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7868E602EC;
 Fri, 25 Dec 2026 13:59:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 53A1611550051; Fri, 25 Dec 2026 14:59:20 +0100 (CET)
Date: Fri, 25 Dec 2026 14:59:19 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay52rrUVrk9Daj3B@windsurf>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
 <20261224195833.1740508-2-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224195833.1740508-2-geomatsi@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/4] configs/orangepi_one: update bsp
 versions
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

On Thu, Dec 24, 2026 at 10:57:56PM +0300, Sergey Matyukevich wrote:
> Switch to the new Linux LTS v7.3 and to U-Boot 2026.10.
> Switch to Bootlin stable glibc toolchain.
> 
> Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>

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
