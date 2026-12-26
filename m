Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C794606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BQxyWMfY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F03080CEE;
	Sat, 26 Dec 2026 11:35:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aEOiT6QJns3M; Sat, 26 Dec 2026 11:35:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 69E3380CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798284957;
	b=RtpwpAsughmkJ7vIaMp4wBEXrzn8dGbrGcAF5eq+mCcGZ8MIsSKKoFS0jPjhXmQnXMve
	 XTDR4NkffZxQtNarBvbm/YmYjqKJuym0ZRvu7JAy1fKxjIoc3hguVLgtrp8syU3x9MyVp
	 T8Jnzeu8V/jmrAUUKnLNFWch3OGtoF1epD8nA3/bK/iG60caEylyTXhwQQXKJ/Y6lTNDb
	 sgDpHo5wvx3c32f3qauwrbJslrBbQnFduhXjegxbkou2NUNNnVq0GvZocIqXGaqT30yLq
	 UZlkf/oNKuNDdruRwHNV7gVgg8RfVEK2t0m1IJu1WMUpcbqqqgz3bKI1TfbsB0PWXdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798284957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ft32K9OgRGa4cgLuRqSTwiaeSfNec4iXcJlyBcDVCWQ=;
	b=Og84vppqp/MLghiR0xJvSTrN53KX7UmEezIhfCAQWXyymGf0gmrxYYnW358oFtMXelSR
	 JtQYwi5ynMxa+pttZc1S+lbXPC8BMCyNzKN+FcaAwQyPGa28CS5IZgwUSaiWVrq5vPX3L
	 sk5uR0X0P3jS0lMhTe53vU1fu4im24cDBdQyhVINKNDwhrbtAceiAhVvq3e6xpVEdL8YO
	 cs12KJMJVnVFY41O50gyafjl9bpaCIaMoPn0WbkiL9T1p1qpYOttB/Rw+b3rKB6Dj4fiE
	 Ly0plO/d3UO4k6LfSgdCLuHnD5z2DADL+OLMx8I20UzQle+GTyAJ0kMsWD2x/1fkA4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798284957;
	bh=ft32K9OgRGa4cgLuRqSTwiaeSfNec4iXcJlyBcDVCWQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BQxyWMfYWX20kogsntJZ7GFwIgEv6I4nHIFYLJtmEkUR0s0Z5VCvYLvY1BJHAfT9X
	 lEzEqf5SmG4vxbmmx0brIROM28xVqv7qnOqKksGCxRi5L3c1FfjWQ+RvG5dJc5VmGk
	 NHyo1Cf0TgaBth/zmIKyxVuvIEJEIcGTV1sUjT3ZuxxFeOnCpQVb+2rJc0sjFGENyY
	 DH/TDG3IoACNK63bDxgMGZDeQRPQKs4IPup21lLf/QHKGRCeilrRlCUj/3DP58Tc/B
	 xqxXFZpbXYZPGAVGKs8HsO2rFahMz0kGxrWSxzeGCU1KKsSC/7j4paVAHdX1fZYR7P
	 4pRVWpH18KQ7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69E3380CB1;
	Sat, 26 Dec 2026 11:35:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C82722B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E64240631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOwqxDKcfnt6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:35:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 63E344052E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 63E344052E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D49A5C0D63C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D72DC608A6;
 Sat, 26 Dec 2026 11:35:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1DBFC11550051; Sat, 26 Dec 2026 12:35:51 +0100 (CET)
Date: Sat, 26 Dec 2026 12:35:51 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Message-ID: <ay-mgyDL-HWZvLOh@windsurf>
References: <20261209132954.1096396-1-buildroot@bubu1.eu>
 <MEUP300MB00459C962FEF6C7AB2295BB1B5552@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <MEUP300MB00459C962FEF6C7AB2295BB1B5552@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/gst1-rtsp-server: drop libcgroup
 dependency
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

On Wed, Dec 09, 2026 at 10:03:14PM +0800, Fengwei Tan wrote:
> Hi Marcus,
> 
> On 2026-12-09 14:29 +0100, Marcus Hoffmann via buildroot wrote:
> > libcgroup is only used in example code which we don't build.
> 
> It would be nice to reference the related code in the commit message:
> https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.28.9/subprojects/gst-rtsp-server/examples/meson.build?ref_type=tags#L38

Thanks for the review, I did update the commit message with your
suggestion when applying.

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
