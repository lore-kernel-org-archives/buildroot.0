Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7660606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 08:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X9ivHTMJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50DF38079B;
	Mon, 28 Dec 2026 08:47:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n_y0nzv0UU7G; Mon, 28 Dec 2026 08:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 65C2B8079E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798447632;
	b=iTlMoqDvKyzPtg8pkUHHCK+8n/m84+HklfuMtsdJNEHuYbIWWMYXcm8pIUZA0vCSc2P6
	 h1CCiFP4k3nFRJjwRmeAQfUFVVM/NV4QVo7jb5EEslC9H30O7aUY2DOQ0o4Q4+Nn5F6bH
	 GlOt4VXUlkD1ErRx2Iua8yLOw93ASVpVFrvxiq91VENmNGXN+1iU9d104PDNcMK+UAndM
	 LLvfvarJXMVh/0gYieiB7MdAQz9d60UShif69liFG+myrnZEMvXHTK4nx543o42V6h7FE
	 xOLW/XwSf3uWsh00y08lWr3LER1PuArSDQIbkIEqlT2DozNM1OgB76bjBRMizmVUQQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798447632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8+VUteS8IzlamscDCBHkb/3ELx4gBDA30IRzf1jVbSo=;
	b=B8EIjniLMmk8QZQC11S/loOYCHFY5u0OaRiKOdZRBQhr6W/tPxSUOhRV4S1wwalLnKsZ
	 VahMY9A2YtDCSmTJnqwy39sn7HSIDoeFl4OSi3HyplMMd5WmyWWuJCsoEJfgmThsCFw6w
	 y0sRHPu3I9qaUklR0DADWhZnw5RI7qzGnMmvkJUTWYLpI9qML4DkUwpH71ftiPxyyBm2z
	 OXr4UBv0bAUjRmXiSFUoNguMvjJfoIzTdr6JbSDE+UegGpsSo5ds5FmFUxmT97Z9RdnMG
	 HyAm4AX1QgBYXtlM5ckzrHvnQjQgSx71bisOXZBizTdGvik9hr3ha2ULCzL02BKE9uw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798447632;
	bh=8+VUteS8IzlamscDCBHkb/3ELx4gBDA30IRzf1jVbSo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X9ivHTMJ83xvjL5tkqkzi2vC1Qryf3EUXxwHLVT4CS/RxpJ340UshKc/XAKSqV2c0
	 3B/3V/fbGeuWeOfI8nadDmU4sqVn3/6Yy5ah7rfPq8HiFlVzYwb/faH74l+8njXquD
	 1+ITKzkmikmqitnASCdrRI2/CBT5z8bw97/0uI9p0ZwEalx4vMJfk+zdAVW0N0LQen
	 nTTDXarKN7ud8//09BTFfxEDFKtMlXmPOn2MFll6ax1I5yugdMGmpdS3KAEfoI2zgd
	 A7Q7dcmwRsSvo1v2z5K3lHLdhh/uiecsYhk5gugso8/bq3+zDjYw3UJ+cs6SQ6SYDp
	 qaWlbD4umkt8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65C2B8079E;
	Mon, 28 Dec 2026 08:47:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EDE72FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:47:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6BB9E405E2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:47:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id chPFgzsec9uZ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 08:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 647894046D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 647894046D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:47:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0CD09C12D55;
 Mon, 28 Dec 2026 08:47:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2876C60776;
 Mon, 28 Dec 2026 08:47:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F34BB11550051; Mon, 28 Dec 2026 09:47:05 +0100 (CET)
Date: Mon, 28 Dec 2026 09:47:04 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Marcus Hoffmann <bubu@bubu1.eu>
Message-ID: <azIiBG_ThLgWgni2@windsurf>
References: <20261227234720.749109-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227234720.749109-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/nethogs: bump to version 0.9.0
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

On Mon, Dec 28, 2026 at 12:47:17AM +0100, Marcus Hoffmann via buildroot wrote:
> Contains a fix for the following autobuild failures through upstream
> commit f451eefaf4ebf5042f15cddad440722d5078b571 ("main,inode2prog: add
> missing time.h includes"):
> 
>  - https://autobuild.buildroot.net/results/7b3/7b366de7f70fddb755de01a096e57d3a01b6e275/
>  - https://autobuild.buildroot.net/results/8f9/8f975abdb9fea5d6bed0d8cc34c219ffbb5c2ea0/
> 
> Fixes: 9ef47358431814d752f1005f99415f3f3e205fe6 ("package/nethogs: new package")
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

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
