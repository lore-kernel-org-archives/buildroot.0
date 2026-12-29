Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21EF606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VUGmrzy6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95A8740596;
	Tue, 29 Dec 2026 22:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zRmgNfazzUkd; Tue, 29 Dec 2026 22:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BC58C40597
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582925;
	b=HIhc2CpMqwjBQGVe18QXzj7FVLYbnfAqgUOjmdtM7ipmOC2xQcI+y94S9nUFjYW+s20D
	 VF1LhtwzJVopS5jn4iKFcTxY9zjsF2tUNOcP8zwBA9aYx54JA18sGL9b0KboQoKT0g+js
	 JcFC6LliMTkcvRJ3sjA1hRRiYbnHB8NI+2anZ6qf9/q7xY1Rpc/bb3fhDoGYhDQMsPo2l
	 bb9oYwVCubqCgS5B0H17QGx9hLq4387tP8VHyYPPRG5cDD0lrtSZtzZCHXZ8qDZD9PRLQ
	 I1YwC1Nl9s1J/trNoCthdJmlBGA3h3chswuAcVOogAl6orgDjJIalg6vraBhJ3zEr5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uafepZhtztzKNqWv6GvKcSJIAQPSjBAjl4HiQyCxKGE=;
	b=ipKfj9z7iqdgqt0zWg8cPQDJE51LFofL19GY9VdeA3czSwCkDy19SZvZwi+ZFCnUZ0j0
	 YlN96wdsPfU+JR3K2nLYFEZXo7s66YpE1Jxwi3ZYYn13AkYgX+fzzOZXeJrnmVD6MyAJB
	 y0i0RDxSkyiqa0WIG5hSQfYa7qAuQivpTRQee7oi2/cDIbAQr6nMSwbqz46ai54O4sJNL
	 dAIj0sP/e+ykgw7CoAylreelXGEIMpfAd0KUOcU7eDBapE0cXAgs9B3jKwUnSr/TGUg0k
	 xNQ6IhgvVcvL0gFW0oELh7CzP+AA6RE22QohOvS29+5UcaU+Sac5WEG8JlQ+Ep5AKaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582925;
	bh=uafepZhtztzKNqWv6GvKcSJIAQPSjBAjl4HiQyCxKGE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VUGmrzy6xoNqCzQO3gZrJjGGUQU3e7Q1LKE+62pQ3ljxbRpGAVqopR3VIJ2RxRTlw
	 CzxmEY+i+FatdqUl5IQjfLscwNAUwO/qTKJZsQHpQOXIZwfaD4TN5mvcP+NjPX95jM
	 VL6TrGKUuYtdlR1u3WUyx/g9rNei5KgJQxs3TTI477rzfsEX39lmv95BZz5IdtJ+WP
	 XKp3eqNznbUcM2Rdt3DpPAsz3P6BRYuVq0uKdRalDko16yzyCfKnzUGvP/S/IdwuAi
	 NAyZ1y4M7/uW32jMyYmKZzQnrPvdun4CzdWNz8LH9RmYOrbhD8oHNk4rzk3O7Z07Jw
	 EV0DukSlWbNJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC58C40597;
	Tue, 29 Dec 2026 22:22:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 162D7760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFE5440597
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R04d2-IfJhwZ for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:22:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0D1D240596
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0D1D240596
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 760E6C1BDE7;
 Tue, 29 Dec 2026 22:21:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 054E2604CB;
 Tue, 29 Dec 2026 22:22:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1660E11550051; Tue, 29 Dec 2026 23:21:53 +0100 (CET)
Date: Tue, 29 Dec 2026 23:21:53 +0100
To: Philip Molloy <philip.molloy@analog.com>
Cc: buildroot@buildroot.org, Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Greg Malysa <malysagreg@gmail.com>, linux@analog.com, 
 Philip Molloy <philip@philipmolloy.com>
Message-ID: <azQyewESxZgFQUZe@windsurf>
References: <20261127151142.2983596-1-philip.molloy@analog.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127151142.2983596-1-philip.molloy@analog.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/adsp-ldr: bump to version 1.0.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 04:31:11PM +0100, Philip Molloy via buildroot wrote:
> Notable changes since 1.0.1:
> - Add SC846 as an alias of the SC589 load method
> - Require meson >= 1.5.0
> 
> For release notes, see:
> https://github.com/analogdevicesinc/adsp-ldr/releases/tag/v1.0.2
> https://github.com/analogdevicesinc/adsp-ldr/releases/tag/v1.0.3
> 
> Signed-off-by: Philip Molloy <philip.molloy@analog.com>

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
