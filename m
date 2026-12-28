Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A293606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W2rhyqpb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E468880B79;
	Mon, 28 Dec 2026 09:47:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zv6AXc6R6QPs; Mon, 28 Dec 2026 09:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 32B9780B86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451228;
	b=lJ1J4/pBLvnH4zqliHPtpE5j/XckhL5EFSx3rAML5C0wrvMgMAcqeoIybRNwawSGMqEE
	 x8+1nzHL1eorlKChUlVE3qba46x0pavZjwb5APbujPNrqy1vIDF5kib7Zh+8ttI1pl0Ob
	 M7KkhRhnXSyK6ARahzrAMmFj2zgzditUkMOE9ofUl4sBNuuBscC+TfKaBFVUqNxoCpk9h
	 teR/a9Cw/y8uw/z6FbEEadMfuA5/FP3LMeFtGKVRadi8qs53C1cNfz5BLQ9a/GSEGxHyn
	 C8e4n74Bg2I51SCs+Cj9aA7hiG9tbqujk7IYYBaNdETVqNaDQ6miaI1fXhN8mVEe/Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SeSQ+HJNm5O4cHeCcr+p53ILz9uSlwpnOatj6KexrJg=;
	b=bmdGF9RVQZ3Atejd6DpmdlVpBlxWu81av2srgsk156Ktuc5dQiOn6vPdgv62XK3D+7f7
	 20sphlfxL5lhlKl4e9hqNUsLgRDPtOp9TujMGoQJf4yi++wMJUSsWV97pmH/qsb80P/7W
	 /TnB630oo00LkosYwx0keHT5a4zmZAZAZ9ehlwMaRvKtnMOboXACKkS4uzw+ex1H/4p4r
	 d5Y7xyAkAxMeKZx3NakEPQSLuRWpJ42TPQA/b0HsiD37+mwxH5c6YztoWidMc4xgS98ej
	 dpkazpg4L0BCQj4gYMoXUu2YOgcGncy/PM67fxx2/ig6/ZB6uNlhvV6bx2/8WbWe1KQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798451228;
	bh=SeSQ+HJNm5O4cHeCcr+p53ILz9uSlwpnOatj6KexrJg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=W2rhyqpbQwt/AkQHo8tMP+pYPe9CA4PbmujsImCXgTm4ByxPPm0fXBBQ0JRJXoVPz
	 Y3ghjhaClNAuR19g/S1Mvi1X8CMTL6MBY97Clv+fmhKSR4DYUjBp4jSplJVRHIL23U
	 QvmbpvF0xfsKbbvO5gm9vIcfCk6NKpniqCJnwh+EJOLQWz6WwWFfq+tbggwqJNB21n
	 4NCkM8SO63nl5rJCtYpANSqVyXD4pIl43CYftu0hcRqQYEufyEPtR8RkK0X/x/xahP
	 yCT10Eecg7GHMhZ4BCZ4g7rccItNbpRcp9xp3Dj+8p+Az7fIYT1lSvu7TivvinbZ21
	 bj1En81JMT2Ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32B9780B86;
	Mon, 28 Dec 2026 09:47:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 66C8749E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4CDC140093
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9STV71Q4eVH for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:47:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6E39B4008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E39B4008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:47:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id DF876C12D59
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:47:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C0A560776;
 Mon, 28 Dec 2026 09:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4ADFF11550051; Mon, 28 Dec 2026 10:47:01 +0100 (CET)
Date: Mon, 28 Dec 2026 10:46:57 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, Chris Packham <judge.packham@gmail.com>, 
 Eric Le Bihan <eric.le.bihan.dev@free.fr>
Message-ID: <azIv0C0VfGgFf3pm@windsurf>
References: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-shark: switch
 to meson-package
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

Hello,

On Mon, Dec 28, 2026 at 05:34:31PM +0800, Fengwei Tan wrote:
> Switch to meson-package to match the other gstreamer1 packages.
> 
> Switch download method to wget and use the github() helper to download
> source from GitHub, rather than using git. Since the common/ submodule
> is only used by autotools, it is no longer needed after switching to
> Meson.
> 
> Add a patch to drop unnecessary dependency on libxml2 in Meson build.
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

I know I'm going to be a bit pedantic, but could this be split into 3
patches?

1. Switch to meson
2. Thanks to the switch to meson, submodules no longer needed -> switch to Github download
3. Drop libxml2 dependency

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
