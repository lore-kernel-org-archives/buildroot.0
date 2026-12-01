Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD894606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 23:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T0n7XWtJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 318D181F1E;
	Tue,  1 Dec 2026 23:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oEVOd2DzMiHh; Tue,  1 Dec 2026 23:32:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B192281F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796167945;
	b=Qq+qdBUBoClV2NR6s64pGO/KPrHqpkCK7/1Q0umnQ59x7+6veCVi1cBL1iTPDh0lLDbb
	 Iq30Xvq/3WrXzm7M9GaGt1VRtZmsqJJqMWvf9feWYS2hbBJcNNja0/jUHrqbgDxjZSoUx
	 6uBeFgVgxlUK7toBABpZCKivm4jtXMHOx+RpDuL9m4zKYQmiaYaJhbl2Bk1fYNKGa9eqq
	 is0soSSK7n1MFHyMM5OYvlYQFr6bO0bkNz/mXaHdb8CpxkpnD9HtdLMZnmSAceR2+e2Bo
	 K+9LPQfUPgsvYTxY1Oa+qIqzVVWmpyadrlz+sJb00v68xwUKdrZkZ4y/xMRkEmVGvPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796167945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=/qU9+yTTAz0ZH/qiuoSgtQHVuxnTWODAJNhSI1JDZf4=;
	b=c+UPOQxXtfHgnD79wvSeTv7eplKVsnqtuG9qMuf5q4/AVJmCho7pFblrEmk5EagEAMcm
	 aZV6rtu5aPWyGPtAMRMqB8Lfvpne+21skGcdtW1tImwQqMRNut8GqlFIKHCk7XLQo95JF
	 vbJB/LH1YGaLZNmZorPktthra4NT5v9iCupOhzS2erMRxFhaaAaJpfQzM+fJgXnFYLWqY
	 Bq/IzhfrLQ0CETzYeL2jRyTuvWsCn/R/BPVo88jnKKHVKtyN4IIvXfHknwpwQU0XwhnKV
	 dJPBkA/V2YbUGWTU7lgQJHMBrJmjpzJwbmn+ELzOh4gB3mERvFmqko6+oZA+pPP/8Hg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796167945;
	bh=/qU9+yTTAz0ZH/qiuoSgtQHVuxnTWODAJNhSI1JDZf4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=T0n7XWtJLGOjQgh0wjI4GiwlOgCv3+zb+0WcqdPt9K6KyAVeX6yO2H+UohLCa7YGw
	 tCUDPwuHzEIE8HKZZ/nQeokSrfpHfE1kh7wjIetSsusgfzTnNGc/ocCRfEJU6Ve1X9
	 tAq38oYbAMc7y/7L0nlFJDBwGH6de9TBQQHJWCu1owES6Pv/u9j+fq/uTdp10OP5/G
	 otdChFlwTboxG0evb+6LPfAC3Jjk5kLvoXAMiek2NtQtYtsamna4RSbHbpnvaSfABH
	 WPWZc32pw+0lyIHq+XtYoIHHQkzwV2gQ9NqDBY5Rf7CvsqvID6ptegdpI5xg8HuIXm
	 sWeTbqt82voNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B192281F19;
	Tue,  1 Dec 2026 23:32:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93BEF325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 23:32:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9122D608DE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 23:32:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pgOJp_51BJ-O for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 23:32:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57B5D6085A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 57B5D6085A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 23:32:21 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 7128113F861;
 Wed,  2 Dec 2026 00:32:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 02 Dec 2026 00:32:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 00:32:18 +0100
To: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201215447.1344966-1-mr.zoltan.gyarmati@gmail.com>
References: <20261201215447.1344966-1-mr.zoltan.gyarmati@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <e1178341feb4b99ff3d475ee96f31c99@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH next 1/2] package/spi-tools: bump to version
 1.2.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 22:54, Zoltan Gyarmati wrote:
> Release notes:
> https://github.com/cpb-/spi-tools/releases/tag/1.1.0
> https://github.com/cpb-/spi-tools/releases/tag/1.2.0
> 
> Runtime tested on a BeagleBone Black (SPI0, MOSI/MISO loopback) with
> spi-config and spi-pipe.
> 
> Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>

Series applied to next. For info, I made few changes in
the runtime test, to make sure it is working in the Buildroot
Docker image. See:
https://gitlab.com/buildroot.org/buildroot/-/commit/305d3c9107cad6405e94243e72110b55a88e7dcb

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
