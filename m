Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69426606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c8zzt+SZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C2C640514;
	Wed, 30 Dec 2026 10:22:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11LCxh4Tu_3r; Wed, 30 Dec 2026 10:22:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 58EA4404F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626158;
	b=R8S6RAFRNpylzCU3j6SoRE8EVazsIuV2j7n4sHHjZJ9t1omXUl7jwQdHElliQW2O8YGu
	 ej+in/3yW5kmpQo3TJy8DCrf5R1Umws1DOO/lV5mmv+ZYsh+QIGxJZCHnoMq9IrZUHRbu
	 CO54heBz2wYIHEyHZveTh4635uY7zV1SidLy9lsJ3xNvoJCtT122G4uT0K2RTC3Bx9U3r
	 ehQOMGdhf30oRGfBlPSd+gojxG86A2CEjeyMOsHoypG1PdTFYhbPjBiziFTI5vbYdtI++
	 EYy5UXfU8fOuU5T6cNLSpFOi/o2JA2AmPBGBJXwm4XO68JPx3x4hc1XRQWt++fy+dOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=krETWFP2/CvDn6LLB3L60F9c5LaOT+TgaQrhcy16U7o=;
	b=aVkeBkkj5HA2NoB/FkaAbKch75Njoeiwjp9Kyb3lMATHrcbf/t9vqPN66aDj2MqEd4jp
	 9iiWeRjWJZR39lcnCPXW67fgkR8Vo4rHTBtHW3HHa/yB1DF0+U/TFdTa46nFsKV0FEBf4
	 RH4XnI++rkbtXFkoMWnmWtLV0mW88K/fvlYXQF1xKORc86Glqslpd2r3zFaD2zG92JTuR
	 rV8OXG5kcdhTqNXSGriGMa9/HbdlXl0DjsvC2u/4S1PfPIwP0ddNbih7TxdOoRY1TloP8
	 5F5QnY3MMrz45xu/gfom4M03MAY5VxJITnak5ZigOL99172WP2TsRCX5sizcF1KCFiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626158;
	bh=krETWFP2/CvDn6LLB3L60F9c5LaOT+TgaQrhcy16U7o=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=c8zzt+SZCS/QElvN9s60pxvriJ6QS++UPX8qGoDVGZXsREJCM+rGl/OVyPSV9uwtk
	 dQDQw5638s70sci/EC9hAlL9I2cbPZSW5OQpNTCl4UplIj+ugdsb9mjrNV9FKdoc0z
	 kbfkMY+O6enJSEbEZvPoKJ5OS9PTbgk5l1pQb75aKKJtLRWbaullLAGMXk9MoHq75W
	 1MOzn7wpydcyFCUqvGr2ae26seY3hUbJlyhSG1FDkhwM+tPBI7+n4LrlUMs3A/lzBy
	 W6RmQgvSFDHHukcpSPY/R7ygaH8SAgH4cc2+3/QToWSY+Qh6G6eNp/9ZJ8Q+Jc9MY9
	 5SNFpRdEkgQNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58EA4404F5;
	Wed, 30 Dec 2026 10:22:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AF543F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60F8D404F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tRzfrylbEZ_U for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:22:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5D73E404C8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5D73E404C8
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 60B041A1CB4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:22:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2D487604C9;
 Wed, 30 Dec 2026 10:22:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BA2B211550051; Wed, 30 Dec 2026 11:22:26 +0100 (CET)
Date: Wed, 30 Dec 2026 11:22:25 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azTbSdZE5lK0g1YF@windsurf>
References: <20261230093108.2377945-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230093108.2377945-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-dialog3: fix SyntaxWarning
 for invalid escape sequence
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

On Wed, Dec 30, 2026 at 10:31:08AM +0100, Yegor Yefremov via buildroot wrote:
> Backport the upstream fix for the invalid "\s" escape sequence in a
> docstring, which Python >= 3.12 reports when byte-compiling dialog.py.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Do you have any Fixes: tag pointing to the commit introducing the
issue?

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
