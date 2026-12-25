Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D234606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gBOu7+nX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76AD8403CE;
	Fri, 25 Dec 2026 14:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kUZjl7sglo8r; Fri, 25 Dec 2026 14:15:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 93062403DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208159;
	b=iJz9fN7bMPLiTXzyoPVKLqyj7HS3m8q6cro0e+BvWjZUGQHydyyB6B+OjZl2lFaaqBFG
	 dPkJkwCxrkdmruJwqaeX8HK+nuHlMEGXhyH/UI028e4ZXFawKQyOWWsAfqZ3lx7szJCEh
	 RuEy2lniuyKNKxT17WmgY4gSIXUWd9OJzZ8fi1G1OpY0kfCOvkcQ2azNoX7QgoKjh0ZWT
	 x+wlSAY8JIEkqiGRIOUcfXojz/tPrJ7YTwQFs2a7OVRl70WXLY3cUgflvVMHlCAS1a3fW
	 8YQi+MUfuH59dyMJG2oAeaAgums8kgjG9RemUb+kaRRT2iEkS9nJW1cVVLf9AxQX5YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mhPnvnoPWNV4qC/RpFiRdBkhm8Ar7yzeSdyyxNscN7M=;
	b=ONIWkAR9eaBHRn/iqBEeGzAgK56C1Wgeaky793xiUfRjqlnz5DgRHgEWTSCNGb4hTomy
	 8aO+O414JVFArTr3Pm7QvKKD74/51L+FGoBzsX12T/kQR4aa8zvZQblzyf2qbNu/p1tZg
	 lSTrigPl43txTleSTZSXlMyxNosKyaq+KizQ4dQTZH+yhJPyHatA6B2gPuVNBKJyS6r6e
	 pjOJ+xaSpVymQdWEXyzYGkdHXm6NwxnKzUXcD4L5cxKkjn94WRDloitmkRNpdAERWMPyo
	 PqqQDIEHCqaCc8SS0b59IO3v6BM3lGCoSWDrxZh76r/AJolal1JnYIpAu8Q3z2D5/4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798208159;
	bh=mhPnvnoPWNV4qC/RpFiRdBkhm8Ar7yzeSdyyxNscN7M=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gBOu7+nXeEtNmWMdWBHjiCNamj/NugNbgOaaMpMKPe428MsA1yhR2Fq4ffieVR43s
	 K2sqJjdJ2ErutQSiy9LOvbs81//7VIFiX+ElucqGZxnHuFCyZ0HbQNxn5hjgFSewoy
	 aaXqEGUkJOwjOlozr3ofREHd/2Srpu8J9mXTZXNU6gHqbXNrftFMp9tiJQKe3dK8r8
	 TJSYvBmeQ0QJf5Uy6JwWPdQOdDh/eTbStxuWPdRDEglchotQ8qequYBqvd72g2alSG
	 Ko4vP3CZizNsBr7aCIhICzTecLams5Ke7qt4LJgQtDqfPbzlUdE2Ce3nawi/s3H37A
	 47bNNQ+PwaWaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93062403DE;
	Fri, 25 Dec 2026 14:15:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96A656C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:15:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7C7A0403DE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:15:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2f93X7EYKM7H for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:15:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6E7D1403CE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6E7D1403CE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:15:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5BB061A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:15:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 166F6602EC;
 Fri, 25 Dec 2026 14:15:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2B38E11550051; Fri, 25 Dec 2026 15:15:52 +0100 (CET)
Date: Fri, 25 Dec 2026 15:15:52 +0100
To: Pavel Bozhko <pavelboshko@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay56fT5Em9VcWnqh@windsurf>
References: <20261224114556.89243-1-pavelboshko@gmail.com>
 <20261225132156.14114-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225132156.14114-1-pavelboshko@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v4] package/cpcd: new package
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

On Fri, Dec 25, 2026 at 04:21:56PM +0300, Pavel Bozhko wrote:
> CPCd is the Silicon Labs co-processor communication daemon. It lets
> several protocol stacks share one UART, SPI or SDIO link to a
> secondary processor, and installs the cpcd daemon together with
> libcpc.
> 
> Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>

Applied to master, thanks!

One comment: your patch to cpcd should ideally have been split into
two commits, as they touch two completely unrelated things.

Thanks for your contribution to Buildroot!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
