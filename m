Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE3D606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JV4buf+R
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69DF560629;
	Wed, 30 Dec 2026 10:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7obzfhbLiQNl; Wed, 30 Dec 2026 10:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7EB7C60687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626183;
	b=rNBZa+vSVK4tPtZWEqUsnHuO89r//1am3w217P5/gL2YnfAq6UYcFFwp4Jke+q1nOdaE
	 yn1s0kI6swVDXX/OJ8uNcMjOhmaU/zTTcqA41RQL7PlLX6J2EVqhsw/wiqzcItt4QgEZe
	 a056SohjV8BUo1xT+kZamv0E+qDP0Ru5PcBwzXKD4LBig8KqQRbSjNx/Y10vRu1gs2OZP
	 Kza0fNoIfIfUX2W097w4549kUSmUF/c5qzvx7BiVPGp7r09mWDskovdFKESIMRTKXJ0HN
	 x2XGjusJDs+Dmrc5QpVzJiLE0JWFTsd0pOA+VpIp71NO5I1tymFhzRni+r6ck7AFmUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mCQZcAjXymFjEr6kbVAbSOwOPDzvE++04tbzesvl6rM=;
	b=QlcfxOM8vaJEKHep11s6OQ6rMyCEbJ7CX4BDAN45CLbeDI2uOtyarfK3StNuJq+SEWEP
	 lFZMArLF2iqd4cZl7mDQdfjAJJRK4wLBnqUSSw7OpwfYWMBFD+YcqTK7ssbVMVHkjtnLW
	 S51TZbV5EcyNbwlNlFqsyEzZARxF5n3NTXDpj5BJX9Kl1IHuY1L6eqqp1huDKVIQ/LzuW
	 gk2eqfYh+et58erNhLDG0NTxHR+I+WmptX79Zt3TnFx0YvPeMQrgama2F0fT8L26Expis
	 4Pla+Dw7RlIeFTFUd6e5PnrS7kviUzispUFo0EQ6fO1t2/Vl3DBKHb0Kwcf+5CMV7Gw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626183;
	bh=mCQZcAjXymFjEr6kbVAbSOwOPDzvE++04tbzesvl6rM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JV4buf+REIAn1H7Qvu5EtncRnidk7o3shy7QyNLh+kuWqPxakiSwqSLEvjvUW/x9o
	 eGxZcyYX7P3M/nf+0bR1Z1S5CoC99tYCJt0hyHazK2YWgi33qBMG8Kz8EmWmAvEFsc
	 jWttE7sx0UFzeoIFWQghTrIEJ7YASNY/ECYRvH5Niq/TSsdEvyuAsUUkZs9L/D4rzm
	 ODIvD2GHE8/EMx4K4/TsI/Ualw0BDIimxgcVEqTZoGQe8jkMtmLscfeiUgF+snHkFP
	 5FPRYHlzPuIjcWKUywM3kgT6JJJhpoSHBbLYwbGMiWjbIwipLgdh082bEphbmy+/hp
	 OttV2jQ6CLFtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7EB7C60687;
	Wed, 30 Dec 2026 10:23:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A6409D7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8C45960687
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FmKiaBJCKL5X for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 94AB760629
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 94AB760629
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 892571A1CB4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 586DE604C9;
 Wed, 30 Dec 2026 10:22:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EEE6111550051; Wed, 30 Dec 2026 11:22:56 +0100 (CET)
Date: Wed, 30 Dec 2026 11:22:56 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Marcus Hoffmann <buildroot@bubu1.eu>
Message-ID: <azTbfd_ARElq1Po-@windsurf>
References: <20261229110800.2860196-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229110800.2860196-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-cppy: fix build without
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:08:00PM +0100, Angelo Compagnucci wrote:
> cppy lists wheel in the build requirements of its pyproject.toml, so
> the build fails when host-python-wheel is not installed:
> 
>   ERROR Unmet dependencies (checked against .../host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
> 
> It worked until commit 13b242fdaf77 ("package/python-setuptools: remove
> obsolete wheel dependency"), because host-python-setuptools installed
> host-python-wheel.
> 
> setuptools does not need wheel since version 70.1. So add a patch that
> drops it from the requirements, like for the other packages.
> 
> This also breaks python-kiwisolver and python-matplotlib, which need
> host-python-cppy.
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
