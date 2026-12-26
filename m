Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B58606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q7DE1fuG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24D36405C0;
	Sat, 26 Dec 2026 15:19:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PgrcB5vVf01c; Sat, 26 Dec 2026 15:19:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 56BD8405B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298376;
	b=TccU3HBjp0q7tquCIaI0ifkYRUOUU5maaoPAxHa+6cQ0miZNrFN2HkWqElG0LgG6H5MO
	 if0Miaod053Suw5kQgJsT7wdBK+I1qs25AmJY9NUioqVeVhveG9nN/poQ5UGie/4nD3pR
	 umR1HiIACfY/sxwE7DE5EpwMGXQrCeXCZfDZPQG1k/PhFvdWpDvOUdUWvZoI2ABwVHw6T
	 dtAlgbOxiOqDtVbgJY86luKjJSUn/5datE5jEugHkjN83KfiDA1NulP4jqjIk391ueBgP
	 YdWclYnH9w9ZpcSyGIgnFJhAGLAlBJ2NtljddtaW09mpB2mQOntdFu4FOLZBIxjAA7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ymOr9MBhUCO2zkhsxAe25XK9CZS1mqWfLWgDHwFZHOs=;
	b=AmgTi/kolVHFtnSs+WfsWHfXuzLRODLzH/be5Qs1vxJeJQj8IdMLU2PMKU4LgdDp6wmp
	 7oRWUj6gKsHV9aH/BQij+yDMJXBcy3UStjtSK4UcNM55/EX2Rnj6JgXXCBYwCqcgo2hnp
	 3hjN/HP1/psEKtyUNhHA/07qC5IeF0j/37PiarbANQQYRoNvwFhaKkNE1T12xq/HA+zoM
	 xYzMWncrUeavc5Pm85v40ArZw8AxC0TgDZIX5wv0liZZ13EH4Duta4yzc9o6HxQBdGSEK
	 flpUkGPBSSIvWulDT8PYGGQ3YZMrzIb9bB0s+f7G/KIUOWC2UjOweL0xkE5LQudaAHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798298376;
	bh=ymOr9MBhUCO2zkhsxAe25XK9CZS1mqWfLWgDHwFZHOs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=q7DE1fuGrzv1X00xE6VJ2VapCCwmqXZn8OSOUFAynAkuZXOExIE3r/hig1LHObYKf
	 GOV+vnn8WVvxKRhAJ9zALcMAxU1/MN3aiZvYKQtZq1Xix+SkW+5cJ8EnIhHsHKSxdX
	 ZP3EB6hYrMOypIs698C0iuNexaeh9JtvRRy1KVmztn+6gdldc2ZlRvtRfUq1cA8uSY
	 MDTTClL99RL5mFM5dIIEs/VEKKdjJCCNazpspvhMESfQf5/XTeNrrhhhwON+JCkZXa
	 xXvZqPKrEPVUI6pT7sX5GuDv0GpU750URzN0PMeKOCxHMEYM8TMPEHN0umbnzgbv/n
	 S1q2BIX458whA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56BD8405B1;
	Sat, 26 Dec 2026 15:19:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F2FE9266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:19:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D9321405B0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8dRx-NdiAs-m for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B25C9405AA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B25C9405AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:19:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A838DC0A29E;
 Sat, 26 Dec 2026 15:19:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 968BF608A6;
 Sat, 26 Dec 2026 15:19:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6464E11550051; Sat, 26 Dec 2026 16:19:27 +0100 (CET)
Date: Sat, 26 Dec 2026 16:19:26 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay_a3FOzzsAPzas3@windsurf>
References: <20261130133946.4074437-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130133946.4074437-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fwupd: fix build with NLS and a
 separate libintl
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

On Mon, Nov 30, 2026 at 02:39:46PM +0100, Yegor Yefremov via buildroot wrote:
> fwupd uses gettext() but doesn't link with libintl, so with C libraries
> that need a separate libintl, e.g. musl with GNU gettext, the build
> fails:
> 
>   ld: libfwupdplugin/libfwupdplugin.so.p/fu-bios-settings.c.o: in function `fu_bios_settings_setup':
>   fu-bios-settings.c:(.text+0x1c38): undefined reference to `libintl_gettext'
> 
> Add $(TARGET_NLS_DEPENDENCIES) and link with $(TARGET_NLS_LIBS), as done
> for other packages using gettext through glib, e.g. libjcat. A fix for
> fwupd's build system has been submitted upstream [1].
> 
> This issue has been present since the package was added in commit
> 3ec6223b14f7 ("package/fwupd: new package"). It therefore affects
> 2024.08 and later, and all maintained branches.
> 
> [1] https://github.com/fwupd/fwupd/pull/11519
> 
> Fixes:
> https://autobuild.buildroot.org/results/73a3f8e1c1bd68fd628ed08d2cdb76380a920dc5
> 
> Fixes: 3ec6223b14f70beca551c5551d22f118db54c2aa ("package/fwupd: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

I've applied to master, thanks. But now that your upstream patch has
been accepted, perhaps we can take it in Buildroot and drop the use of
$(TARGET_NLS_LIBS)?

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
