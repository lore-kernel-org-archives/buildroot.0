Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB88606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h6mv0TuX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UqqM/Fye
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64D2940BFC;
	Wed, 23 Dec 2026 22:57:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ExkdduERzrvY; Wed, 23 Dec 2026 22:57:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2A46940C01
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066649;
	b=KD06IRwd55Pt76Pki0tKofN6nwsmuZxQ5GFU8q2nzZc4froDwbUmaKtCGhAw9oyTjRrs
	 UCsFz2svqG9IU6cMwrugXD1Ew/XDo6wfvY3JW/oCnL/Jmp2+jcl2DzQYMDWStT1+PP3US
	 BpdJsgtI3z3ZgYQo0W29n9JueG6a8q0ej5gYx54aagfvuEkhJftQAG806iOIxVmUPnK9X
	 nAn0ueLvxCj4FXInUiVjvShdB1/69Ss3dp6gvRjPVXtUQG4NHVBds1ij+K5OF79ad8fV5
	 irWg/3/BoJe1i0VBYx9wnV1Xnc3TgMf8UgKEaAM2jglsxkfbPEB82NYdaoixKe0g7gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xFciAJ0OeBmikochDLJRH+W7+5AU9u7R2O/+lTIQ4/w=;
	b=HAH6CH63PmahBdu2sQwirB0i6nnzC5FHP7N41pd5PJeyJBFgwNHXG8dCFM0A3iRuzrmR
	 5lLWEf9+4MwjzOmMmiwGgbuYUzZ1PpdE9p9ZbxLRtaEsAhUDt/OI3PDQwskhJLC86EhTt
	 MnGPILRnM42u2Ki3urTADks5yuJi65GAvlN1PJvXRYTvdC36arILJcEgvNFCm2Hm32kyy
	 /Tf58ky8X6Ld8osQAGbR5JpxYaf6Sb4Wvbs9yfH9PGCGjsWuHJRPzfSQPc2s7RisKN4hd
	 TD+ltTXzDoGsFhcTDu+oLQ6tUkhZU9SvrLnknFz+kQ2uTVynIWRo0ZcbxzRYoI3frkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066649;
	bh=xFciAJ0OeBmikochDLJRH+W7+5AU9u7R2O/+lTIQ4/w=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h6mv0TuXRx3WJAYi8ySvyTa3qHIOR8VSQWBQ5H6EJuZDcZzSlt23INxqY3LToRPSU
	 8yw8j0op8aC/pQTN6hJ0qEYvIYk02VmQvq0b3sHIgCqqojnwvJ2u5ccBmEG0zVXaR6
	 WuowmuHUiFVOdnqgJZM29h7LcMkSNiDDcOB6L7HEtDwQyAcfFJ6hsBIOIBi8vakJIQ
	 b0LeTaHq3lWLyPoVvb1t4xqj53D2xvo7VHP0vIbX1laxN6j3odwOVC8i6mPtSHl906
	 +2oYpDICy9HVz/ipHvRWqebTSlvMNR1QLEDRFKysaEt9n59gLnYSO/wAFzWwfmHQQc
	 VO+1Wrr20vS1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A46940C01;
	Wed, 23 Dec 2026 22:57:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91D5847C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 76B3480B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vBtI2Dl-fYzp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 71C5880AA0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=UqqM/Fye
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 71C5880AA0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:19 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVGnxShTqFSE1gVGnxPwTt; Wed, 23 Dec 2026 23:57:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066637; bh=nm38c1AM7nYfXK5zpLaRmkBfWcwjkVs1ZEGvoBCyLxs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UqqM/FyeMADd/LwS4q9MIu/ZU4yelTpbnD8Q73htovp8+ssJJmyJUDsJOPI56e9Qy
 PHk6El6aZD+oNM/tKIAyXRSLj7LkFBPNsvJMG/Brm12rPjJfVNqIjuv6UtZhf037CJ
 PsuVzNhtcK9/qpH3r8+C3sR3IS51s+GOFREyX9HFzC5GHbWQlFJ+vsL5xKJdJUaODS
 yEOFZ4Gf1Hi6R0hA004+17AZkVJKCxyzhKyq56pmCk/3Sd5gxHmhdSU/+d+3u5U6FS
 KsfKcGU1I8jdsN2IlwAHFltm3cKWjXlIZFZCOoIdjJEnoyv4POy/nRVkylTuA6hvfh
 7haty34HS29Hw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <efd3391384b774b82378ecc49ef4ba7e93785395.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <efd3391384b774b82378ecc49ef4ba7e93785395.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806663716.962175.16829067498932197474@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNUL00jgOcxcCetOxnjBV8Ug7bN/HMbfb1hOS7yP/4Bc1CiHJSWTrmHv/ot2X9r1t203OuR1p5UMfwnmdwlKDHTzv1Pkv+lzTrens+MJQjFJcEYLbyDf
 uybgbOOqMgU3Ab7Bo/JQb/UYukrDskXQWLEBC5G+AmtLoSpbC5hOu4D0F8Bh60xaxUf+sPiQ8LSXVxr3uv/5s3QlhRZB+vtV9mzwHT0PuEQnUudTWyx3MH1d
 sclK/+SA49dWbsmOXdkrZr15Ycy34JiEMojhhA+0pXc=
Subject: Re: [Buildroot] [PATCH 13/29 v2] package/thrift: afirm host-boost
 dependency for host variant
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +config BR2_PACKAGE_HOST_THRIFT
> +	bool
> +	select BR2_PACKAGE_HOST_BOOST

I enabled Thrift alone with the series on master. BR2_PACKAGE_THRIFT=y,
but neither BR2_PACKAGE_HOST_THRIFT nor BR2_PACKAGE_HOST_BOOST appears
in .config. The new file is never sourced. Please add
package/thrift/Config.in.host to package/Config.in.host so the selection
reaches host Boost. The subject also has a typo in 'afirm'.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
