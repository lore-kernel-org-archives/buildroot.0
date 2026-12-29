Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB6A606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nNU8rrJ2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B23F48053E;
	Tue, 29 Dec 2026 09:11:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id emCZy_ndIE6y; Tue, 29 Dec 2026 09:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DAF4A80562
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535496;
	b=hG6LLMeR3ktA6u9TK9p6AUjG1Wk+5iJR6bGeZmbFl8dImr2wtwnRn21CyfFOjlFS43vx
	 Qp++ZCU8TP/mqxy6grfPkx0NRAEdG91cPYPUWs4nT1qAELmHUwtB6qZ+CPrSj8iJunhAg
	 K90FNe+LUv7ORy4I9zAyE5HEwZQPikdfTCG34Af+NE/g4HpbJCNP43ZGliHVW1e9kHLfI
	 i+0yhbfYf4sS/7SmU+HD3l2lGVvHiXHNOhCrXvaImmM1JvtaGcCpirKmLWU02eRbMnYHe
	 QImdREx3y3WmQEGI7R5knBIoKWKKyjhhr/qu+WItsulBpoArV+eIV6ifZuuy+uQD/qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PZ3/J5KLYqOiByl1jnkI8BcKDip09tzwEhSl/4sHnHg=;
	b=g9rK3QZXXlIgIeahScoQLe3xhF2FlmgjIZFW6Y+VGBjljuzYpl0atIHRKG+Tm/sRWWPW
	 GCJreXrVUnaa7fPHtNGxAfGZ5MqZ+lqUBfXSutGsAqnju531WWCrFlpiYO3M84vf+gbVE
	 QLlPPHkMXdfNj/AjErFdGJliBDW93rgByli0xnwdixCFCKooNKgfAxbW1HrYwN/8IMbNk
	 Tni5nqfq8ZVM9G+eMb0wERU+IOAaxX/F1d28tSKsdKqXyrmfhS9gIG2mkn2ZnaclUohUk
	 JLKsKvhXvFQO/cJpOKVBWYL3wESzWmMeKZt/f5b71y5wIZ7wmtQc2ccBX6h3YItI8/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535495;
	bh=PZ3/J5KLYqOiByl1jnkI8BcKDip09tzwEhSl/4sHnHg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nNU8rrJ23NETDT4K2YC5IJzJRYdbSwyxVcPQehiFTF+5BAj4YAp4A/59+w/otwLZC
	 AnjDxMiJ9lmmcmQC0A8Xar7pEIYTwIiHlxej/rcfFyPi1+EDT1lbyBqSYtJ8efyjMI
	 MqDg21+dfP1Rkv6VcnXIYnCsVP1/dcK+FJjyJ8nKJCvd8mNzug97LD+ruvyS6WVP60
	 dE8smS8+LSvG7JdApyfVdCbn91JXXqlHZqkyhWFs9X/0+bey75qgnvGdQKLU+ihNYr
	 6Wude1wbR/vL9MQWknjuF7ryxv0pha90tosd+tishfCrrEBRNuqH/Ctd112t4gaLre
	 IdQQn6iftvV5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DAF4A80562;
	Tue, 29 Dec 2026 09:11:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E069149E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C66598029A
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MdhA9OPpu6Aw for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BC8BA80881
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC8BA80881
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7D1AD1A1C90
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:11:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4B8C160772;
 Tue, 29 Dec 2026 09:11:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8E42211550051; Tue, 29 Dec 2026 10:11:29 +0100 (CET)
Date: Tue, 29 Dec 2026 10:11:29 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azN5O_wPYDZksryr@windsurf>
References: <20261229002055.3551082-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229002055.3551082-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/can-utils: bump to version 2026.12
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

On Tue, Dec 29, 2026 at 01:20:55AM +0100, Yegor Yefremov via buildroot wrote:
> https://github.com/linux-can/can-utils/releases/tag/v2026.12
> 
> - Drop both patches, they are included in this release.
> - CMake now always looks for pkg-config, so add host-pkgconf.
> - Enable the new optional GPS support (j1939-vehicle-position-srv)
>   when gpsd is available.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
