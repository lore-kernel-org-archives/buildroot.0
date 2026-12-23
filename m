Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13270606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HmRoyUr8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kwQ1088i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E310B810AD;
	Wed, 23 Dec 2026 21:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmv0VieWZa5d; Wed, 23 Dec 2026 21:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 21AAF81098
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062670;
	b=Y/fR9LYscWUO0NRe8Orn4hlw3lXJKcSTdT8rg3a6naGHdSj/0OQGZ0wsU5MH1NY3fn3a
	 YmOa0BsSneF3dpOheP1MWcJ5x5jj5zBzlulm/9xUi3/KS8hoLdrEjBcuRSVpQ7RWZkQfy
	 fu+eIKiscKUtYl2l1/UpcnEFdm0ZuNsRGHgjaUky3xA86yE6Cn5h7SkCGoFCwP98A3qAY
	 MrDz1DLbnA4cOBSTRK38+/rIfYP2wjYxCo/2aS2qwA2F5NQJ78L9shhHP9ylxdeCypg9c
	 Meu9952xvIaxkW07b6Z5Iial8dCAx27InPK3W5DfzYQPiemQd8MjX6YoVAY0mj+CdwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hcIPoihyFeno5ifFAXKB827blO07wRVBzWc/0plTVa4=;
	b=sjRTXC4PV1vb8vQkTasnZ0Iyz7pGC1L2uiv5MXbylMPGoy02i8uz3/IxvEYf/RGRhTI8
	 Mx9opsrE02wSFi/4IeSmYV95M2I/aiySU0lRy9RRPaDqlHO4ioirqHgQiXz6e+KC914fs
	 Flna2conmu/aKpfGvMrTEPRdMwYb+FLiPrbSfGE93HRROXPyRHqvvq4fu4eKrJzH5zWNp
	 y2z6fW4z6vYWa/X32nXblYteyPo4IeOoAsW3JGHJQRicUnyGt39EwRcLQ48KNycX6ZoTP
	 MvgCL7v78Vq1Bj0MZSwKKgU7LiMHAh6FzuTIrPqBsn0HOfuIKDHOpVSz/J+4H0BSUJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062670;
	bh=hcIPoihyFeno5ifFAXKB827blO07wRVBzWc/0plTVa4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HmRoyUr87GUAR2lfYENGMtcXKSlbhHqP/4OkGNPBTMLrs/u5KzkxYKHIqkD5v11SP
	 iYFgMpSNGubs5ZgLIzuy83IFixHKUrX6wGQY/WSWtoLPFvdNbgXnLm9hSe9lAYma1h
	 Fdfj7b42m/Eq22ROM8Dy+zcaT7em564Ll/uTCIyf1KBV51c2nedu9btOKVIR+I8F33
	 H1PKdl36ACtJVEEO3aqYb+L1VFHJSd0u8mxkpCmvYltGAEpTk5EEuKMiAhRL+QTAsg
	 +5cNKPIwh0Fp4BAgTzjeNo+qRBrnkCaj2jtpBIOzNNbUY5y0ScDwxJKO0nFTWBV2Bt
	 vGhxrp7HqF8Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21AAF81098;
	Wed, 23 Dec 2026 21:51:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F5BE1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 984FE40BAA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id grla82Rf9VXp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B7CDE40B41
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kwQ1088i
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B7CDE40B41
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEdxpeiEkTaPgUEfxQkYh; Wed, 23 Dec 2026 22:51:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062661; bh=jV6ZycNhO/5Xqqo0udL/S3OWwIOhQuKrs9IC9id1qjU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kwQ1088i0oCCadNB5ztE8jahO2ucXrdaRTlxLuw9DiqWFOGO+fU1fm15B6XIhDZ6o
 2BF8AeaZRLAzMm9fBZlkFoxAVzdJ7J+LOmjWMnYvLMyY63rCqOgRiuOm/i/8T4980j
 FeHn5owMxj7PJf89iGh0oheIrxN/1F19V5vwZJm+bcVcjVvHErieRvv1TbuybQf/bX
 jYoLimDwBvfD4uSYNiztn2QnGuZyrbgGRfGdEViQHP91pJrrycpx6fEyJ56ZmUFNJj
 8T6bf+Ceb0kEeLO0XqQFqxfwOF3BwRxD5bvoR/sW4Ar6NSH7fcElVd3dqqYHvZedgg
 FrOr5dEhhjtIA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <24d240039a7346fbfe0655628b6b373fdee2b999.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <24d240039a7346fbfe0655628b6b373fdee2b999.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806266157.1821916.6607694812262986509@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:51:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMoXMsPeQMw0VgkDcgQCk24vuBofDSZhDg4OpFeMICyoqYZUf3cjUYFtnisX6EHJURkko0JhG1lAdD6EFn5T24MbYEx/v3l0zO+nuKDGjFmkO/47PhaE
 vBX1H6FpA6A6GPQRFztglARFakmj4gfre8deuD8XdzZr9TG4NBZUUqmVGWa4tmeHHb9l8RffTz1wLLlujicfHXrzjkbFpwB03lf0tE6GEpTBB3+Z8oL6iXTS
 fi+nPZqGciJhhwmTwRIPyBKaT1X/aGydU+a/WVUsxLI=
Subject: Re: [Buildroot] [PATCH 11/29 v2] package/boost: add host symbol
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +config BR2_PACKAGE_HOST_BOOST
> +	bool

A hidden symbol makes sense here. I checked that it stays off without a
consumer and can be selected by host-libodb-boost once its
Config.in.host is sourced, as discussed in my reply to 12/29.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
