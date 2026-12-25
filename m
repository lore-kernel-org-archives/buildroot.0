Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C97606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j9aQPn5W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 685DB605F3;
	Fri, 25 Dec 2026 15:47:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Ip_lZjSSiVp; Fri, 25 Dec 2026 15:47:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E8A460632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213646;
	b=s55Ca5ceEZCmAwcbTWJumZkvsq5WizFjYq2vD3lE2UuwG6I4jc7wIQjj+RHo00Mbjgqt
	 jGL2lzC5osFhvWXtMbsIxsq4rORUmex0FqmNbrOdQRjSivbNcvUVY7nKGpLRg8lRbY6eS
	 E1S6m34fBJJlFvwL2CbxHZFaKCTgdAnygC06f1wov7B+62WbGQQIDuEQs68s4XpUzfzt2
	 ZNPyszA9ot2jfBt+ss597jjkIMgxLr/45uDjw480r4rXflAOye7ooUoFO2ZyC7AOA+4WM
	 9ttjkJpkxZ0+WeXrnwy3w6PtxBCfK9KUiNRATRrrYCj8hxyvJ+s2LSkVzxT2yEM0m6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HgwUCzhi33vsjB9b3Mk9v0mWMJM0eyigdfyBmEn2uug=;
	b=aPTsjNxcSIbAoM0o7xYsL29uxf5BA1GRbVodb8/8LiEoRC9/pfC+ql25jqH7netcIIwN
	 Zm+dyecwS8IZAzMiD9hJhJXo18yPLzD+xG9BLNkYy0+e7Wyp6G5+ZgR2pjuULQE3fJebH
	 JKdjcW1Q+R3Msly6+uT0dlvpjZDyvCUiXeCOwe2Gztn4lWJxVtE37F/hKAQf19aok832u
	 P5V2RG7v5sgLKEfmgzPw2wRbpYXwQ9TElHewHCpbqXhe4/WAQgYUwiHCqX3hBG0MdAxQZ
	 5potKGwVUJsD4SodjTdlwrJAyvXzHH26s4BE1K3eddtcK5eAf/sR9SabCUHCt37aa9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213646;
	bh=HgwUCzhi33vsjB9b3Mk9v0mWMJM0eyigdfyBmEn2uug=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=j9aQPn5W+1wP6iv2NO4p+BnHq5C1VkRMX+P1YX0erii6Fmyx4ZjcgoYvivS3QShQ0
	 IRDkgmNXb4G72dEecHXHTNYOaQf9zy/vq5NrfTuPdwWfTDqFZPYvUDUEoZsvIfkYjJ
	 4AGI/DVYDImlBeja7qNxq8MIwSGRtVPG73NhqKMQzo5iio+T+YO5VvUx7PPop/deA4
	 43QdsQE5CXZ3VxC9E16QF2HaGu9mQwNGDV7Ar3HhyjshYrExSrH2mAcQa+42mwXmV6
	 GEmgBU/psK2XVCGqiWvIYmS32zgtagnu3izs6sUnsraagn32dCiVgzAz5VB9by8Bu1
	 3u0pZRUy2Lo5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E8A460632;
	Fri, 25 Dec 2026 15:47:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B1133A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:47:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 70BF8809EC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:47:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBWFZIKgCH2j for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:47:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 87BD6809BF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 87BD6809BF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:47:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 37891C0D635;
 Fri, 25 Dec 2026 15:47:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 012AF602EC;
 Fri, 25 Dec 2026 15:47:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 302B911550051; Fri, 25 Dec 2026 16:47:17 +0100 (CET)
Date: Fri, 25 Dec 2026 16:47:17 +0100
To: Bartosz Bilas <bartosz.bilas@grinn-global.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>, 
 Bartosz Bilas <b.bilas@grinn-global.com>
Message-ID: <ay6QAFtumQkENOa_@windsurf>
References: <20261218075039.41200-1-bartosz.bilas@grinn-global.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218075039.41200-1-bartosz.bilas@grinn-global.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/pppd: install pon,
 poff and plog scripts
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

On Fri, Dec 18, 2026 at 08:50:39AM +0100, Bartosz Bilas via buildroot wrote:
> From: Bartosz Bilas <b.bilas@grinn-global.com>
> 
> The ppp sources ship the pon, poff and plog helper scripts, used to
> start and stop a connection defined in /etc/ppp/peers/ and to show its
> logs, but the ppp build system does not install them.
> 
> Signed-off-by: Bartosz Bilas <b.bilas@grinn-global.com>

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
