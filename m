Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628BE606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WwgNi7Ny
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33EC680D01;
	Fri, 25 Dec 2026 23:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A3TjG7PZpAAn; Fri, 25 Dec 2026 23:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 727CE80C88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240540;
	b=SMGXUqj0u+V+sSSYIlhtF/wYfBwV8lr4z5uo3DJhV64kM0pr0Z09i6MgyLBcHP580nh6
	 bygeOqa1g+HhIlQ1fkHxS3vbSZKKHZ1NEfRmaJm436VWboUsfeAESTYq2+P2RBQibaQ05
	 RUpTBrtd8vKISqoTNbjQMYaLvORd97bABgV484be176FoqHl58kzuQfh9nrQjmfd8Onr/
	 3d9vq5WXVb2RXn9gX5jpwq9loEjPnjgnJOJx91oHxtG1rTmOiItwjmbKnVptrN7/Q3DfY
	 K5EQ7LRa28N7FOeMEBx2PLpzo1yy5exerkLI/y9rxKpAfB4sEOtPVC4Mjv1C5QbQLkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=F20wimhxlShdrZZw9/OeoRvcOFQuvEl3xTM5CLenIhE=;
	b=Vsp8ExpPkO1bpWCuhxYWmMkPZsqouDpagUOplDOFUECZ7cv3sbyfDhD27yd+sfi3qquQ
	 GRHunGpX0oNS4d8/CGPpXMcbu2eA1w3LFRsOwoe7uqnJnNiD7j4uwbHE8o/ZoUJoaLKwb
	 HCbpAk1rheEGgKV+0y7wEdYHScNNjT3adZ3RNNvJvohLpR07sKEcU7atxJG91rMqu5JvL
	 pLtG3pNFV8IvNth2oDKJLd79do27aXSFqJpANqRfM5pVTDxzSBEIiRD0t8TUA460i/FLd
	 DYn06mUuWzj1PeCGHsmg950C3kguWLOa86jjdf45u6Mn3AYz5vdahCoA/+KBpaENZqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240540;
	bh=F20wimhxlShdrZZw9/OeoRvcOFQuvEl3xTM5CLenIhE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WwgNi7NyPh7mMPp/gfRrYpkMOlCAB3gReQKE3R7M+AXPyQwl8f45UYa8an+anYEul
	 DZT0Bt/Lgz3p3pEk4U06fgwNTgRuxeog+D5TpcuC0jUobSq45NfTI2Y8wak95QeHF3
	 KeALjJJRrzH8+zE2w8rIzRNJ+guIXZ8mjFm0vqBmFAS8kpa11cBPmTYx7H1EKSx3d3
	 uZE3NH3Sgv/d9/gN7Bx/50HIzHKK1qNdTJqtsorNKEoaRGNHKw/TwXFnPbrlgSMElT
	 /kUy2wxJUUgrHT9Mfi5hXT2TTmZn3lFy92kV38iN8PfSe1s+nLDovDzDs7f5jrb4NC
	 MqW5K9Rlb6nLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 727CE80C88;
	Fri, 25 Dec 2026 23:15:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BA09E6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9FE7D80C88
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lQxxdANq0hVx for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BDBA180C80
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BDBA180C80
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 04C364E41AC2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4A52C602EC;
 Fri, 25 Dec 2026 23:15:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 55C6F11550051; Sat, 26 Dec 2026 00:15:33 +0100 (CET)
Date: Sat, 26 Dec 2026 00:15:32 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay75ERV4iuGCDABT@windsurf>
References: <20250820163921.1968030-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-5-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030091538.1773417-5-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 4/5] package/cups-browsed: new package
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

On Fri, Oct 30, 2026 at 10:15:37AM +0100, Angelo Compagnucci wrote:
> Since version 2.0, cups-filters has been split into several projects.
> cups-browsed contains the daemon, formerly part of cups-filters, that
> browses the network for remote CUPS queues and IPP network printers and
> automatically creates local queues pointing to them.
> 
> The init script is copied from the cups-filters package, which will
> stop installing it when bumped to version 2.x.
> 
> The CPE vendor is openprinting, as shown by CVE-2024-47176.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
