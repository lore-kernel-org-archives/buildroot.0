Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D34606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p5emny3K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 503436079F;
	Thu, 31 Dec 2026 13:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fXr_5fZ5mJRw; Thu, 31 Dec 2026 13:51:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 030E460726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725072;
	b=bFPHpQ6cYXQxzakOaToY7I2UX0uGFXkyD7QMSUAdJi1UxnS7QKnUVHFkXzs2AXraqUWe
	 ObUQXY7eY2BhPGD5i3kBG7Amwj9rrPou1i1EIeQ+AKYiG28eJAG875a7fMMYXjIyR9w0Z
	 n0Ie7oNYo/Fhom7uQRmmWYjHU/cW+kwxg8+k2iDQJ/3I0QG6Vp25QRvpDgUJWYndpyARL
	 rRYvxAjKMtg9w16lg5xThBox4BjZdaFnvy4uM0cYMrXLwRN3UupvzfDwuQvcrs8L5o6dn
	 MFcMxHgSIZQ05/FsXW3kQb/GKdcqXU2fVWeUHLhr7AVtMt+a5Ge+KuE0/zeMPpzJZYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2sTsjoULHelfw3Xc4U+LYJ7PsQTTp+FqnmCmjcmCFoM=;
	b=ahu8kv5Qu22iQ1assw+8HxxwkSCR8TlLQLzFLg0/tjDEB1/taiEl8WJl0Zj5iaICC45c
	 RzMSHhB5MvG8qs12tlWeo8ATWo5taf3267tcO4cEd9fPsI3yxhIBMpFyosALSzE2k1Sgc
	 cVPhi9VC9VryYrz6xFTH/7W7HYRMCKrGiyQLcVS7W32dkNeaxrwUweenQmB4yMJn5XuNz
	 8DEMvzq+9Cku8lRccpcWfFK1c+AemBq1e6Ccg/+gwP+8NpOeN+SEZFojHAxH5xbsNfbSy
	 ql7ZO/xVan//ph0dKoywysCiUU/OQEw6/xB4BroSu5zH6BrkMeNYUrrXirHT8WaIHWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798725072;
	bh=2sTsjoULHelfw3Xc4U+LYJ7PsQTTp+FqnmCmjcmCFoM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=p5emny3KzAj0FkSJptV8ckfWujlFaXu5gbNzit3UUIeyrTOSftlQbyuwLOZSLBSRr
	 XVKf2GLaWaLTksMZLrX3mwpRzKpqwGzj9dxFFVVKqYD1E8moiDf5HCKnv2pF54V8wA
	 DZUJ8b6gusu4uBTcnFiRwXPkxtwW6POcrKndEOAjEkFpTJpkKml20c2t3u9BfHbJSh
	 J22xn1Z52lIvSn4Y6w/bz1HNJTrMQk0dbwnmjjtPNxcNcUNrwG9+frLDrPtHxdp2yH
	 iQZZpf7vBncz3WcQsd43IoUDjaH/kjHW/uuUvinsubOr4NnlJdu7qJtxGzsrs8RzTm
	 LdbYMv0Q9HKCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 030E460726;
	Thu, 31 Dec 2026 13:51:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 840183C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 69B9D4019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3C9JRNGXepzy for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 87FA8400C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 87FA8400C7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:51:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 73E2B1A01FD;
 Thu, 31 Dec 2026 13:51:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 44BBE60343;
 Thu, 31 Dec 2026 13:51:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6ACD611550051; Thu, 31 Dec 2026 14:51:06 +0100 (CET)
Date: Thu, 31 Dec 2026 14:51:05 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
Message-ID: <azZdgKcq5qnxpE6J@windsurf>
References: <20261231082316.1176978-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231082316.1176978-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/exim: security bump version to
 4.100.4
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

On Thu, Dec 31, 2026 at 09:23:16AM +0100, Bernd Kuhls wrote:
> https://lists.exim.org/lurker/message/20261228.122452.cf8d0ea5.en.html
> 
> Fixes GCVE-25-2026-12-93-1.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

We have a problem with exim: they move tarballs around. After they
released 4.100.4, they moved the 4.100.3 tarball to the old/
subfolder, causing breakage in our autobuilders.

Could someone contact exim and tell them to not move tarballs around?
The simplest is for them to populate old/ immediately with any new
release, so that we can always use a link in the old/ subdirectory.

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
