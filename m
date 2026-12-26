Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D40606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GXlxdk9E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5263340631;
	Sat, 26 Dec 2026 11:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nFo6VhGdPeld; Sat, 26 Dec 2026 11:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6F5D940640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798283449;
	b=Eiw+JhOxv+mst+z7l+hWPMXYxAlcR2AGjOhDAcHrhYrGYsoFVFtCng6cN+ccPFF87R3R
	 +F5lpJ/opllKM0m/Nf8tdR2NvMhN5t4gn0LRF5ZHSr4hZoasCBCLivQCY2bnkYFVqQvl8
	 pv3n72KkxlOocddgyOPggI0XANBSxBTwUQ8xlk2aU8HZC3fZ5vdymoz/lWheqmXsce94p
	 9oJ5SGTPf7VWQ/ftEJEluMvBhFqFSr85J5Um8l4q3T6lr5ezijHR7N2j2jUXW8cThIBWP
	 I0NDbfnEnurmIWr7+DBjqwHT0uJRvw2d2zn/xFu8byr1a1WOtowdyZNBX+dpbyJRZIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798283449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=R+12nuhR4mAdeCYh6hTftPNMB+mrFcjDOZvFG58U/5U=;
	b=s5q/rjoIISPNpD+h27TgLkZkmXtzz8HrCfPKXR674c5GcOAClueFj9fFWp1KlhybbjqU
	 PNQHTudmYO+rLFF6LLt4Hzxg8C7bRTfyvOcpkPJ+5X0S7pVJ91BMQGVlbmuv34dKVPSix
	 gwKDsCU2oDZ/Oy3HVbrl2SvoWybNQsaELK3kHDzoEpvcxQyRExvgXodZ/RJFivXxs4Vji
	 z5eTMhEFNYmXdmUFjwCvPxGTrXFMMT/priFRbimvCMZJTkcA+GYqphVMCVgA3ccuwKTUn
	 AHixxXXSV4IPAylOjBrPvZCSUDsnp/vf81+AmuC/vCGdKAgWLQoSchQdQEq6GOjCQ1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798283449;
	bh=R+12nuhR4mAdeCYh6hTftPNMB+mrFcjDOZvFG58U/5U=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GXlxdk9EJ4Q0uTLBuW4NQuk0f4otknw99c/K8KUU/JC5zJmmm5r0Swx4K6ORv39G2
	 J79DRZXyhcxhEOAXpLVCsx8vCBY5qZC41T3FqnfptGlyVSnDYObfzTI3FizQJJEEEq
	 yNo0haFQZAXusr5KAmj1qnHPNfjRPLRKc6wLeVV00Qo7Vsv8BnhsKvkQrvO+9CTw7O
	 JlqcxOSo4eh9Y+BlA87tfDa24tc8IerNtf4o6Z0C1iD9eH2Q3R3wVD3FYPnLLxeXhe
	 oSpnPlix+GfG/R0RHix8MRt9+2Ng4S7VQEZrObk3GEsyUy8UvIPV/l29cX2uob4Fzq
	 xye61q/GdooJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F5D940640;
	Sat, 26 Dec 2026 11:10:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5624E6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4793260608
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mz9ZAS8LK32k for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 67D3B605F0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 67D3B605F0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C6B254E41AB9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:10:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 95A4B608A6;
 Sat, 26 Dec 2026 11:10:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7C7FF11550051; Sat, 26 Dec 2026 12:10:42 +0100 (CET)
Date: Sat, 26 Dec 2026 12:10:41 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Kilian Zinnecker <kilian.zinnecker@mail.de>
Message-ID: <ay-gp0ldD2wbbWli@windsurf>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <20261226101027.1806209-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226101027.1806209-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/3] package/rockchip-rkbin: add a USB
 loader option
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

On Sat, Dec 26, 2026 at 11:10:25AM +0100, Angelo Compagnucci wrote:
> Flashing the storage of a Rockchip board in USB download (maskrom)
> mode requires a USB loader, made of the DDR initialization and USB
> plug binaries from rkbin.
> 
> Add an option to pack such a USB loader with rkdeveloptool, which it
> selects, from a boot merger configuration file of rkbin (e.g.
> RKBOOT/RV1106MINIALL.ini), and copy it to the images directory, to be
> used with rkdeveloptool.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Thanks, series applied to master!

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
