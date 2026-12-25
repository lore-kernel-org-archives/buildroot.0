Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE56606A321
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tFIvb5AM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 864E540497;
	Fri, 25 Dec 2026 22:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRC8_47y-AdB; Fri, 25 Dec 2026 22:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9669940534
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239488;
	b=O/btOlAKrPj3jxng4q4yzBUvWLEktk7klGAfUC32m657sZVYv8QmWTN803N3NuckZKwA
	 VCgPPkRXk0KmTcuTUMiByo6sXgia4K0dspv9/r0n69/cQc02zoB3siJ4gvZFWPRYvieAd
	 sAyybMqQ1fUDShSXBZWvDlo1SuwGqaQ+TGAx+NNUhC0X90JNjDU+oTVQphvP8zboDjRjB
	 PTNL/jaAF8Kii4p2nNfvjP3Uw4E9fZV3ljCzC3KOkU+a05GsRpQfd/w9NuwOf03F72WMr
	 w1Tnba1FcuGioulydkG0bPQL9HuBje7HvaH/xL6n1c5JXdeeQQgVeMBpHGI3fYmhdPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3uMj+pn5Wn9gNx7wPOrdMsAL25l7A4vxrOB8jinN4O4=;
	b=cSb04seSgN9j8JCk3vgjQdXehIqwzwflExAE4XjiovHvIWJk3UmUisix/OP8kr3Zx3Uj
	 BIPjd2xajD+Uwdso8imXO2blEKi86Zdmm+ZVyB0mAkpAs50cPY/8KGyxBEXyUoOs8VW5c
	 MbaA7T3gpQmaej99H/T8NU9QuTbhS1x7yjWOj6yJkak07H+imTfK0dokiiwJGqU/qLjVF
	 wqHLU+7t4BqoEr7wY41qWNUbka3DKcQFQMqC+O9/Ox7yUdfRJ0zoO1tIpR8uUl/BWZb8Z
	 rz3PTWvEZWve6YiaCHibhL6nNwS2NcfU6f6kLPvfZpVTpPle3NIwridlILf+ILNBegQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239488;
	bh=3uMj+pn5Wn9gNx7wPOrdMsAL25l7A4vxrOB8jinN4O4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=tFIvb5AMzOx/POUOY0w4yz4frWPg0TNuPjZEwMAEk7p67jBG+x2u4bK+IioNWQRIj
	 ROtl6V0ismSL/zw+g8XBweWdk9Ogfvu4JivdrFhFbd2QAY2x3AhexMQW3STWrAW7lr
	 NJ1TggRp5GtlLXVJZ4FJToBbPzSwEUk3cvY1HmQa+4GkH6otxwppAd+IdcxOC1anIH
	 PNPVyqJyHSiaaQmHaXM/sVuGLqxfeMcaeQU5HfeI+u3+GStDJtKOTGd6+xxD/B6Rw2
	 kB0MayPhG8oI5Y58Ex0leywJum4cw7WS/sHtJ3494Uk/A/agXPgPMEMHBooVjjODtX
	 D2zeTrfDIvH/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9669940534;
	Fri, 25 Dec 2026 22:58:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BD722FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:58:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2244840ACB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MZo5Omm7nHd5 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:58:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 496D440AB2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 496D440AB2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:58:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 348371A1C07
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:58:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 09332602EC;
 Fri, 25 Dec 2026 22:58:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 345DB11550051; Fri, 25 Dec 2026 23:58:02 +0100 (CET)
Date: Fri, 25 Dec 2026 23:58:01 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, 
	Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Message-ID: <ay709Zz6g__P-tLz@windsurf>
References: <20261225220614.704921-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225220614.704921-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/crudini: fix build without
 host-python-wheel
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

On Fri, Dec 25, 2026 at 11:06:12PM +0100, Marcus Hoffmann via buildroot wrote:
> Backport two upstream commits that drop wheel from crudini's build
> dependencies. We need both commits here, as the first one only drops it
> from pyproject.toml but missed an additional dependency declaration in
> setup.cfg, which setuptools still also adds to the build dependencies.
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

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
