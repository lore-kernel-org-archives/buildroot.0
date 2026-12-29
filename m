Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B141606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r7/dUDpK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EAF34054E;
	Tue, 29 Dec 2026 22:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bOKOxrBAVliQ; Tue, 29 Dec 2026 22:24:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 582C740582
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583099;
	b=R3KB8aJq5aTDtwxkUYIgr7BeQ5Iqb6yrfPgvWuttSoU+mYe+afhaqZIT8kxOEgmxCBLq
	 fiUUmVJR2v7QytYs0AmP8CEPMIkpMP+P2NC7dRABpGFqOY3JMiqwxtnNkxFpYK6IXHXdr
	 TvvGiMkPsyTVOsCC7CEIdmzq8dql6+aFKtWQN0Bqp4O5OoJ0oFXdvZBwdDyiqpTCbTXLY
	 lHdqftB2QQOuiEs4casW2BzZV73voGR/Y2u9lMiPWlw2AJu32G5AJ0gLh5KYiUKmFZUu6
	 qvLQr5i3p4wqsGvQcGcKrEwKt1faiG8KTt0C4hJYEIRm8MhHUs7o0wbt39A/nKvMqNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CDKU0diix0QIauFdYx9jifcE9QOA1shzNGWv+2IKCq4=;
	b=Oujg2tI6qNnVqhoDy744UDvZStp41uS4gy9+unGSE1Q8RglP4iLDTnWY3WssO1wk8Ifu
	 T6HnWceFQrAcBrVJJ05D2z/4mmeaD9Y5hkZ5g0yMSqjREWldZ1mCmaghkrbKKE6kKqG5E
	 DpnDAEZayYzo5KrAwj6zGHwPVxxJaaIMFv0/Dh0oBQ9bRHQU7RiKdZ1JxrL4jJ+gj2Pvg
	 NvQVONRwFH9REsVCOhRt6QjqBgiZMz+j7oEJjDXZoqtIxWZv9SqpRfInWsjBzf+ByuhYd
	 qW/SH2Z8ovKd/dwvfUak9s+Mi7tFDuYZ8XKL0xxljXeFn67UY99Y2G5ki2mpbd4dxnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798583099;
	bh=CDKU0diix0QIauFdYx9jifcE9QOA1shzNGWv+2IKCq4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=r7/dUDpK0J7aqarnu9X8Q3/ZNmnK3CWY2nbScAujdr29zsLMViSW0ejAvxKeg4Rpm
	 9b/+9FTb9px0VLCycypmJfdcudBY2lPwbkKZ/cLeboh0Jaq84kCO2zZSmgkiFM4UiI
	 B0gBp1p9bl0HxzProKqr3uU+/JqeGv/zloloQsSd7KEAwhNj7Gbdx9wWp1ZE181TQ7
	 TvzPkySW7BMtQVaa9iHeZJFv72GELJuBan1sKjfdiy+Pmh8CcmwjKx3jQw7sl4oOkR
	 G0RkcgmRJpQcHjLemBBITMpiHQgWZ2kXMp1XIBWHGVhaxns/d4kYsKpnIhsNX5tnBV
	 mslakbQlZk0ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 582C740582;
	Tue, 29 Dec 2026 22:24:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B52F0760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:24:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9AD3240127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id svTn1wMeYaG0 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B73D740087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B73D740087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:24:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 953011A1CAA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:24:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 64043604CB;
 Tue, 29 Dec 2026 22:24:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6507C11550076; Tue, 29 Dec 2026 23:24:50 +0100 (CET)
Date: Tue, 29 Dec 2026 23:24:49 +0100
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org, Sergey Bobrenok <bobrofon@gmail.com>
Message-ID: <azQzLIAM1o1oEIMB@windsurf>
References: <20261130142934.3728148-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130142934.3728148-2-buildroot@heine.tech>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/sdbus-cpp: explicitly disable
 unneeded features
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:29:23PM +0100, Michael Nosthoff via buildroot wrote:
> The bump to 2.0.0 introduced name changes in some cmake config values. [0]
> So Buildroots default BUILD_DOCS/BUILD_TESTS/BUILD_EXAMPLES=OFF don't
> match anymore.
> Building Docs is enabled by default, so since the bump documentation was
> installed.
> 
> Fix this by setting all three Custom Variables to OFF.
> 
> Further align the set flags with the host build to have a more explicit
> picture of what shall be configured.
> 
> Fixes: 0f5bb364c6 ("package/sdbus-cpp: bump to version 2.0.0")
> 
> [0] https://github.com/Kistler-Group/sdbus-cpp/commit/0074c79e7fd7983dda3c2a4e4ac7febe67751a28
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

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
