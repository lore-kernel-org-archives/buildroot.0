Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A788F606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TQTi0z8h
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86E33408E3;
	Fri, 25 Dec 2026 16:25:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNGyfS7DHbtw; Fri, 25 Dec 2026 16:25:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA4D840A40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215933;
	b=QIj0Mh75RoccTAlkXo0riEmCUwEHC2mg3FpJV/hC7a1ZWuoRHLWtFJjlu11BPp0uKmwl
	 IWDC7RTIXnfI0kCqv4lcHW3E/bXVxB+jZwVQWM6Dt47WG6g4fP009Z/QYParGIAUAdFW4
	 PfjDdZ1KoS1pNn6IJk0fUYkB2mKlPAIqCFaonMELeREpJ1v48IK1qvnyZ0bhlD73Jtx0B
	 tBMAKEzbTCmj180UvRJrLccR1h2v7ydUWGZ2PxAp4++ZuC8GrB2ui4E7iRSew4XpE3P69
	 j8OqrzOurkmERIWi/PxD8GiPTXYn4LVEYG2iu0+IlRTDkED/apprFGujz/7rZg0xeRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fXFdYX7FXBXJWq40GCsvlHtnqOQIMrosg7JiWMQlSMo=;
	b=VOM5+KbqFeg9FNCxa3/ay+CVkoAssR22OzS6fAMsJpbp3TfrfUVeUqXtkn2CmqmTZ6gX
	 OT2owNQYg08nl5TFcBvNqfl7KSeBYX0U0GPzMU40T/RnHtwoPOiBfhGXaTTK4TtoeXUms
	 oiwDnFXI2t6S4Z/1aFwBFU3HeQtePPTXzC6LQS8DZMmSNdgq9LtoBi70i6TAGgNksT2gB
	 xu/mP8tgLNtR6sFMOn7696D3fFNFfR5L359jT09/MPHXC/UW1FTvBzzBIb8pEg5QIma7D
	 Tj9FtEcSRX9PtNfMzA1D3u2dJlWkJzVj1/G0Jo7m5fAhmI7ELklxH2PJirdZ3T2SvIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215933;
	bh=fXFdYX7FXBXJWq40GCsvlHtnqOQIMrosg7JiWMQlSMo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TQTi0z8h0vN0C5iPhhDAxpND6M+Xbnj2q5QlKoYtNDev4i5OG8QDx4womH3jd6PSz
	 bpFOBkwfJHBHGyNzt2qq+lSdjaOVLyQctEa6SDsLmdHrwXAONjGcS0R4Qlf2b7oZjM
	 wfNVm/fzjL5zjlqu63Xonk+5VN0Mskux6GV9Atw7C28VVHTpjrowwelphG/TaBAOPQ
	 FiP1gjMH5HSeEBFH874sNh0bFbEHMOmYLpsHcsrLxVQ6Fk/zhiHDzclOUUl4pEoum3
	 OLPNGPXlo1qrUk2xqVQpOZ+rxWnWMu9ynYQjzpRa7ShDnEAHCmwsmRjva0LHsj7We0
	 P6iANeJQqv7zQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA4D840A40;
	Fri, 25 Dec 2026 16:25:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 06AEE389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ECC2A400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3vsTpqyv63Xi for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:25:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 07213400E0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 07213400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:25:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A68FDC0D635;
 Fri, 25 Dec 2026 16:25:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 71774602EC;
 Fri, 25 Dec 2026 16:25:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CF67F1155006C; Fri, 25 Dec 2026 17:25:24 +0100 (CET)
Date: Fri, 25 Dec 2026 17:25:23 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>
Message-ID: <ay6YY6_TAmeKgyBH@windsurf>
References: <179821459233.2182616.16766016591659592536.br-v2-3@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821459233.2182616.16766016591659592536.br-v2-3@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/asterisk: copy the host
 menuselect tree after configure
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

On Fri, Dec 25, 2026 at 05:03:12PM +0100, Giulio Benetti wrote:
> On a fresh build, Asterisk's configure runs menuselect/configure
> with the target compiler. This overwrites the host compiler setting
> in menuselect/makeopts. If autoconfig.h changes too, make rebuilds
> menuselect with the target compiler.
> 
> The first use of the tool is in the rule for menuselect.makeopts,
> which runs menuselect --check-deps. Copy the host build tree after
> configure so make gets the host binary and its matching build files.

Sorry, but this is still AI slop :/

> On a fresh build, Asterisk's configure runs menuselect/configure
> with the target compiler

Is this before or after the change? Buildroot already does something
to copy menuselect from the host build into the target build to avoid
this.

> The first use of the tool is in the rule for menuselect.makeopts,
> which runs menuselect --check-deps. Copy the host build tree after
> configure so make gets the host binary and its matching build files.

Still doesn't explain why pre-configure hook didn't work and why
post-configure works and is correct.

> The same hook ordering is used on 2025.02.x and 2026.02.x.

This sentence makes absolutely no sense.

I have nothing against using AI. But please read yourself the text of
the commit messages before sending patches, and do NOT send a commit
message if the commit message doesn't make sense to you (and I'm sure
this commit message doesn't make sense to you as it doesn't explain
clearly the problem nor the solution).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
