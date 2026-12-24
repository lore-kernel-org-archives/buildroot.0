Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B73606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tc18od2u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 273A140C9C;
	Thu, 24 Dec 2026 10:49:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cdtp1cjh1_ip; Thu, 24 Dec 2026 10:49:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 47D0640CAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109355;
	b=FeHL57ifZepGXqxr9FEdHMvjCzU01jsND0kXhVTfnEMDHK9aoGffq6WNVoqb9YB1pvxv
	 yVeB2Y+feW2FLZz6VTH6jCYm4zHJWOY78Blg70WaRMivpws6NcOxar0QDdZSKjjvl9EOP
	 /ifrveZAgfH6c89TZrq6TmUCRfVbNYuf3xWJNE8XloOI3frf7j2XRpJ9UqtZDz40o0ITa
	 kzn+otLV8Hhuw9uYh1mMiWbmrEMkxC9AF6HztgXscqBhA4SopZMk/0sjjGKSVrdTF5zsf
	 DIn/2zrpBBl8lOAWtt4KxkUCGL1ejReTp2saK3cWjxt4glbYHsB0VRkXPu4PH7T/5mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lhesTPiywOesGTf24xGkU9SARr1glizS1EVpwdx/XF4=;
	b=TAHWtogHAm+cGocm0VDYxUhsseGMKGYwIW7mHbFijOGPqkttkGYUswLLftO9b5kdWpUR
	 AtxvFU7IEN8KTwC326LzHg5796VjjTw4vrl/MogP2O2U+lGGXZvDdr9Y15iuSU+IoUbOl
	 PxMh5ZF+qTMrYc5sYn7XG4P7/CwD7zIApgscwBMUHc8l0JdNrjrwg12ArJf9SJasJL19+
	 I5vuiYw9BGP2fw4v+/D9OoCEMCUCMp68MEkf66UlkYdc+8wJs1kV8qd1Y+u01tP2VVDRZ
	 Hf/8YTNuuhkqmdFxxEdxYqbiZ3ea6lJZSf5kc7u/y9LLHqQFWLPJZnEAzJ7IhaUXaUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109355;
	bh=lhesTPiywOesGTf24xGkU9SARr1glizS1EVpwdx/XF4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Tc18od2uRzWKfz1MJ6ITutFJ0KAPR37gf319KqXAMnjYn7inftNy+6goNs3v8Il9H
	 mXVSv7dZFM034zZXvsJir+HZwfTYwTd/u4OfUmU6SahNC8duboA99ATeYbCYcRDSSg
	 fq2ukSEDESG3KLVYmo7kxfhYd7m9w2dPRu0Xl/9yZZl3WS+wvV3w9EHyVrUCw/3o/d
	 e5utOiPZPO+o+qm6QfmYSSCihvsYmzCDtDGVrlg3+eimDHA9oaGmDgN4bNJFz40FX4
	 8rqkGmSQKwQxxe9YiQhNpaooLsNV+lNaxUeX+lvvFcyUCWc3T6Ql0kOB4DzFFqCe44
	 OlwU/yu0FIM4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47D0640CAA;
	Thu, 24 Dec 2026 10:49:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 66E30D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:49:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 649554008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:49:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NFWQsC8G2aBU for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:49:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6B84D4042B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B84D4042B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:49:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 56E38C0D61A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:49:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1F0F4604ED;
 Thu, 24 Dec 2026 10:49:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E0DDA103C0F75; Thu, 24 Dec 2026 11:49:08 +0100 (CET)
Date: Thu, 24 Dec 2026 11:49:07 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Karoly Kasza <kaszak@gmail.com>
Message-ID: <ayz4oBvSmP2vE8Me@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <27acfb843b8f34f21ce13e064a324b362c90886e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <27acfb843b8f34f21ce13e064a324b362c90886e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/10] package/openvmtools: fix build with
 musl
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

On Wed, Dec 23, 2026 at 10:51:48PM +0100, Giulio Benetti wrote:
> On musl, strerror_r() returns an int even with _GNU_SOURCE. Use
> the POSIX return value to decide whether to return the supplied
> buffer or fall back to strerror().
> 
> This exposes a second failure because musl provides neither
> res_ninit() nor res_nclose(). Check for both declarations and
> skip resolver data collection when they are missing. Interface
> and routing information are still collected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/5354ddb41ad62add1ac1b99f672509b731c8325e
> 
> Fixes: d006737faa8b ("package/openvmtools: use libtirpc when toolchain has no native RPC")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
