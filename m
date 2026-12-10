Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBE9606A33F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 11:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OcGpR0Xg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DED2C81FC3;
	Thu, 10 Dec 2026 11:41:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 82FstrOi4BYA; Thu, 10 Dec 2026 11:41:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E9F4E81FB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902909;
	b=D8ffVvyOfHiYpDex7pZAc1zg8p9qqgcTbwhgEbuVzr1lzIKNQctG1QBqkUvnuvAFcmjv
	 /CqJbQzUAPBqW43SdhqNrUe7PFpeWw2wpUXqnL6LYe+8/jBG/AJTKTrnwf4QbKiW1e8PC
	 e7cpwqPEDrx8EXpgQLAGtW0HG48LinbFiteyUop8BlFf8wiHaoaR2JB97tJloRPOeTBNh
	 9zaNnrpZQMTaSCeEBcY7P1nAvEc9vGJmn0+rU8ngC40B+GPii3WntTxZ/of0OYzIW+OII
	 qr19YR+NmhQ3k9qVJyQ0TqOAq0yjbSs0l0G8iqRtWiYoLbLGL1ZPHJxqLGD5KbaMhMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902909;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:Date:To:
	 Cc:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=YFZVZzsVUtQ+hyfWKSadDohYGHJ2AenmHn6ktmHIwo4=;
	b=rez2uFJKTV2PKVXmrAXxZi96Ao4h8SFLG22v5/2mVWjBIF+jQwVKrFTqKnSQdqoCV/l1
	 GdJVUWW3GXySBkgcdipPO7wdCodT11iH4TIVxQIu3bXE5qub/NnOBt/w1LjpGWFuL1hbQ
	 dNiDeINFzIc2Z6JdneAV02tK3d8fjhgBqDLXsL5fQPKxiKfXZ0JNHylx0F51iHXouMrD2
	 jVEkjrC/ExwlgwHJyFVfPiReGcXflOT2ziY5/s4syJUPJl9MUdVYo4x9I0cD18npbIY+d
	 JG+XWydJzTZbLhKfJasOKdomY6zoxQejLrFs8/wzkbv4I97GUnrjGEXFNnOhb01ZxWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796902909;
	bh=YFZVZzsVUtQ+hyfWKSadDohYGHJ2AenmHn6ktmHIwo4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OcGpR0XgLIoqb1Yr1pHPVenO/NioGDHO08iaQvyy/M69/qs3Psg/UAjdGAvcA15Fb
	 i1KMTL/HA/yt1dZYH/usXWdr1otbdDBlhw6qh5DNjyWU7qP9tR1RvEyAhs8704UDah
	 +1c9YA5d3ZZRDm2PVC7hSg6NuEeERWyfGMiU5rM23G5OpJ+4gX3wLVaxLpdsugcPeV
	 DlUzpJaRDfwvCGUO7f0QMwkF2iItwJfJGp0/MlT7Ct00lwsHOJcSOMnagwd4toDqaW
	 QI6oBotrtoyz0/9s6Tm/Gf/4E26yQg9gq+Oy6GqrOjMfX6FuElB8dxc1rButc/fx51
	 faH+BNSeULjHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9F4E81FB8;
	Thu, 10 Dec 2026 11:41:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A6007111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 91F9481FB8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:41:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VIvc0MnegvVN for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 11:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1AE2D81E95
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1AE2D81E95
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 11:41:45 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796902903; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:CJKMg24/dWljRpx42YnlAKw3Cgm8
 AjnOQTi3doYx5lJK96duBowgc/gLbxsl8jQqPt79y1AhG6zC06crpjcvQ/CGjhlw6aMl4Knb69v
 SOHdM69APjoldofXmWC3sEPpbzsZ0QAtyJDwSdULAeqqgIeOvtK021BCrdonSbQdLdbsLvD+bNK
 emlJqKcQShze0+1+XZngyC0oJHjY+nvPNbe9UBbdSJZlPJT/Sl+0Hz23e1b9O4xdxCU/zLfW7Kk
 Hzq1qp2ossNgAOfgeEzJj/id3qm/08BQe6TOxrHLJN8TFSgcKC2rtNavvxS/9RQBwvnDUynev3+
 b0SlAFkw2ZghhA==;
Message-Instance: m=1; h=sha256: c7aBPxgiloUWkvDToILR8wNdtbQ0gOoMrXXHI+pxFxY=:
 OUQ1M2/AnHZPgH8vxU021cqLzgPYDnMAm+omwzd5+PQ=, sha512:
 fiovNDdTrAjm5Bh8i4qkfTHBAuG2Gy1Evxv8Yo3nEL98kqwLz/QAbCgxxGvzxl0d4ZAu9gEIou0D+6Fg7/gYfw==:
 HkWgs3cYXhw2pm9llPHmzUkRcwLQ1J5zSL6muy0G7E9cV+AUIya0209ix20NMPEekulFK414S/FkkW7lx9D9ug==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MPGRp-1xo4Ak2yQn-00J8cM; Thu, 10
 Dec 2026 12:41:43 +0100
Date: Thu, 10 Dec 2026 12:41:42 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <20261210124142.36577d8e@pc-1>
In-Reply-To: <9acbdaab-f1a5-492a-8e8b-522a4ffebc0b@bubu1.eu>
References: <20261209221701.996366-1-ps.report@gmx.net>
 <9acbdaab-f1a5-492a-8e8b-522a4ffebc0b@bubu1.eu>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.53; x86_64-suse-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:eosXgatwujXT2608oKKhVT8XYoXam+oBHbU/Hgf88iU4ErcdEkK
 ha0x8l/Js68Gp+HAWjLJHwLtRjQf6WGf30INoalFBnH/KJUR2RMTG3aYLEE+jYnhc5HliVV
 vWFeUlJDVjSIrfWvFPmDIUFVUtz+hgJ0NoN1rrRfC4i/zBXXu3ndYUhpgPqtDD1raK2pexE
 keRenSDQmfoHKkVyyRm7A==
UI-OutboundReport: notjunk:1;M01:P0:zUjLqLdiMbY=;pl8/IHbM1v+2tJAjK4kaRlkXeL+
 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
 Zd0=
Subject: Re: [Buildroot] [PATCH v1] package/apache: security bump version to
 2.4.72
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 11:48:16 +0100, Marcus Hoffmann <buildroot@bubu1.eu> wrote:

> Hi Peter
> 
> On 12/9/26 23:17, Peter Seiderer via buildroot wrote:
> > - bump verison to 2.4.72 (for details see [1])
> > - fixes CVE-2026-58577, CVE-2026-141404, CVE-2026-140065, CVE-2026-138785,
> >    CVE-2026-138782, CVE-2026-137884, CVE-2026-137827, CVE-2026-136280,
> >    CVE-2026-135118, CVE-2026-130902, CVE-2026-130807, CVE-2026-128881,
> >    CVE-2026-121991, CVE-2026-106165
> > 
> > [1] https://archive.apache.org/dist/httpd/CHANGES_2.4.72
> > 
> > Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> > ---  
> I've applied Bernd's patch instead here. (It came with a bit more 
> details about the CVE's in the commit message).

And some minutes earlier ;-), thanks for information...
Regards,
Peter

> 
> Thanks for your contribution,
> Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
