Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3839B606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iAAWJPnB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 111B180C3F;
	Tue, 29 Dec 2026 10:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QowqaEE0WJ3C; Tue, 29 Dec 2026 10:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D35A80C46
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540795;
	b=VYLswKp1uvgQhwDF5NOkuj0dosBQMStTbgURwA9nu65+ZtfBpuhIx5dtIDjgtFFq0BvU
	 vjxsXyt++Qpd3xNeG+iKohFMI244prpPWf+XsjKbiXH9Xl5RC3BjactM/evsL0HgY6vy8
	 Ccr1uIfs+s6QNSUDyNJPCt/dBhIzorNg1aHUemij7J0CHiDBGupFJxdDypn3dmHKm/s9g
	 W2c1pc1o0WWnDaH0nUWxQ15iWKyVJcdwj0aT+6nVRGWafkVOLJDOmaJPCtnH1WW+UV6aS
	 imvv7iF4sp+iiTpCTVjFx15k5wD/ZLxW1M6W/kM+k93MpdmLY3zVvnUDBj0tEsa00Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=J45BSsQnu8kuXQTM2sIBY5F4MXDx1nyR2ivDh8lK2jU=;
	b=sWki3BpUgP+KsYKM6vSk3C0F1eBry6pfdUYVV2s1qGAw/r4xyweoMPExvzHyAClFfcfM
	 KFBe1VLf3Bsjr7ezWQlYwrspmfax2uztNgMzF3npylcu44E2Bk24Uohpb4ySjNA9Hq96G
	 HJYdVkQAY9EbYWFiIOvxXtSopzVPonHnP0Oy4jWpQgelA6tgvQsFQBJemSjqM76sUZm5l
	 8Qv5TZxqP28i4NpHl2xkjjCdWRHVlnNhj20lTm+3v4Umjzej6r10zO60B7mftGw3NOfn3
	 iG7NWRejKzg6yF6omWhnJCyfaJC3npRWf/9zIyaQcv/KgtrNHSR0wMKhVk/vQIrfx4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540795;
	bh=J45BSsQnu8kuXQTM2sIBY5F4MXDx1nyR2ivDh8lK2jU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iAAWJPnBoX0HbwKRmJ1BZ+8A6U9PGN0esmNTMdHGXXDmxsk93xc+3T5US9ColPzS/
	 I3mcad8xMdUbvLrkHFr08DRiBwgcUSbAoh9ipzmDRrO9EGA3I0rDtjGhVFDdzela+K
	 UDBh70a00/7nwLiA0/OpLfKPoKpkefSZSsZwMW9Bi4D7pBf+O9jaVgfczYuf3AwJdE
	 Moniec2tixI/hs/4qYYeAolB2S8k6OpUljg76a9noH4iS5ZI7K5RfYZ2uNIuvtCV+k
	 XX3oJwpaQ77Hmd1+05O29fwBwU3mixqboX7SquGl6i6N+m0tkPiiBOarHuqVNuSi6P
	 NYinM2o1/naFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D35A80C46;
	Tue, 29 Dec 2026 10:39:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BFFB1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:39:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79C59402F8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vzeCx5FUKeXf for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 791ED402D4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 791ED402D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:39:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3F9A34E41B25
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:39:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 044D960772;
 Tue, 29 Dec 2026 10:39:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0466611550051; Tue, 29 Dec 2026 11:39:49 +0100 (CET)
Date: Tue, 29 Dec 2026 11:39:49 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azONo9C5z9FSOFMx@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/16] package/python-tinyrpc: do not
 install the tests package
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:39:33AM +0100, Giulio Benetti wrote:
> tinyrpc installs its tests as a top-level "tests" package in
> site-packages, so the installation fails when another package has
> already done the same:
> 
>   FileExistsError: File already exists: .../target/usr/lib/python3.15/site-packages/tests/__init__.py
> 
> Add a patch, submitted upstream, that excludes the tests from the
> installed packages.
> 
> Fixes:
> https://autobuild.buildroot.org/results/eff158b820ca588bb9312f1068102d550ece9634
> 
> Assisted-by: Claude Code

Which commit is this fixing?

> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
>  ....py-do-not-install-the-tests-package.patch | 34 +++++++++++++++++++
>  1 file changed, 34 insertions(+)
>  create mode 100644 package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
> 
> diff --git a/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
> new file mode 100644
> index 0000000000..cf5d78be7f
> --- /dev/null
> +++ b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
> @@ -0,0 +1,34 @@
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Tue, 22 Dec 2026 09:33:32 +0100
> +Subject: [PATCH] setup.py: do not install the tests package
> +
> +find_packages() also finds the tests directory, so the wheel installs a
> +top-level "tests" package in site-packages. Besides polluting the global
> +namespace, this conflicts with any other package doing the same, e.g.
> +in Buildroot:

When submitting patches upstream, I would generally recommend to not
mention Buildroot. Not because Buildroot is bad, but because often the
feedback from upstream becomes "Buildroot is a narrow use-case, I
don't care". So I would suggest to explain the broader issue,
independently from Buildroot.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
