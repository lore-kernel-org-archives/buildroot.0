Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5185B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r8S+opft
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B8D540A38;
	Fri, 25 Dec 2026 14:49:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_p0I5maK_RD; Fri, 25 Dec 2026 14:49:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3EDF340961
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798210167;
	b=NoQLNYd0E79Pk2ndOmXCKZlmPBIl89pWpypl+VP8WIzCmh7GdAPeFXJa9GkIWZnChigV
	 6fW4ezHAITA8EZ2a+C8gD/YcVIVaJc93uis6Ku0mnBPQ7yFHSwWiT0drjtAwupwN66wuf
	 StBCwcUt87wJkOadqrJQuK+szAc2Wa3e+BYmDdHSW7aIi4HKm0ErcuwLntO8DOxyB6bf5
	 OZIj4VFT0uSzK+TzWC6IufYD5+xu1JHnXIOnYJXswPj/nb17z95B1gVJkCPguMctzXw0n
	 EqoiDCwZtgiwKBQZS0uMJ7y2QZsLHfWRZU6aaP7hNN6zYpSJl7fS44DmMfYKSq6KAoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798210167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XZlqqV8kwuT3oOA3La0mY8IlDfDSqCOSwqlOL9PNPO0=;
	b=Lu+AmxuYK12iZhiZEA75nHhAyppdz1kPygakpXceGQgW7yY516rHhlogHB8/QoXoMfMD
	 6yUCdbB6WhpXVVLRQQBQZl48ojpwFXnr/hc/UgqCFAYkyMXZgbOdcxAk/LkRq6bQo5Wem
	 5A7Kk9azJA6Re9xRbUgYsoH+2WimwUlh/coQdnGHZlj8nn4AIKRZWuYSvH+HQrDka3f64
	 MSXolu3EZty1AVZDcEris8WUB2nIFyZL54vrN7OZ8CQXpi7CKqz71pF2QEXf6xidSsCfa
	 Dmer9vxHo7/Eb6wWNmSzxLIvbkxd457CYX10oo18v5XX12fjpWNe9FQ7mTkPS3cA8Nw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798210167;
	bh=XZlqqV8kwuT3oOA3La0mY8IlDfDSqCOSwqlOL9PNPO0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=r8S+opftWIaVQ/FLDrW5wsf7JABZttkr/LJASDxwe2LTGeRxVaO4ZUdoLkpbJ3B2j
	 s/34hgMwhubrWZVI7tWKqiVcyfgfRZtPVXli+YXliqJoax0fNOtzRZISA/Xbh19sHF
	 eVYNaWwmo3uZXt/QJ3v2uKx3VOdGA1EHlv5BuP3mWRBP7TcQ0qTMOVlBJTA1un9uFf
	 p03pqCDhsjd8QEYMt6vIIdpOqc5GGHuTprdk9Pk2oG/Hh+i6PSi8/puNHvYOX0Mblr
	 rtNK2RAcXSujPvA4XuF3tocPaRnMN6EWWcpX1e/1tJywr9y36b/W+DZy8qnHU7OmKE
	 qKQKAKoNnwb8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EDF340961;
	Fri, 25 Dec 2026 14:49:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D91686C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:49:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BED7240961
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:49:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QLnf31-eUhCx for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:49:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CBFDF408A2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CBFDF408A2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:49:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4BDA81A1C0B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:49:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 19ACF602EC;
 Fri, 25 Dec 2026 14:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4233911550051; Fri, 25 Dec 2026 15:49:22 +0100 (CET)
Date: Fri, 25 Dec 2026 15:49:21 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6CTfMUnD1k531A@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <f26cd2a27fdd371adaccfa22add73a3b947ce510.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f26cd2a27fdd371adaccfa22add73a3b947ce510.1797161636.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 4/4] support/testing: add sunxi-tools
 runtime test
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

On Sun, Dec 13, 2026 at 03:10:47PM +0100, Giulio Benetti wrote:
> Most of the tools need an Allwinner SoC, so test the ones working on
> files: convert a .fex board definition to the binary format and back
> with fex2bin and bin2fex, convert it through stdin and stdout with
> sunxi-fexc, check that a syntax error is reported, and build a raw
> NAND image with sunxi-nand-image-builder, checking that an ECC
> strength not supported by the NAND controller is refused.

But then you're testing those tools on the target... while in fact all
of those tools used to manipulate images are much more likely to be
used on the host. So I find the test case to be a bit misguided here.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
