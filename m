Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD9B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=feH5J3Ih
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5024980A8C;
	Sat, 26 Dec 2026 22:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nIpTeItcQBfi; Sat, 26 Dec 2026 22:49:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E16CF808C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325375;
	b=dCus0I9imCDeoo3ce8JCAJFTAgkGP9YBjplFucd+L0iyjPPQZkpMbJXEvaKAWB9ZsUEw
	 zGt7r/CvSqdw31HKvnJP8ntsdrsFb9KOAkQzVm5bjGIAgz5CJZEEH6k8rgjRLsTFigH3p
	 ARtJfyt4afZ4k0D/575Y7rfeTLh89049LRfDEYWtx4lbtEdQcvu5ssCMnBzM7l4T332/R
	 iOkqPZf4GVdp0SA/llEYGW4MG7WhCgwXwllw4BAyt9rVcmQxpqPw+H14PfYl6D5AsNYlF
	 MMvETQs/scDqEqr5e3r6LsqkRW0aqW4AcrE3acKdqaD/6jWfomvs2HA60UVVnJzNK4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vYUI7z2jzXHLpgXTE5D4O1O/iqaeQYZticvimqczPWE=;
	b=FLRxaq83kuRxMqn5hZN163m40UvAbMqnZ0aLrcCJwIQBjWkP6FAM0TnJm9wVS4KelILk
	 Evz204/KwapuSXpQesC3ecHTTmi94+SzgX1sXkghbMJeKYwmPbqFCPr1HsgsAnAy4dlgp
	 LSAh1BZRhXKjfrnB2qSnwAv2swBnM6XmpzfDaNTCgyHSDLtGoNrslvZDmdGx/sMegd1bN
	 F1me8QSaMtju3CFF7hHGOoH0pYvACAwVfGQmeEZiPJjN20KqAAi3hj/vdXdTnVGViyH2e
	 ZBZNp6ymQ3/Z0hF3O+Wo4n8RCU84pgYdj/IvDpsFcTPsjmxwTvVHZbbwELFzXBKIXJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325375;
	bh=vYUI7z2jzXHLpgXTE5D4O1O/iqaeQYZticvimqczPWE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=feH5J3IhP8+OIuUhl8cjTmCM08/Kkoa/fCjwJBgKB4jADDBwHLcf8YKIFIdCjKJ4W
	 GwQYq874TxFboKUvks9xt+1Z5fDduRdf0N9pL6EBuyHWl0a8UrrUcykwsgwiQFwS5t
	 AAuqJHxNAAyDvbFyRMlCrFaz+GG2aMROJPlEuyvifx2qEP10Dr0OoqOCJvh97U1tX2
	 TpSdtT1VqOzjWB/Jcm2ulQauJbrOnI5qGHNa4Yy8Y2bFdzpz8T/RVG1ZKDcRcfPmU8
	 Iktxp/Q/baV8M27z8cmsf63CO+bUCKu+ZV05287jliM4VT+L2rSP81/rB9KitwXtBh
	 f/tNzjD9AXRgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E16CF808C9;
	Sat, 26 Dec 2026 22:49:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0742643
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:49:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E1D2740087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:49:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehQon1Spygzg for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CE2F340068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE2F340068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:49:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 000AE1A1C3F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:49:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B2DC8608A6;
 Sat, 26 Dec 2026 22:49:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 86AC911550051; Sat, 26 Dec 2026 23:49:28 +0100 (CET)
Date: Sat, 26 Dec 2026 23:49:28 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azBD-mkdjke3Quvq@windsurf>
References: <20250818140518.964728-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250818140518.964728-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/mono: remove mono and related
 packages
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

Hello Angelo, Hello Giulio,

On Mon, Aug 18, 2025 at 04:05:18PM +0200, Angelo Compagnucci wrote:
> Microsoft maintains a modern fork of Mono runtime in the dotnet/runtime repo and
> has been progressively moving workloads to that fork. That work is now complete,
> and we recommend that active Mono users and maintainers of Mono-based app
> frameworks migrate to .NET which includes work from this fork.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

I'm a bit confused now with what to do with Mono.

- In August 2025, Angelo you proposed to remove mono:
  https://patchwork.buildroot.org/project/buildroot/patch/20250818140518.964728-1-angelo.compagnucci@gmail.com/

- In October 2026, you proposed to bump mono:
  https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-1-angelo.compagnucci@gmail.com/

- And even to add another Mono "library":
  https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-2-angelo.compagnucci@gmail.com/

- And then Giulio proposes a patch to be able to selectively decide
  what to install:
  https://patchwork.buildroot.org/project/buildroot/patch/20261216153235.3468475-1-giulio.benetti@benettiengineering.com/

And in parallel Giulio is working on the official .NET integration.

So, in the end, should we keep Mono or not?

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
