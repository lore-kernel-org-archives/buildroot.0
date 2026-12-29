Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D92606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nuK+03X9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 22A4C4051A;
	Tue, 29 Dec 2026 22:02:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nqUxved4GK1H; Tue, 29 Dec 2026 22:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 423B540352
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798581776;
	b=ONqlA4X5SdPAWxlNOO3+IWLYCoPQZfn65ppa6X36JyMJSUpUZv7qXJIVhf2oVBFKcy/j
	 ylfSzfka5uuh8wEeKQFaKmX8AYmDN2QAFenA1s2PzCoCjGWqSj9nuWisFSXrzhSfzhiUi
	 mskLlYbBhXAl39mqNvY6dtKdEvl7vpRHRJwQzKeVuA3mf4g83No5TKxdCjs45/+JGr/FL
	 t0AbGqQQSN7RO3V+AFoppEcpUy85VnsuJZV8YdsYcki84F4V23OiDzTiIefs7evlmf+eE
	 Z6ldh/U+COwQlCRn/1/FWi0VezKgjaDeNGeI5Ninmc652CMPIY+wXzLQkca8UxemcMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798581776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yUdk8C5q2MsXTa1WF117/iUHQvlx3DBDHBlfOofSIhM=;
	b=phKGOku4zMERL21CWNToCsj+AijOberbAO3K5nLu/Sv+8OPWiAewGc/nc6WCP5GFsSec
	 Z0voySFoq/3BpOLENMOram4JQtcw2f7ZYCYzorsTsbqXwyC/ZTxm9BESsVg313mEokm8I
	 1Q+rVtae4k8YVM8yYqoClL9lUtIcNetgh+c33NEmmiUfXzQCCM89uu6bAtcxwpmrEkGzG
	 29PvCw9g1M6KmsD6BLWjiWWevp13jVEE1XU6VrkxvGNMHZ0r8UuJ6LzdGGySqadWgrFys
	 5fPKDEpHIQakuVFNetdXdeismQbVgPZr7S30d49grmWlahLz7t3A57PshzOW2bnYlrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798581776;
	bh=yUdk8C5q2MsXTa1WF117/iUHQvlx3DBDHBlfOofSIhM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nuK+03X9FdccRp9aUkYcbAyoRyf+Dax7UlpTqnerVZKCjZQdjK7QjMWczwpWaBncf
	 ISrsrWxolKT//ilwZD6SVDOrS2IMpM6Q2Rs1yudpY3ZauU1J4+jlTu2YQo4wh6Qnaj
	 rLZ/PRjuDSgZfpqFAAv8Y3dpejwwEuVlCsQU8WXL9O5+OE8aqav3KPgbTE7HaAFORT
	 pTSO9djZLrD0RmXtOuNBS9DUEWbtY6orrFXFeNW/MbCZtFPeIQfKeW4R9KIscWUELc
	 fka+IKg0eRDoEKe9tW3ESLwCvwsPTXY5cDNdTtQzltGVO7e493JXfb0w2FUc8A55aa
	 8YU5422HXL++A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 423B540352;
	Tue, 29 Dec 2026 22:02:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91440760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 831F6606C6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4mV9i2WAyx01 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EF35B606BF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EF35B606BF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:02:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 104F6C1BDE5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:02:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B3F05604CB;
 Tue, 29 Dec 2026 22:02:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B344011550051; Tue, 29 Dec 2026 23:02:45 +0100 (CET)
Date: Tue, 29 Dec 2026 23:02:45 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Thomas Devoogdt <thomas@devoogdt.com>, buildroot@buildroot.org, 
 "Yann E . MORIN" <yann.morin@orange.com>
Message-ID: <azQt8htQrEIpUdq4@windsurf>
References: <20260208200216.3008154-1-thomas@devoogdt.com>
 <20261210163321.2561767-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210163321.2561767-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1] package/yq: disable CGO to fix
 cross-compilation failures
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:33:21PM +0100, Giulio Benetti wrote:

> So I think this patch is no longer needed and can be dropped. Disabling
> CGO for yq is still harmless and matches upstream's goreleaser config,
> but then the commit log should not say it fixes this build failure.

Thanks a lot for the analysis! I've marked the patch as Rejected.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
