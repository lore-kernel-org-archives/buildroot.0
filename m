Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAE2606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 17:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nOR5Kzvm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9957640AA6;
	Wed, 23 Dec 2026 17:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dv-hPEP5Kj57; Wed, 23 Dec 2026 17:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4C9B40448
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048691;
	b=YeYCQ4BNVjvWrUbHqxaEDkpwm305dEhKgPoKb5SeeN8MBnOkl/dwElo+TBUZCLMxf4DU
	 gRx2byf3m4tsQMx1o0bv8VW8pi4TkVQy4eU6DNkJqJREcdJFYTDfaIhbH08r5DR95fq/o
	 SCpInMCxZMug3fkXmtsbzQi8bkwGWrIwXEWGfVAqRS+W7vaIUNbqO19Otoyica0KHNKpH
	 qG4UkMFUKf7Yyfph4SNpCiPaVxjJwTgRLWttWzCnuUJX5C4a+LFwC+rBnaduYvbg3U3cI
	 6+1bOJjab4mzQFRDsKfD4C2ZE2kQQCTAlfxt8L7FOYoESOvz4p668smMoIB5yh0GjzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DQf9OxZvzf7lQE4aKL8V8EQePxACFotjtmuLUgWJfzw=;
	b=syhsSSRJA9wLoqN51oDwz4qRH9HpL0v3XPAuIS3z+vVh6eOpPK/X+mZdW/2Dmdy9jb/9
	 JYe3Tm+2619aP4dLYL54HrhTbYL4KrqzKiQ/ovliLC1e/cOc8a9Jq3apSBrR7NeaM8gIO
	 ZnHfKih+U9GuCjlztTBtMylceq1sC088AVEBn8mjUcbXR8RdOZqxvNHyfL9dTJA57QXYc
	 sCH9TI+N3MMuyzdWEKuFoTK2Hp4U0rY9CNmRLG0vA7/PF+vfE17/nSaXYm4sDEK2QejU6
	 fu1IgYI+YkO3cp//pKK0+aJxw6AN1kFzqvsSO3wxEaybID03WoxLWGCkweLS6gCBgqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798048691;
	bh=DQf9OxZvzf7lQE4aKL8V8EQePxACFotjtmuLUgWJfzw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nOR5KzvmEMMUsgw+eY5oEJA5v9WXoH1E/jNYODDz9VnJBFrxhMD926bDtXFEVJlge
	 iYct3dMxSq0gtMqNPxpMxlaH7nmEXlhSD4TDrZ7AfeDMtbLTaGosG0a9I+qk6Y1tQ1
	 OdoIxKgQdkmnujh7F4kpjgEC4SkSlkNlIaxlxhjRWed9HKDRNdWDXY4MMh+QAVjwJD
	 duYjt3PGzjayDHhedrMt5B1XAbz1nLRHNR8WGcVldD4F6SlhdcjOnxKdWaendk5D6Q
	 k//PIWeHWv7HGn1WkAWpSsFO4XvAoFiy1w3KqLCaKAP39A5A8Ie2hzlqpQu/TcfpWo
	 oRgUP+y7OTqZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4C9B40448;
	Wed, 23 Dec 2026 17:58:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30C0D1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:58:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 163AD80E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z12LSBYIhg0p for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 17:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D91080C77
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D91080C77
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 17:58:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A01224E41A4A;
 Wed, 23 Dec 2026 17:58:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 587856088F;
 Wed, 23 Dec 2026 17:58:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C29B3103C104B; Wed, 23 Dec 2026 18:57:59 +0100 (CET)
Date: Wed, 23 Dec 2026 18:57:58 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <aywLfYdpEyEuiyIw@windsurf>
References: <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
 <20261223162135.3257026-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223162135.3257026-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/inotify-tools: bump to version
 4.25.9.0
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:51:35PM +0530, Shubham Chakraborty wrote:
> For release notes, see:
> https://github.com/inotify-tools/inotify-tools/releases/tag/4.25.9.0
> 
> Switched INOTIFY_TOOLS_SITE to the github helper because upstream did
> not upload a release asset tarball for 4.25.9.0, and enabled
> INOTIFY_TOOLS_AUTORECONF = YES. Passed --disable-doxygen to avoid
> picking up a host doxygen binary.
> 
> Added a C++ toolchain dependency (BR2_INSTALL_LIBSTDCPP) because
> configure.ac now requires AC_PROG_CXX and src/inotifywait.cpp.
> 
> Added a patch for libinotifytools/src/inotifytools/fanotify.h.in to
> include <linux/types.h> (for __kernel_fsid_t on uClibc-ng, which
> defines __GLIBC__) and build the older-uClibc fallback on top of
> <sys/fanotify.h> instead of the bundled fanotify-dfid-name.h copy.

Is this patch only needed to work with older uClibc versions (which
ones) or also with the latest/current uClibc version?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
