Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9189606A336
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 20:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n9WXadP2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 915D9807B1;
	Fri, 25 Dec 2026 20:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dJFeKfpbja_a; Fri, 25 Dec 2026 20:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BF66680805
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798231011;
	b=fIg4Y4HBpfL4aZVgy90rF8lrUo4qSI8feQcQS/F4dh1LZASW+S035aSRX67AdDmX5JE7
	 mTiyvNe95sBOQ8LwB78R524aHMhWlQPvNhE8vyOflOixEJjPF2KFtSXaToHXzdK3QAdNC
	 Y+09z7lMG1WtFdntQ6xkNCt7h15MVlkdtvd9j9VykQL7AnR12mUlTrbz7bvXyaIN8dEK8
	 bBrP86LUCkmj4i1Y48jfWojPB4mW9AqrvGvi0Q0hJkr/qiLeMSDkyEHP2bONybdN9L6tT
	 Ts48FbMX48d5snG6kZi5kYSfcDDqLeDnfMH3Awm3H1/BJ+w/guumPyXgywNaR8AbcaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798231011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=11qaY3/NonsYNjZvlMra+EZ0wFvJyon8mnqOSM8tzD8=;
	b=fYN6IGAHoCKHB18QAf6VlzazcrQCUMbwg7953a9f/Q39lnHK6BhxRivEN2mZy04Wx3MR
	 y2DkzK2cBo2Vh8esKbauKqNydLBjcNY7uQloOAY3qSfgcYjZUwhsySznb0qFOp02MpfiP
	 DtPDYLpknKeYHsuP0AzUhhLqrE8M7kMjnxN67Y3HTKm+KV6Jl+CglYfBuWVkKGfHWGUwz
	 jCTG/2ypJh1ZZETIibg7pCn6KYcKrcofIN+ZFqBotB1qHdM2Vq6wJ8LdrPItCVypsT6Rp
	 qE3Eu+mLeGu73DM0vAebf/19hCnhx1Arm4OS/M+RqAbAHO/VK5odDb75gCALWZZ5XIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798231011;
	bh=11qaY3/NonsYNjZvlMra+EZ0wFvJyon8mnqOSM8tzD8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n9WXadP2vCk5NmKjlwAhoacY5K7ECM7HQnDUHMLp6q+rBX2pBrtdSW7RLXqnFuAe7
	 s097uCySe8tS+Vw5XV41MiI+r6nMroJBh8vwQ/DC/ek6gkz1jyY/G40eAs+z1bOAM3
	 yff5Qz53MZm8iV9tkYekHTIm+TzWIK6OyrkoIR7EgCt/8xC76Ld9qrvNlAENz8lrw4
	 2vU7z2JmbrYixytgdRFcOc9TdMzOF+7Eixb+8X+QCyC6isKFbxKjyPexkzKWWZ2uPr
	 F8z7DC+T4vDVsC8KQI3mPZkELp+dRi8U5YiEpP7NXKAmK3K17JdjRv7CfwiBemTFxK
	 lZz4bAAS0Qh1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF66680805;
	Fri, 25 Dec 2026 20:36:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 067D8345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:36:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E1D956063F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F3zGg7S3qhKW for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 20:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F25A56061E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F25A56061E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 20:36:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id EC3F74E41AC2;
 Fri, 25 Dec 2026 20:36:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8435602EC;
 Fri, 25 Dec 2026 20:36:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1349611550051; Fri, 25 Dec 2026 21:36:44 +0100 (CET)
Date: Fri, 25 Dec 2026 21:36:44 +0100
To: Leo Denieul <leo.denieul.yoshino@gmail.com>
Cc: buildroot@buildroot.org, Dick Olsson <hi@senzilla.io>, 
 Sergey Matyukevich <geomatsi@gmail.com>
Message-ID: <ay7TsfMEbL09UW26@windsurf>
References: <avWSR9xikrw3Gu0u@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <avWSR9xikrw3Gu0u@leo-ThinkPad-P16s-Gen-4-AMD>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [RFC PATCH] configs/lx2160a-rdb: bump TF-A and
 generate SRK keys at build time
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

On Thu, Nov 12, 2026 at 11:17:43AM +0100, Leo Denieul wrote:

> This patch applies on top of the series:
>   [PATCH 0/2] NXP Layerscape secure boot support for TF-A
> https://lists.buildroot.org/pipermail/buildroot/2026-November/816615.html
> which depends on:
>   [PATCH v8] lx2160a-rdb series (board/lx2160ardb: new platform, ...)
> https://lists.buildroot.org/pipermail/buildroot/2026-November/816061.html
>   [PATCH v6] package/qoriq-cst: new package
> https://lists.buildroot.org/pipermail/buildroot/2026-November/815882.html

These are too many dependencies. Please send a complete series with
your work.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
