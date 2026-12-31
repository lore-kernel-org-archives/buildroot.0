Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEF0606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U+52WPDa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60C50605AD;
	Thu, 31 Dec 2026 12:22:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbnnlXoK8osO; Thu, 31 Dec 2026 12:22:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F313260707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798719768;
	b=f4gmE1b+tf8ZmRo6E/+F3Sek7rocigIl8yKRdZYH/r68QufzmOfsopNLQ2EUWedYFlxc
	 FNULwvropLQbtkGcUsY+pOZKT1wgmwjQl8uX56acN6dK6oGhxikqQ9pyhkfdqEovz2hvr
	 DhfiVavs7zbLctQdxrMt64w3Uhnyc+MJrti/b+bHyN05njEla/cVSfIpHonJNfY6gG/hY
	 9n5MsbpyMUe5zuzMhMudr0ql0SvrV4gdChGeMT6nQsgbhJpX/gfEJ0wNBYbdyo5+UPNp6
	 Db3VnKF4uWPSKPC5h+IA26KnB9/TxkYzWKVuWyObqWnv3n3uEZ2VlIZ1p2NpSW9wO+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798719768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vFLnmxnHmXj4/7FAbU9mApkMbI3F+q6qQZHKX/YsM1Q=;
	b=Qz6EEaFFv9Jxn5kJzk6Y//q+WljB2JjZobliVj4Zs6TWIql6wflLc5ONLLxSHQoHOcb2
	 S7RklNgTIq5P5+d8pz04ofp81Si2dAp4AxID9t7db5DBlPNeP1GRrua+9KX1Vjg2JnjgS
	 OT1Uvd4G1NI3DeZUsC0bFDwpvH1udC1wdY9Xsk3w1xmryzHvU/lCCvbK9xM/YwTtOXPSS
	 zH9weO0YG+UHRuxsQjTjl5BLWk54viNs0wYMemhFE2jizwjQm2rDis1Jt4KgHUuySkFdd
	 OA9cgq+3Qjhn7nyNc4+2lMnZCbyo+IIa1Wzry3vhSgR0g61pdtlfpdHSxxrJ7/zd2pQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798719768;
	bh=vFLnmxnHmXj4/7FAbU9mApkMbI3F+q6qQZHKX/YsM1Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U+52WPDaWFFQUADJBY1JHUA9x8dp8575q/K+kxF3U5+ekoA5+1o4wHJgOLkXTC4wX
	 ANzhK609Bd5TyxtakhlCzVqEcZJIE+e/19lH1Y0xe/hXEIgqrZA4q7q62HJuGe/zV3
	 M8ns9B65vRVtlrIa/Zm2XljP5UtAtDpqAZjhhLRqCpOwrXQeqTWEaN57sLssJCjeD0
	 lOfWspWcM2lBFLW94y8YtD7oa4P5LzqwwANp8oxKRhl9vIdFk7cVPw7qFny93XAA3C
	 Lz46GpGvoVAI2JEI/KJeTs34QiAN3Bgh7EhTZIokTWFz76zMgDv+If8MbqCKghuXEg
	 RdijV8UWDFChw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F313260707;
	Thu, 31 Dec 2026 12:22:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63A2C43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:22:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5FE1B605AD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WIxB-lOTrUTT for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:22:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CF09B60707
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF09B60707
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:22:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 66B0B1A01FD;
 Thu, 31 Dec 2026 12:22:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C28B5FB45;
 Thu, 31 Dec 2026 12:22:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8C9D311550051; Thu, 31 Dec 2026 13:22:39 +0100 (CET)
Date: Thu, 31 Dec 2026 13:22:38 +0100
To: Michael Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azZHYL8jFj170ueH@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230124832.885341-3-michael@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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

Hello,

On Wed, Dec 30, 2026 at 01:48:00PM +0100, Michael Trimarchi wrote:
> Add compute-hash.sh, which computes a canonical SHA256 signature for a
> package from its recipe, patches, extra referenced files, a targeted set
> of Buildroot configuration values, source tarball or override tree, and
> the exact signatures of all recursive dependencies.
> 
> The hash inputs use logical paths and content checksums only, so the same
> inputs produce the same signature across output directories and build
> machines. Dependency signatures are read from a per-build state directory
> and missing dependencies are treated as an error.
> 
> Assisted-By: LLM
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>

I've continued thinking about whether this hash calculation logic
properly captures the right changes.

When you have something like this (from python-pyside6):

ifeq ($(BR2_PACKAGE_QT6SVG),y)
PYTHON_PYSIDE6_DEPENDENCIES += qt6svg
PYTHON_PYSIDE6_MODULES += \
        Svg \
        $(if $(BR2_PACKAGE_QT6BASE_WIDGETS),SvgWidgets)
endif

If you change the value of BR2_PACKAGE_QT6SVG, the hash of
python-pyside6 will change because the value of
PYTHON_PYSIDE6_DEPENDENCIES will have changed, and you account for the
dependencies in your hash calculation.

However, if you take:

ifeq ($(BR2_PACKAGE_GHOSTSCRIPT),y)
CUPS_FILTERS_CONF_OPTS += --enable-ghostscript
else
CUPS_FILTERS_CONF_OPTS += --disable-ghostscript
endif

from cups-filter.mk (ghostscript is a runtime dependency, so it's not
added to CUPS_FILTERS_DEPENDENCIES), who will your hash calculation
notice that when you change the value of BR2_PACKAGE_GHOSTSCRIPT, you
need to rebuild cups-filters? Indeed, changing the value of
BR2_PACKAGE_GHOSTSCRIPT does NOT change CUPS_FILTERS_DEPENDENCIES.

The only way to figure this out (I believe) is to hash the sequence of
commands that take place at configure time, build time, install time.

Am I missing something?

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
