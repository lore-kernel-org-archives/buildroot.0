Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F197606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eHqtvJZq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 025C280BED;
	Mon, 28 Dec 2026 09:51:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SxgrvjDsccc5; Mon, 28 Dec 2026 09:51:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 206F580BD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451478;
	b=dgLiQW4Tmp/2yBgenqGZ1zry2pEamN5vHF41iJ1BtrxoNOq+QET6dGRYjCWQvmmlGjoW
	 TCoD9Z0KR6IyLb1WYaDwgvdCx/OPnxN2YQeeGCHJIhLdVN7LvU0CBSM7+UAJDzIJ1n+B0
	 vkbj9Qd5L72cocM9KE2kFrMblgFeMnoM6HJWT0WqOzzZUiUiDAAmEZbnkyWGwJujWNMyJ
	 aK6v1xVS41c7Yx9KXNF/pWq6tP6kYAHnCSUhyyVP0iL/chMC56AuLpAZBul0QgIg72wEn
	 KRaO9DgaDHiBpsIJvysP6bWm7bOw/xWjzFl02O+a12rjaVni0u4gBDYCrPU1l7Xgl3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5VbNZj7kA9GDrekxDtfTcw1cVErKjeupq/Slr3lA+GM=;
	b=JJLf5j/M+L++KCpDMsUCFsWkol7NyJGNoNtHNEeaTPDhbaZ4h7vbmayq3hy5b3mt4wv9
	 piHySjLkumT87owf8tABUr6IQOG6dkt8ih9UN+McX61Fd8b4udE5LInzxXWhL2JIAdrjG
	 Lm2/Krxh+pf4RHMwNZccJC2P7JAfUqLn9LAyavumrm16XMR4cZSkq1kXKL99FYfSbkUrj
	 d0tbIkjHJFQ7XEpybDehzgXOkOi82aupv8WI/WVFJpL1m43GdOZAGZZJXjWZQZJmEgG/1
	 SVKVGszEgH2E9c/DNglb0M4un732KKYCPQwIk6d+T22yX+sLxc46TYthpVktgc3B4wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451478;
	bh=5VbNZj7kA9GDrekxDtfTcw1cVErKjeupq/Slr3lA+GM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eHqtvJZqE7FYvhWR791k9+gNq0lP1mZ5d9bpSt3HaacPvS82Bx3v6LtfFd84Rarpf
	 Gg9enD5bsNo9c96KBBJia0S+zhZbWjAZ+Quvys0czeEgparLOf5V0TpxS1xXzPgY1f
	 gztW/IyMp+lgrSEprCvM/lQZwBTch85OFVanACCGHQASVzp9l7so2oO1UQq2MFXekf
	 Bsc6xGyYRfOjxajtp8KfLic5mbu1hKhtS00xGbvijptTcBhOUxLQcumDiHB9MxVAk6
	 9RJ4TkT+8hhCjPs1rxhc6fP0lkciHLzSsjQqoSAuYZog9ty1nLdIGxrzQCqBgUEDK4
	 sAcJSqWXd0nfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 206F580BD3;
	Mon, 28 Dec 2026 09:51:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5462049E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A8B46060E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tlZ26aNVT5n6 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:51:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 46BE0605EC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 46BE0605EC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 4A67A4E41B01;
 Mon, 28 Dec 2026 09:51:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 16CE060776;
 Mon, 28 Dec 2026 09:51:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 681AA11550051; Mon, 28 Dec 2026 10:51:12 +0100 (CET)
Date: Mon, 28 Dec 2026 10:51:11 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azIxC1gGAEAvILLF@windsurf>
References: <20261228093629.3153790-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228093629.3153790-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libxmlb: bump version to 0.3.30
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

On Mon, Dec 28, 2026 at 10:36:29AM +0100, Yegor Yefremov via buildroot wrote:
> https://github.com/hughsie/libxmlb/releases/tag/0.3.30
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
