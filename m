Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96EC606A685
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DeRKguZp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7186D80815;
	Mon, 28 Dec 2026 09:00:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RZmQ3wln-j0k; Mon, 28 Dec 2026 09:00:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B75EC8081C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448423;
	b=J3PBIGfT/kSJTcberyQD7aUmhHBeigTOp5vxysECgdCKSsQihkQEgIvOqOS3lYpsZYrI
	 UD4F0gyucj0IIaywFxqMhIZI/SBNMyWTf49kaiU2kS5FQBnJQssXCrtKhlm/b5FTyV4bw
	 ce+lvp7+I3edY27KC+e46MQGm8TxVWE1mY3GwV0yHp72zvfTS22NsaKKZdoHH/hbOlKIe
	 P7wGQvExXOBFRBR4Okp53TLIa/ElxPtqQ9GYQTAEy7VLwnL+NaVZOBVJAT2syzDIdsQSM
	 WbBzilI/ZZx9sZKFA+wpdFQJZvkxulRqAdspyF/3xmJgtPNwm8GsJNCsIl+yxHYphzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ogx2vuS0ssJJuwEmQZRRjdzk8h43mnwRzMbsrgE5VVo=;
	b=c54dDDrntf1gYI3Mzx/lbd3pmkAIRdSepxTmEkQj/0/7wldiDyDJRsrlVZhAfRma4EGU
	 aSwsq2MhuahaWtmrHagD9s3l3InQGnn8rtnm13PFNOQZZVyIAFyNLxGr/uaBrGOW3IwvM
	 YaKI2l7BNYC+QOCpeZZTtTwIO/A8V2ZWRTdNULeI44lA9/vvPXF2ZYRMLDh7ly/VaRy8M
	 SuzDaOp3OIA9JcabFfPASQedtT9vkeL+S/PH/L5Y5LT62Gs+NIG55s4oyV0dHTeRSbNzK
	 pW5ndr9C4HNeqyeRJh22NqUZF/+INkupyYzPnaHP+kDwX9iWutlt+OKvhucphQvSc0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798448423;
	bh=Ogx2vuS0ssJJuwEmQZRRjdzk8h43mnwRzMbsrgE5VVo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DeRKguZpNviL6cXayc9E1TjXi245DHn+qKHUyqWkvDKsPr5REdtTxcDGsZS8mrwrx
	 IfTXNkbxyPUbc7havsaxFILkJlqqYoid1YHRNgI1uzuzLtJMhH0Yx8UCWC18oIejFU
	 wKw3TsmX/0eP4FMIJ7EqExGfMBCEeHm6L5SJpjYca8I0oG9sSW1YsSj8MbAwem5GTU
	 JpRBeyRH8oYbqpbFpw2MrQ5pNACikYAZoqxR9IQG85eBrolwVoX+aFh5hhRzM0Z7B1
	 YZrV32woBSYe62MvsfvBuOf51qAMqzStRmWATG57+Wi7QjDIYRNFiClKZPmSXR40Aw
	 H7vVz0nwKBdKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B75EC8081C;
	Mon, 28 Dec 2026 09:00:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 65C792A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4B7948081C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DHTRPc8q3rYD for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6F29180815
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F29180815
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:00:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8D9564E41AFF;
 Mon, 28 Dec 2026 09:00:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 50B3A60776;
 Mon, 28 Dec 2026 09:00:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9022811550070; Mon, 28 Dec 2026 10:00:18 +0100 (CET)
Date: Mon, 28 Dec 2026 10:00:17 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azIk6keXZdzzmYHx@windsurf>
References: <20261228031244.1325583-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228031244.1325583-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/alsa-ucm-conf: new package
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

On Mon, Dec 28, 2026 at 11:12:40AM +0800, Jun Yan wrote:
> Add the ALSA Use Case Manager configuration files for alsa-lib. The
> upstream ucm and ucm2 trees are installed to /usr/share/alsa.
> 
> These configuration files are parsed by alsa-lib's UCM implementation
> and provide the use-case descriptions used by alsaucm (from
> alsa-utils), PulseAudio, PipeWire and WirePlumber to configure mixer
> controls, audio routing and PCM devices.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

Applied to master, thanks!

One thing I noticed is that this package installs quite a lot of
platform-specific files, which means that on a given platform, only a
very small subset of those files are needed. Should we plan a
mechanism to tell the package to only install some of its files? Or do
we assume that if someone wants to cleanup unused files, they will do
so in a post-build script?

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
