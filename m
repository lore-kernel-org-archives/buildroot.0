Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D8B606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BJSEJD7a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56F6C80BDB;
	Mon, 28 Dec 2026 09:51:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jqDD9ELmzuaZ; Mon, 28 Dec 2026 09:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 99A8280BCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451471;
	b=EinCno5K7zosOHJs7rs1FZrO+i8UjwYgN82XORIue8uB3/NonwQdsQ6Ar3adFo8s8cQ7
	 xFrkN1cZPgkbjMTpMOUMQ0nubN36+JvKJmC5GMY4teWslB/XWo2p/G5WZ3Uy5VfMWn/PJ
	 GyExUGX5sZHyGBlzijAsUptHDN0u3U2SAXJtJfcUuvsQstTCykhbPcjbSbF2tFl3Nb+up
	 YLrJ2cGOZBsosfLIwO2y0exo5ApER+bkY8lM72yRWq4DT4mumdj+tQlzIDDck0ogCoRLd
	 C+eZg6LBbt0/xBQmvh83/fJXByGiuYc4aJuF2Ujc1JyMGCK5ZHYpvuYiga2ba4G51Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S51t0yj/PuQIRKM3pKkGFLDiOxFHxtmmiEP6K/pqpvA=;
	b=hErAOmOE60sCTW8oETLxIk+BEmoPxx6TRCCy11yhyOnC7KZuIXks4xDvJL0Wjp+mstdg
	 Z1/aTwj9tJlIjD+bVeRhcdUm/ALJDWM9exPCBH5mpwFyYLHz7XRQZoL8+uQhFGbdH4d7f
	 C50cl8nGOYXw7c6fylsgnQXpQUybs5BUnOjQJgGGM/zke87MSr3YwpMeBS20x+c8Q8J1Y
	 /Fx7lOZ/4yeJUkUK6P+DEFWlqsQhs8PBCklXlTcO0vNdvPtWgYfPkgxHVmSNuGvRVACpE
	 z5mgnyy0PL6knyv/ftq22l/6o1M5oba0s8MqHnF8WWu6auAUbLOKiF7IO6v8oI99kGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451471;
	bh=S51t0yj/PuQIRKM3pKkGFLDiOxFHxtmmiEP6K/pqpvA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BJSEJD7aU3eHyCfncx/IKSvxAmJ2xgNTkSuzoeaThiSF+2PZw5wszHDN8KNduTCw7
	 /AXUEZkoes1sc6nNdfCtUZmlSYFAG3sNO84Mk1Iwd8bHn03yh5Cz2VuFL5VpY1P74r
	 v53NOO6oLGMyRYAXv85Xpqaz60lfDODocDB+pQgXHVZlCtouhOIXGBPKT1fhy/vOsG
	 EOy/H1IuzaipUCHSy4RFFdPyFcwnTOFzktLT7FiLLbBwD+n/qkZ9z69tdwP7OmW45g
	 wXsQ15F5MvBBXLuVzGVVR49mog42BUmptoB9vvTFLeGGuxdkzTwXHabnf2IEI/hpjJ
	 Jqlb0bjY+lvFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 99A8280BCE;
	Mon, 28 Dec 2026 09:51:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AD442A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 10D7580BCE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9eG8VQgVDkZL for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:51:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 250AE80BCD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 250AE80BCD
 for <buildroot@busybox.net>; Mon, 28 Dec 2026 09:51:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B56FD1A1C77;
 Mon, 28 Dec 2026 09:51:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8377460776;
 Mon, 28 Dec 2026 09:51:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 511C111550051; Mon, 28 Dec 2026 10:51:01 +0100 (CET)
Date: Mon, 28 Dec 2026 10:51:01 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
Message-ID: <azIxALbITV9nRnRp@windsurf>
References: <20261228092638.403230-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228092638.403230-1-francois.perrad.86@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/prosody: security bump to version
 13.0.9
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

On Mon, Dec 28, 2026 at 10:26:37AM +0100, Francois Perrad wrote:
> see https://blog.prosody.im/prosody-13.0.9-released/
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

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
