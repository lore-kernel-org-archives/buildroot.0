Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230EE606A31A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 23:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lZYMXHMf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2D55607D4;
	Mon, 30 Nov 2026 23:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vXmDiHBbOVUk; Mon, 30 Nov 2026 23:01:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2BA81607CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796079666;
	b=p6DykiGc2uIVqcTq9U79+cxPy8IP06xY2aIXh2XfFV0E/pcyP+wrKG4ZOX0PBXaXpSs2
	 NlCboMsclXjQWa3VDzW2jNLycJDi5SMyudnZvOBITO1zLCqfScLooXlUYPat/y9lOyxWN
	 xnxm8NBIFlctqp5NO+NNqAzqtwxRjz7Grsv2iKpDyNG4Ki8H9p6l86OuHqYiqXdAvE0av
	 nAl8rWnJZqRxpU9oAxfOtHw2Pmu1/nz6j0Z4NFCv8KuI+m2KnJlwl52ysRpXTSbliCv7V
	 cAOFYIStfDyU/vSpjVDN/LbWNIMIADFzZ08m6WjXLAG/u0f6Wc+t+Zf7Qr9zWxEYQ2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=RuHe0wQ13II9G1Dhbmj8lb3OYj3jFF51yGh+FR3C+H4=;
	b=cx2IjAxD1Bd3fPCH355dgVtKhcrOpWa8Btp8n4fBUe+1bSyYLNIxe7olYG6GFIyRaAwR
	 fTcdtpSyuJdDguBXwD+64LHf5kEdHRkt8Z7XzpQ5G+L2vLsHagU93np3X4cpvi+1vrllP
	 zjnCpv5hEDU/Plgn+RdxzfICJTmafdMYTwUI7GtEbT86NwRhd+RwH6fAcNwFx/8LzyuEA
	 8pzaUtw+fMirXx/aubWTKE54VzS659stwgeKiia0aykMohqWudktnPdgaFxgTCqYMuKhG
	 VHxNgs4GCBQam8T1xON3JZGRYpSkbS4YAdHrsKPuAycyF6vGYm2ayOkwFI5KClEXrtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796079666;
	bh=RuHe0wQ13II9G1Dhbmj8lb3OYj3jFF51yGh+FR3C+H4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lZYMXHMfG6ZlTbYhxmoXDmCRIJt4m1OmnA+Ay6LWDaSu4cj4u8EebV5hZ3NKTIk84
	 Q5D2kaL3uVbu1xRm0dUheZPGqX2tWAwHUbLpfPCShcrB9mdtyUNtzHT3dfWWm6B8Y/
	 2nRv0lSNQ+K+fnyw4M+kldcF5oCwmpxuDzlpp+MuWobD4T/rdrULlaE45Ij50i/TBK
	 lrfG2yugync+t4DTdS74RPbKOWGoYpN/jcoL5tooCJ8u3C/792X+f1L/3pGQ++8qND
	 OUTbUMugTwbZbXRl9uLPOdsr3Q6W2MIEpyavByD4xxP1Xnraj+P6optFz8tG5e6Unc
	 HlhDBx8fdKfeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BA81607CC;
	Mon, 30 Nov 2026 23:01:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 50D5226D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:01:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 423AA80F3C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:01:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OwGAdGMzEOsd for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 23:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31E2680F37
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 31E2680F37
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:00:59 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id EEEF7B0051B;
 Tue,  1 Dec 2026 00:00:56 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 00:00:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 00:00:56 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261130214428.3604668-1-bernd@kuhls.net>
References: <20261130214428.3604668-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <3027e290f92793cddf0546f3f46d7596@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 6.12.x,
 6.18.x, 7.3.x series
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 22:44, Bernd Kuhls wrote:
> Update the latest kernel releases to:
>  - 6.12.119 -> 6.12.120
>  - 6.18.65 -> 6.18.66
>  - 7.3.6 -> 7.3.7
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
