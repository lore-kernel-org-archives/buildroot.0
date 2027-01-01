Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E56D606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxRB+Fmv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CD6E80845;
	Fri,  1 Jan 2027 17:53:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qjTgX1b6RxAM; Fri,  1 Jan 2027 17:53:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 911C680C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826028;
	b=FE+dXeYw6vMzVB2ZM1QphOpJTZvJnX4YL5AXKaCiw+VIvAFUaneJ1OVduDIfyx0z/MS3
	 hiIjoKpHwbslkvJtkfDYq4K+Nev5cA6oECgRkO3F6NMnbvMK3ML7eWMpYZG+L0yMmGEKa
	 nMTP7ulF6LNAeOFxwkmwaWlCSZ+JJYLkZlbO1430wneL7EU+64T3SMm7ZOqo3BiQicZjs
	 7ghi8kMeHIrtkew3hkFQenVxGQ/+Efq6OPzJ8R+EC1HjezL89e07PCIKtsAG445W96CVD
	 R0zp+wtrvG/uNY3ofh8kXLUU9Xf4sVe1zhjfjH3TsibWjkrDoeDwswOGjppqSTXeHHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=x1mgUlWi+LS2CEb4/EM/zjtd9FQQa3/2UnZtPqSyaBk=;
	b=Qp+V3rCSOM2EbWtQiolWfvTP0wAWZzONUuzodlErGj7CgaWUlAVj39yFUzMqpXlOr3WS
	 a3NCg9ndsXyFiVdFxi8hlL7vL2jjt6dXNmrEiRodKMqnziY/3cNdFWrQpNhI5LjFOLBQC
	 ABSvJmA6Ylg6jio8P+eDLKxPbe4q8WYnk6MjP+4aykXJ9RB3uJeigwg3XIfhEOKOsAkNo
	 0Lzuj9s+wlc2ptYyc/n5DNfk4fIvtbtyr5gYjamvHhrmLqhFJsjhsBYUyrkBcCYg462fn
	 ZXan5mudj9+uJn5GxwTY8K1tb2et4/VgBA3CKPZVMKCdjHQVfvmG8JKZ2DXtrLKAlXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826028;
	bh=x1mgUlWi+LS2CEb4/EM/zjtd9FQQa3/2UnZtPqSyaBk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PxRB+FmvJHEbgX9YDCK7U2ibbT0GUyO80vxg3iTdtHyJsUYhznBn7Ic5OQRfEAJ/d
	 8yfAW3WPEkKt9LNdJFtekDnuHRvg72/Sc7mQGeO07AIDRT3pDDNabXgBnlTn32szhz
	 YMTbrzhMQ3ZqFHksCcRCtUSSlKLVKDnr5Kw3ZaYZHKuDWQe1Pz0mO8+GRbmcrWnjVK
	 uhE9y6YuajF42WT4p2qzG7ZRE2MYK23MJWag6x6jb0XHx7lRe2bvlrM0zJTK/+eao5
	 nH4amTX+hCzwB7cWHfK0NBd5knV+7JNrdQkeAdrxnyIt93QxIgL2yh3gBH/wZUVrOu
	 PWLGb8nQ6u9wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 911C680C0B;
	Fri,  1 Jan 2027 17:53:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CF5D03C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:53:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C034480C0B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cOg1BP9weWCr for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BECFB80845
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BECFB80845
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:53:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1F69CC63445;
 Fri,  1 Jan 2027 17:53:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0F6AE608D0;
 Fri,  1 Jan 2027 17:53:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E10861155006C; Fri, 01 Jan 2027 18:53:40 +0100 (CET)
Date: Fri, 1 Jan 2027 18:53:40 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Marcin Niestroj <m.niestroj@grinn-global.com>
Message-ID: <azfoIG4loRT6Zfn3@windsurf>
References: <20261108213654.3157113-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261108213654.3157113-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/dt-utils: use the official release
 tarball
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

On Sun, Nov 08, 2026 at 10:36:54PM +0100, Yegor Yefremov via buildroot wrote:
> git.pengutronix.de now rejects cgit snapshot downloads made with wget
> (it answers curl), so dt-utils can no longer be downloaded:
> 
>   --2026-11-07 22:06:09--  https://git.pengutronix.de/cgit/tools/dt-utils/snapshot/dt-utils-2023.11.0.tar.xz
>   HTTP request sent, awaiting response... 403 Forbidden
>   2026-11-07 22:06:10 ERROR 403: Forbidden.
> 
> Pengutronix publishes official release tarballs, along with their
> sha256, on public.pengutronix.de, using the same version naming as
> the snapshots, so release-monitoring.org still matches. Switch to
> them and use the upstream hash. The sources are identical to the
> snapshot; the release tarball additionally ships the generated
> autotools files.
> 
> This issue has been present since commit e33cd57b2515
> ("package/dt-utils: use snapshot tarball"), which switched to cgit
> snapshots, although it only started failing when the server began
> rejecting them. It therefore affects 2022.02 and later, including all
> maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a80df61bc6da78c0ef368d64da2f9d471118a8af
> 
> Fixes: e33cd57b2515675d9aa1a9abdfdf8b21025705ea ("package/dt-utils: use snapshot tarball")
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
