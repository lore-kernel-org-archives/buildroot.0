Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32E6606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XMEOGaRa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 851744039C;
	Tue, 29 Dec 2026 13:47:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 65pJXKJCmnOe; Tue, 29 Dec 2026 13:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A9B74403A9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798552032;
	b=P9taXYeOhs49J8d/ZSdk70SjOwPdHQ/oXksWsO2q/al8YumtFrkdE/QheFO6Tf2l0Zxt
	 jFxpdr8ILGO10NZiw+XQGOxZ8+W8ZLigGVdAVsol4s2HACLYSWtlnquGaOZsDYGGrl+ds
	 jfQBZNl/67Vx9lR6hRtUgurhfQbj46x0a1LJJIhXDJuHfMsLMQlEBOSlsbNkUf1ufw1Tc
	 0uwlkx+A8COdA1ppoIYs42+lihP/q4Af+9d/a+ImeXdmCDyQbEm3LLU4lCqjWd46IoLoF
	 hZ5q7LTHk5PRJuSPSYSB9nsySFjXNpV8/c6L+XlgtCiB8LwXL+ISXen/W/64dUzhl1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=L0lUUE3S+zvikpQzzHtguBmIMp8ftCqp+RhCaAGIUKs=;
	b=W/E0kQPZDmv+c0fP15yKlg+Usn2gGYSRo/i3KWBvnjM6g+Dpb1jhUCIqRo31cpIA0TbF
	 ulObHxLHVVS3FjoXVvzIPu9z1ze46r5gvkW0DTfVH+gbdQNyll0NVMOTen099wb4QgUvs
	 they+uT5zbh3PKh8QBLo/liBHrmmocBdmTpj5fr1owf0pjM3vnIQCxj+MSbh7ttNd1/ky
	 gor6SJCFM1azsQuKI+t/lxNJ7IVQrd0gvq8DZkPhPrYYHkYsSrWy0igbvbW5cE8UDdC6f
	 Iuuwsj8fVak2owwHcXjqlVjt5MVBdxQGBDx+yZbWMlaMfAwn74e3cQfAWCH8YC3UZxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798552032;
	bh=L0lUUE3S+zvikpQzzHtguBmIMp8ftCqp+RhCaAGIUKs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XMEOGaRaz1zc7qqfJ1pIGHnOdOeSDBXWKHOPYyNnaEx01TSBDla/7RLNpmqH9Baku
	 LWQI2JLtqPCUnXLFgq3zb0OhV++gzvmlQVy9Q+961AWBSm8VxvQ6jsgR2pytj/Ag9+
	 FddqO9RQ/t1agEfjMTEafTgU3PyaS1nswaReVU7Aea5DD0Hm+D6QkH6d8sYQqvJbNm
	 fqKxKZW/H5hASLzQMYbhlE+w7KP4KcG5HKnR7EVqsdO6FJTuNI8Lt5xcILxd7ue90w
	 naQm/l0rvjojLZniV2tl1Rtyi7a/5EfHKwR1GKmSPYI9MEqP0HluFiM1m06x/mjC0O
	 +fudc+JlA5JTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9B74403A9;
	Tue, 29 Dec 2026 13:47:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A2412F5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F5F84039C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YIl_GXvq-OBl for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DCF6540367
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DCF6540367
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5B8F41A1C96
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:47:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2896D60772;
 Tue, 29 Dec 2026 13:47:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B764B11550051; Tue, 29 Dec 2026 14:47:04 +0100 (CET)
Date: Tue, 29 Dec 2026 14:47:03 +0100
To: Will <william.sherrer1@gmail.com>
Cc: buildroot@buildroot.org, giulio.benetti@benettiengineering.com
Message-ID: <azO5SPEH5ZMaplr7@windsurf>
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
 <20261228175614.3709502-1-william.sherrer1@gmail.com>
 <azN59xCoPqlzhcRW@windsurf>
 <CAAbgDwrs=EuZ3VSV45z0GLRGKRAChvcEYKTz_SOQUBShYdamUA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAbgDwrs=EuZ3VSV45z0GLRGKRAChvcEYKTz_SOQUBShYdamUA@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/1] package/pkg-cargo: add support for a
 crates.io mirror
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Will,

On Tue, Dec 29, 2026 at 08:14:12AM -0500, Will wrote:

> > The patch looks good to me, but some parts of the commit message are
> > confusing (have they been written by an LLM?).
> 
> A part of the commit message was LLM assisted. The approach is mine,
> and I did the testing with no mirror, a public mirror, and an offline mirror.
> I'm sorry for the confusing parts. I will reword it in v3.

Thanks for all the additional explanations, it clears things up.

No problem with using LLM assistance (at least from my
perspective). What I suggest is just for people who use LLMs to write
commit logs should carefully review those commit logs and make sure
they are really clear for the human person who will review the
patch. From what I've seen so far, LLMs tends to fall into one of
those two categories:

- Too verbose, drowning the reviewer into countless details

- Not verbose enough, to the point of providing a succession of
  affirmations but with missing "connection" between the affirmations,
  making the line of though difficult to follow

Looking forward to your v3!

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
