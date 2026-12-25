Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95642606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J+WbCCeI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B94C40A40;
	Fri, 25 Dec 2026 15:13:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uAtBo-eTe33B; Fri, 25 Dec 2026 15:13:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 902464068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211586;
	b=WqQxDgKsWTA1P0QQTMX8TJxtr0a+stymoSqo/K5eJOyor7VhzL2070UamEreqyvBYljh
	 GMoIuEFyJB7hmbtbYl7bmY5weEVwyrGlcRHYuYajKLKuekh5Q9lXQYQNql6HdP7H5DfkP
	 QPneQl1+/VyoL7Ar4YJCcX3OBF23VsR2Sy3Z/zujZZfs4SZ2UUtRLZUV3K/nwu58r4hNB
	 Ifg4E3mkCbQYsFm8zcmGXdjF94Qgy3qEpwAdxsvHzupDfduUgULiys/sF782zj/kPQ5WD
	 GyqMsWu6AEsoKP2WJoa69qqSImkLvt138ULtCPdkRmNmLyv5gbockJEeLsjU4wiehag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211586;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IqP07pMc6Trh4jNOyuZa8LJjexjLrUWHCcN+3+WFspo=;
	b=FuLHESiaJ6oKSqLM7qDPHipl4/oTHsILi0Eeqjh6kCjicWBYkVcv1nCiDVcnj5du/qVs
	 KRGMCJyiLwlrRFZdNRkTC/gF8jPBEjajSbZe+PrF9tZG9dF1nsTidWuvriEfILMj4bS8w
	 M6eBCHqGfDzxU66Py0VS3dHgCpDdszclLubqeX1MPYxkGu0bnVLUw8ln8nyEkCIMcGDnU
	 U1sAw8MF0JFp2R8CGegKcEWbmFz1XWIZ9grBYToSRuyn7MpBPl1aV/wRHlSJSHFwaBvOj
	 eD2D12nAEP+NqKltB9IfZ6DomF2N0nlF2J1yuHRz+vhZr6q1fGxQETaUkHO5AyPDvpQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211586;
	bh=IqP07pMc6Trh4jNOyuZa8LJjexjLrUWHCcN+3+WFspo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=J+WbCCeIDB1FsLY+sxnhWWBDiOcJQdf7mPyKeevuIAZxsDPQRRiSg0WnKkRSs7yYE
	 2/B66tLZz8WRl1TckJ1afd1EjY5A/AOxP7+cyQV5X+BnK7wQ2CehGQHlMlphy/eoP6
	 2xnIrTBgQSPUH3mfRjrKaocurBJ98d0By2NY9SWvqAr9IrPihiuArXjfa/c5CQfgIQ
	 chbulEaWsI/x/sZ2fTQBqIAp4GGdMrJ//YGjhtLoNBTbNCCaCKvUyrEVtd0qP6HM9C
	 spQlfbwN6GCvYp3aieq4BmBoI9J8DL+/n3nkdI9V2rsESUbtt96q0gEACLxLx9qAeV
	 N1G/rr8QDWkzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 902464068B;
	Fri, 25 Dec 2026 15:13:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B79363A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:13:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E10080C77
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:13:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6SBjtCWm0gc for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:13:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C2AA180AD0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C2AA180AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:13:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0764AC0D634;
 Fri, 25 Dec 2026 15:13:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EFB17602EC;
 Fri, 25 Dec 2026 15:13:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2C69E11550051; Fri, 25 Dec 2026 16:13:01 +0100 (CET)
Date: Fri, 25 Dec 2026 16:13:00 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <ay6H-VR_28o5Ym98@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-3-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-3-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/10] package/lsb-release-minimal:
 propagate coreutils dependencies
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

On Fri, Dec 25, 2026 at 11:20:37AM +0100, Giulio Benetti wrote:
> Without BusyBox, lsb-release-minimal selects coreutils and the
> util-linux binaries. Both require an MMU and coreutils also needs wchar.
> Selecting it without wchar breaks the build in gnulib's wcrtomb
> replacement.
> 
> Keep lsb-release-minimal available when BusyBox supplies the applets.
> 
> Fixes:
> https://autobuild.buildroot.org/results/7b2f8c9f137f8fa5d5b27e1105d86e284a75b8e3
> 
> Fixes: dda14242c8b5 ("package/lsb-release-minimal: new package")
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
