Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040E8606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XR0mvFSC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4FFE80B9C;
	Thu, 31 Dec 2026 12:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H9YBRm4LRVf7; Thu, 31 Dec 2026 12:13:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 726FF80839
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798719227;
	b=pxmg3qTvzHNYuMkG0SFQkpaJ5vnYeGhnjalsTdypGqAYTmQev2x0VnjKFMhm23D5ctbb
	 9ViiVpB/SCKfrTv74MSCp8a1gcA4+/xqF3wxWz+Dft+LWAL2Pv31AIxQsrPKmHBUMTRfr
	 JCsrSFbnmpxUq8q4yS9sdI/zhxQMYJD98rYB9BEoMfLmczRg5e0eFyfR5zxuwxKRaTGha
	 GgsgcM3Qd4kUiaCbiRYUq5IwG05/gGVM/oM8eSmqe4WjYwLHovgZZx+3WROPPxFPPBk8s
	 BF6wf7VA776XzC0JADO5AYMwXNOGQl2Q02txWefIzKWhtTsMBhNA3urWh39PKO0u/tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798719227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bFcZaxlqZdzm5WZbMKkK5Xm82+kn1YtTeA1hQ7ZiDO4=;
	b=e2bf6+4bBRTh6aXhqJ3XXJY/pv2b1UodM9H9rHnSpft82RaVlNvmYTfnAhk1oVxDpiO9
	 aHn5MW4YuV+aifoUv7uVxdpcKf94uOJhccjGVAtlNFZ4d6mNqyU/aU9ITmrBjU9PJ+Nat
	 NRfAu8ql0GxQ5qiQW2Phx4+tK52nPmxq+6VwNEIU36zaGjXHNrfMKhdirjuiwZvA10pmQ
	 SKRtpD+1ZdtnP8p8x1Tp+yzWGbgITNd4W6evpLBavG6LziHNnEwqQm6GZ7IjsRnSIfa+Q
	 599DrmXs5+ugnlESTJCPsMSCmtDHCYOfkOi/2URcu6dKGdvqIl2YiPHB+YSWP4PlF6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798719227;
	bh=bFcZaxlqZdzm5WZbMKkK5Xm82+kn1YtTeA1hQ7ZiDO4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XR0mvFSCfKQoLJxwUH67oqTrI/9EVmXszl6nV2583DUz9JJb/vyQ8XUf2BS3rlauW
	 anac2FmaIna/SM7c5jaiy1LYHk/tRkWFhueG/Z6lXkQS5FfZaQUSjUci5/ILCaBCfe
	 x19tQUNUAKoh3epedrAoNDELb4DNiHpKS944ofISclbee7eq8003kOC3BtHSnDsb2M
	 nQuvC8JeJ0eIGHbqo/HiaqrUjjB49Nw1gZGh8YC4dqnQgwkLCXGx/yMAs9wNqq+MOR
	 LS/MRSfYd06stDhC+HTV9I6yhma1cRAqU9BAGilDjU3fEyhKKeuGVMzwqLBVK30QuS
	 ti1E2rMfwE4Yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 726FF80839;
	Thu, 31 Dec 2026 12:13:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C02F9106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:13:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6637400DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:13:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R4TiGeIDUyEp for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:13:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E092C40074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E092C40074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:13:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8B35A1A01FD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:13:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5A45A5FB45;
 Thu, 31 Dec 2026 12:13:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8CCDD11550051; Thu, 31 Dec 2026 13:13:37 +0100 (CET)
Date: Thu, 31 Dec 2026 13:13:36 +0100
To: Michael Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azY4kIkYQYQlaMZI@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-30-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230124832.885341-30-michael@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 29/29] sstate-cache: restore package
 build-directory outputs from cache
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

On Wed, Dec 30, 2026 at 01:48:27PM +0100, Michael Trimarchi wrote:
> Add support for <PKG>_SSTATE_BUILD_OUTPUTS, a list of paths relative to
> the package build directory (wildcards allowed) that must be preserved
> in the cache. These files are captured in a build manifest phase on a
> cache miss and restored at .stamp_installed on a cache hit, after the
> extract and patch steps.
> 
> Use this for U-Boot to cache generated arch/arm/dts/*.dtb files, which
> Freescale i.MX8M EVK post-image scripts expect in the U-Boot build
> directory even when the U-Boot build is skipped on a cache hit.
> 
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>

This made me think of two things:

1. Packages, post-build or post-image scripts should ideally not need
   access to the build directory of other packages. So in theory, we
   should be able to 'rm -rf' the build directory of a package after
   its installation, and everything should go smoothly after
   that. We're clearly not there at the moment.

2. I believe that we're missing a pretty important case here: building
   of out-of-tree kernel modules. Right now, building any external
   kernel module needs access to $(LINUX_DIR). And therefore I believe
   that with your current implementation of sstate, building
   out-of-tree modules doesn't work because we're (obviously) not
   restoring the contents of each package build
   directory. Coincidentally, there was a discussion on installing in
   the SDK what's needed to build out-of-tree modules and that would
   solve this problem as well. See
   https://lore.kernel.org/buildroot/20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com/
   for this discussion.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
