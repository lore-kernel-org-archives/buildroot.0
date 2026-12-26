Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E84606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OapEmnKA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1CFD40552;
	Sat, 26 Dec 2026 10:53:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vAMG0-7YU7Si; Sat, 26 Dec 2026 10:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 53CD540572
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798282429;
	b=M/T5yLG2/bCEdXcdFhmySeAp+TOGzGM5bY0vk58vB+J6kvmlmMDCVKdVrwCWLM+FfTIp
	 5vDO5nGR9L/3XLpTxtrM3fu7c2dOw2akwofVKWqJT97gt6cJWKTnKo4VMF9L8eTqJFAUv
	 ne956mLYt7LkbLzHGqyQT4GcoXncVzQUXo60BqpKN5ZKLyVZP62CYkLWJOEPuZk3DTEeW
	 5oRtdWWfefiBgpn71Tip5s7oO0HePML2DI6pyKeq3Iq/KFmKhu3/abLKWItC6lz7VMQnt
	 AFA997iDasmXQeYnEk9oCsy3w8cfq5TzRw1WAWmcm7nFoQRxWdj4eK+aW48I6bY4WDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798282429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DmdMqimKGQJX/q/Oh9ocj+FYNmSRme8CvQQ7GERRTcs=;
	b=bJBEEPVSZ12ICBe5kV49nL1W4A1qU8qoWx1LN46ajEZbIaRI4y/nZORTd0jkFT+fXwLC
	 eSu/GHq3uJcZYs/syWWsPTTzsT/gcY+T9fFyWrS5szu5wEKBcVe2OsdDmiKFU4s9pQo2G
	 Gah6lFMK2c6zcRdiIgurk6BFnDTFrK5ZK4T0QvqNZaq3PsAzIRYBcN4pk0ibm+ctCPUe7
	 RosNB1bPW0tPjh9+vtPud6m29eebPkaRleRXosS6hObEV9Bk9DbyjrrWzugIYfjR70m/R
	 noKnQGqo0Sk3duarpLKbtCwaJNfUCYStR0ik2+rfkaXGD8uE+DmfHzC8CPyyZqDcn4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798282429;
	bh=DmdMqimKGQJX/q/Oh9ocj+FYNmSRme8CvQQ7GERRTcs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OapEmnKAM/E43ojBuG4Dpm3NKoAlq2n4XiQKPJV1vm8ucmIiDLfxEhTW1tlbKMYhc
	 GbkjuDAx5rLJ15Wv6tRw/uOFbEG17ptbl1TEfrqLRv7On3SbvZEOBuoOn67HVCmz3E
	 yL+sQ9QfAxyIeZAl5Ndv9xAcJt99gRfmCVL3FJFjoa9ps3UKwT4oGYpMTH0fGDdFKu
	 sqXkeCUGhAYcnXT8DkaphFoHuItYMh8ixyO5GX6kvbW78YhNxMuQTBP9FxIIr5MflH
	 fhPoIy+XDK3+I4UVkocOZAPGzq4Crc8VXMpGeznGen94wAW6P2o1nnrBtp+QDeGlWf
	 UGkGZWDS8Xl7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53CD540572;
	Sat, 26 Dec 2026 10:53:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EC8D16C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:53:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DE335400E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zp-to1OqBTYn for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 577D040048
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 577D040048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:53:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 672FCC0D63B;
 Sat, 26 Dec 2026 10:53:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 48E3B608A6;
 Sat, 26 Dec 2026 10:53:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 13F2411550051; Sat, 26 Dec 2026 11:53:38 +0100 (CET)
Date: Sat, 26 Dec 2026 11:53:37 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay-cmumpIY7SeEBl@windsurf>
References: <20261121165037.2913283-1-angelo.compagnucci@gmail.com>
 <ay7r6LplaRF3qukh@windsurf>
 <20261226102407.1876432-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226102407.1876432-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/swupdate: add embedded lua
 handler config option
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

On Sat, Dec 26, 2026 at 11:24:07AM +0100, Angelo Compagnucci wrote:

> That was the idea, but it already works without this patch. Buildroot
> exports the variable, so it can be used in the swupdate config file:
> 
> CONFIG_LUA=y
> CONFIG_EMBEDDED_LUA_HANDLER=y
> CONFIG_EMBEDDED_LUA_HANDLER_SOURCE="$(BR2_EXTERNAL_<NAME>_PATH)/swupdate_handlers.lua"
> 
> I tested it with swupdate 2026.12.1 and the Lua file is embedded in the
> binary.

Thanks for the feedback, makes sense.

> Not Applicable: https://patchwork.buildroot.org/project/buildroot/patch/20261121165037.2913283-1-angelo.compagnucci@gmail.com/
> Not Applicable: https://patchwork.buildroot.org/project/buildroot/patch/20230919042236.557974-1-james.hilliard1@gmail.com/

Patch status updated.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
