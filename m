Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A19606A691
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C6gqibwg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D115B60707;
	Thu, 31 Dec 2026 12:40:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gcYGrDvKDTT4; Thu, 31 Dec 2026 12:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 23A066071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720820;
	b=PfyamsS30jhgM29lMhCANbhbfs01a/fJaniZvzF8PqOmgQkuTTkROVX9W2uVM2vm5Sz6
	 nawto/3rKkKu51k5BD2+fnm99A/Je/cB3GvAq6+JZ1iicPqEU3ctarX6FVwN30aa5RYlW
	 ewSKJ1VYjWxwE4zb4gWF5qyinMSOqzdVoxTnFhA0cgPI3EJDe1+JfFyH2xjuW+sR1VdzK
	 LMYz8mpMaSE8qY5BWRH9nQKp4cIuDFk1mlvtwTjk3EMqUYvIqzlAKHvQTfxJsuzNTge0g
	 JGXcOD1kaFEnFXky4yKUQinHTyvjpD74L9FgUszphCKYXvZsZheWYknXt9p+nWTwFeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oH8ldo9n294+bUmwP5/AsxNqAodoVbCNUe/O/LkIIX8=;
	b=l2CP5M3iz9DhYutLd+TtncZfctX6/cyHwjAgT2FuZKNOv1k6wMuOAjxZRezErZMsyy52
	 Z8Sedjr+tFq61xSCdsyzXUu3vmj+T6a45BOncIOHhnTJZ6qt/3SjHe3SDJGW9kaU45eqQ
	 7iZ7GzfQe3dirutXJTuoFjlP3uT/+k6l0jlkw57nSMMWHYgvmXnc30u8FNFYcWaw+ERkP
	 b9s5oeapM1q3rwjGORTlUF0b7qh1MeNRVN8dX5l4z2xBGWcyxmNtWQySkQPTOMePDHlzZ
	 NNk5exB5eGzZfCZ1c4k+plUhVuVNzzvKzcQ5H87b430/bsFOm9ah5HWO4Ykpyj1d6/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720820;
	bh=oH8ldo9n294+bUmwP5/AsxNqAodoVbCNUe/O/LkIIX8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C6gqibwgqgmK+2Z3q3c7NFbANJni8utNM7vVFaIeA7Z1CRz7X7cLM4fyiQzuhAwTK
	 M63iAgnySycSJlXfcIWyRLzQjS1qnxokcU4kwYSzH1pCrcMuMZtIjD1W2D7RSI+13S
	 LxrIoQaZm0SgTUZ1MrrqiJE92WJcC/v231sSaVKfVprSVfVG76l6oBeAhJzB5zTKvu
	 CSQBC7lXXAakXzA+7CA4gzbGM8Y4YC2XQ7NKCX0V//x4oSqsbrhR/Nea38EsxsbwlS
	 tkoqu+i2MXhJfC7ruKER+xLGmXbUI518lECodXt13fL7TTkGnPnplNa29fAF0T4s1J
	 S7oWfE+yGYFDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23A066071E;
	Thu, 31 Dec 2026 12:40:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AB68EE2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C89180BA6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5DkJdY2ccKJ for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C1D1B80B83
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C1D1B80B83
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:40:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8DA4BC653E5;
 Thu, 31 Dec 2026 12:40:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 695375FB45;
 Thu, 31 Dec 2026 12:40:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3573C1155006C; Thu, 31 Dec 2026 13:40:13 +0100 (CET)
Date: Thu, 31 Dec 2026 13:40:12 +0100
To: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azZM5HVLnoPUBqYe@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azZHYL8jFj170ueH@windsurf>
 <CAOf5uw=C4Se-_aeg+ydsEov2ji+ABLsJAHsS3sHgU57qci11JQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOf5uw=C4Se-_aeg+ydsEov2ji+ABLsJAHsS3sHgU57qci11JQ@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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

On Thu, Dec 31, 2026 at 01:33:38PM +0100, Michael Nazzareno Trimarchi wrote:

> Yes you are correct, it is wrong, I'm create a test and fix it

Should we just hash all the make variables that start with the package
name, i.e CUPS_FILTERS_* ? Not sure how feasible this is.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
