Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC87606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sMT8IxUn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B2446060E;
	Sun, 27 Dec 2026 22:35:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ySPAUaX2_zEe; Sun, 27 Dec 2026 22:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3E24A605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798410937;
	b=UT+ck/MzhMeIEE7/GHj3oheM8naED2LVblmsJY8yHLkv+1O3/hqGMBm3LklZPml4UAKG
	 lM2GZY3EdRMpkS98IkseUF+M4MJPVtJ505CMYNAaVpNkojHEAU0oT/MHDYT14qqcanfsF
	 Jn2ZkSee90k6WF1mATP7KzEoKwSwuPzvMGhlDXLpa5gxRWxflCKj7UY8KzCs/4FuRlFkj
	 zL34PTBiMRMRuh2VGBEjM2qoNeyxOBI3xN5t4HdmDfJvXp49I6oMRYw/flZSqQbjYDnC2
	 /dqh1Lokz3GPCmEj5fmB8pom7cjf66p3sboBPp/UQbN+pVfcGy9R/KXuzeK/VfISrqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798410937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sK4aJQ2d+XVW8F8P2f0AP+0UjNzpie+kot0RaTIWwGg=;
	b=JYeA1LBRyyFBFIDd67XZA2wI/epJgJC3XQLBVqihcgx2+k6ExExE8PSiqJHvcIoHhVIV
	 geCO7h//BymeaC81jgfk7An7p4rz6GlAAed37i0zhXrW1pUyCKS4r5b0Bpe+NlReBqUmM
	 mrYyGYsRrALqE5AHFgHpO3U9EMeBm2yisqOkWpGsY4x7bFdI6EkyfqwkQGxp+rx5qvYva
	 FDcSjNNCt256acu+sjPDn3RtT7Z5ETeuSb/xGnMPXSN1X5N1nXissmR/sL/X8rH9f4/+W
	 nb/DI1gTf/Yv3hi0oQjt4LVj3O1b+xTtGRylRjjXMeQraGm+BzJSLf4qTdOjYV8Za1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798410937;
	bh=sK4aJQ2d+XVW8F8P2f0AP+0UjNzpie+kot0RaTIWwGg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sMT8IxUnOqjywB5QUK5RTUyeLfs+1Ye61aQBZpDZi0villgG3s7wYqkGMpHQCyLxw
	 xYgvVPdu6nOETQDCBpczH4lOJ+eP68XofSH/0WdJ7tSr4LDhLnkQa4CAgW+oAe8Ybn
	 LuS9G7gG1XtcGq0DK1yoP5a9LNHBT/7wEr0pdcGf07jT/oG7weV01WOqdTWyDUpCwR
	 yrH9GPk9YXms/rD38NB2ihCjb28LM5pVjypXqrFPQoMMpzr/VEB4cfacd5OKSucnMK
	 +honJTCqATPE39HtwMAnCcz/4PH7JvWcohgs5FS3nlz0t0WuvBwV5A7bdtCfIHDE/5
	 qhDtA+eA/Vvig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E24A605F4;
	Sun, 27 Dec 2026 22:35:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8D6FD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:35:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D7C57605F4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:35:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hbya-lvdXnKi for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E9132605D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E9132605D9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:35:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id CECA21A1C66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:35:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 95B8C604C9;
 Sun, 27 Dec 2026 22:35:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DE8A91155006C; Sun, 27 Dec 2026 23:35:30 +0100 (CET)
Date: Sun, 27 Dec 2026 23:35:30 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azGSisf76lvK3Que@windsurf>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-3-fiona.klute@gmx.de>
 <azFXFgyRhXfWbeT1@windsurf>
 <9e7efc14-e9d5-4d89-ba2f-69b743c501b9@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9e7efc14-e9d5-4d89-ba2f-69b743c501b9@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/3] Makefile: build SDK archive in a
 reproducible way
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

On Sun, Dec 27, 2026 at 08:56:25PM +0200, Fiona Klute wrote:

> > Are you sure date +%s is the right incantation? My understanding is
> > that date +%s returns a timestamp in number of seconds since Epoch,
> > while mk_tar_gz expects an ISO8601 date (YYYY-MM-DDThh:mm:ssZZ).
> Your understanding of "date +%s" is correct, but the documentation for
> mk_tar_gz is incorrect:

Ah, so it should be fixed :)

> mk_tar_gz feeds the value to "date -d" to format it
> for tar, so any format "date" understands for -d works. E.g.
> package/pkg-generic.mk already uses "@0" to set the Unix epoch.

OK. Do you want to put your patch back into the "New" state then?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
