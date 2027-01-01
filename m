Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE06606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ti3AyYmT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2038406C6;
	Fri,  1 Jan 2027 23:33:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WGNz2NUAuaQe; Fri,  1 Jan 2027 23:33:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E0F0D406CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798846420;
	b=GOziSeRc07FbyGGRujm5EvSToOhjXoeS3RufMR7dfiAHtwVa1K480vG/zVoQ+IePAhtf
	 pZ9gynrubxUD9LB9M08io3/1QRBLTTR8WGVw/NKbiZU0+AnzXqa3fMyK6zC5Acd+3qxPj
	 TU6nkJKNw5u7d//r0F4Iwl4k2r4NeunqQc3D4daGWVX/Hb4yXvKYLJaN67QGCTYHouQxH
	 bwC0upM3m59vIoLKs7TnunDLKJNINUM9QvKAkX/dTqoL6emcSB9ZgaSssWmVh0ViIBiHz
	 f1k/pwIuQMrulC0eA/kSEQlLPjZBp5fBl/YV7QXwGT3apSxspZQb2NZdWbujaYum2YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m4DpinzN53jybrnN616K7ZlA0DpAh9gMPj92EGUJ0YA=;
	b=AyrgZdv40ISXaSzfHLWB3QC02YBb6pEgQWyvUZ4OZgyMbSo5zlPbHWM0OCEmHbAZaoAJ
	 sIiFewnZltocGECQxVqBrP3BHSVq5o+1N/gbCsaL76Df+2wACXulkHRI9mrQgtaHfj1pR
	 Vul4U9DhaGRK8e+gL34XdxYLNNpoas4+ZmH0/iljfIlWYlPlFC5037ACVto+ORRt6o2WQ
	 G/p/vV1bdTDvv9nzH1aa0TFo28WT6zU9NO0jOHyQ84b7gUu4l+3eVbzkrMyBZgrzyQZGK
	 0MLppwjBK+XZPwQDahccXFDiqlwF5X6/HjIxiK5EnZZIRv6BC+IlYgOth7ATNOi5lEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798846420;
	bh=m4DpinzN53jybrnN616K7ZlA0DpAh9gMPj92EGUJ0YA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ti3AyYmTntB/7OFh4u4VtklEg2EGPjsj0faSPHLT6yIf834P7tl3nYpjFW2OIYfUo
	 w6PyMsMp2sDYPzSOSebMVEy7wL/VgNYDEBMZmEy2AUdLh8/oKnEoLkvsE207ClBESE
	 vq4xPGHE4SCdTLUVgwAQ3uc+3bdvTsyvIowLcR0fUf24qlVgKrFKVjvbWc7wATbgFF
	 sYQTL376qOP58d/0190hpMOgT5WDcpgQcjPlqZNMOsjnkduLhfcYsMjIACW05dVCrv
	 kc3577WO0KGkvfsxgaRUVWueItHwK+FjoJDsenNYJTrUCkoqaV41au8zEOYUEuB91K
	 dBT7yxLPcZlDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0F0D406CB;
	Fri,  1 Jan 2027 23:33:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 812A1D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:33:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66FB5400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:33:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YFMvJnvTCgUl for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:33:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9063540071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9063540071
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:33:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C89CF4E4059C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:33:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 973F6608D0;
 Fri,  1 Jan 2027 23:33:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C4DC511550051; Sat, 02 Jan 2027 00:33:34 +0100 (CET)
Date: Sat, 2 Jan 2027 00:33:34 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azg3yrXw_iV26ag5@windsurf>
References: <20261106134543.2997704-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106134543.2997704-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-iwlib: remove package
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

On Fri, Nov 06, 2026 at 02:45:43PM +0100, Yegor Yefremov via buildroot wrote:
> python-iwlib is unmaintained upstream: the last commit dates back to
> December 2019 [1] and the last release (1.7.0) has not been followed
> by any other.
> 
> It also fails to cross-compile: it uses the deprecated cffi verify()
> mode, which builds the C extension with the target compiler and then
> imports it into the host Python, which fails as soon as the target
> differs from the host:
> 
>   ImportError: .../build/python-iwlib-1.7.0/iwlib/__pycache__/_cffi__x89ce3654x8235dda6.cpython-314-x86_64-linux-gnu.so: wrong ELF class: ELFCLASS32
> 
> So drop the package and add a legacy entry.
> 
> [1] https://github.com/nhoad/python-iwlib/commits/master/
> 
> Fixes:
> https://autobuild.buildroot.org/results/c5553cd71935d29fd8ca52e1392b1ec9a540ed56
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
