Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7289606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qpc5ftxI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B310240AF0;
	Fri, 25 Dec 2026 22:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cD6eY8Ij_obv; Fri, 25 Dec 2026 22:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E2EE640AF8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236934;
	b=LW/kNUgI7WbH7PawjTT6buwCzOuo3VTePrWNONHdyQIqIcJtPgwP8KymNkizFqQwVarH
	 5WgEL67aWPDx/zaY2CM0LHCXSpIAHhywECw0dq2yjWWVumr56KlElfxTTsSiz8z9Gbjmc
	 6LSFOjd+kpGfR68eF7lURItr88+kDYVXcxn0B96c6ujU463FD+PaylqPPyftzyDOsjVIO
	 auf5tsOhyLBCH2PArXtTmuaDE6OQiMKcSYSd/Hb+poshXbAJomLRABO/h5UqvnXTcB6Re
	 41+eT5vSwirtydFBQktwLkwxrFKcU4xi65kvSCQU/mnSMBB7EbjYu+XNvOMh/J9Pryw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ANoyAXQlXG+KOp1i6QJFp8+rgucpnmlGNZIV3klo2CY=;
	b=PplzWFaXQl5QnjMA0CIzkmvcIxoBBP1e9hYAuX1HvJ7ODrJE0OTiFv42rezerhbQ2hct
	 OlIi5dpHWulebWPHNL3T6yVxLFtEp86/LlFSSENDLo33O5lpthCfq5Xc3VBCgQgNlIpgx
	 pr9cWqFl5YYCXwMlUlxg2if8naMne+wUWQuWKsScadpos1qUMyCrxk0QIuHaHBNxeB41B
	 YiGndmbZjRBKddryBz9QIISieeQjPA+bz6AF5LdT5TPHMvsdlFQev3Tgp7P294/XdOECF
	 hss66qYp5ib5GE0aqDfahDJax1bADVjV1NGsMuUOkF2AW1NbDVI8uw+uowsCYWWCV3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236934;
	bh=ANoyAXQlXG+KOp1i6QJFp8+rgucpnmlGNZIV3klo2CY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qpc5ftxIbcfhenZMIHsIqCiHBQkL9ChEuGWHQK3iw16lNDDjmUhvrSYEbnGtINE3b
	 Rxjk3NkUgc2/zLaY7TzGHhF0Fx7r7O+z4ZfKGZ1b7RMkw8eLzlY/xyLjA0lpbZ0X8v
	 Wc+wmRHG8OJks6q5pRAlEQ9nBWLdJ8xR3G3x3p2q5jrOpBDAkdCKjP70+SItW30xoR
	 RzXlha0zxLUTj9qm0mwrfT28FQMwOrDl1kxX7jOQMp7mRZ7e1oAWd/eVSYhQFUJKQv
	 S6Sqm1F6bUsK5UMuBEZYokRGfRp2rBmHsBTzqmniz9rYXjbrwnqRQ4BYK1B6o86Yt5
	 TruGOV2Zo1+4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2EE640AF8;
	Fri, 25 Dec 2026 22:15:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3DBA2FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:15:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D971440AF8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zOBwR3t2iOjw for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:15:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EDF0840AF0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EDF0840AF0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:15:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D98621A1C17;
 Fri, 25 Dec 2026 22:15:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 98D1B602EC;
 Fri, 25 Dec 2026 22:15:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 214D411550051; Fri, 25 Dec 2026 23:15:27 +0100 (CET)
Date: Fri, 25 Dec 2026 23:15:27 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Edgar Bonet <bonet@grenoble.cnrs.fr>, 
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>
Message-ID: <ay7qmP6Sy4eh1W2B@windsurf>
References: <20261111154553.673632-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111183756.2235235-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/7] configs/acmesystems_acqua_a5_*: bump
 AT91Bootstrap to 3.10.4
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 07:37:51PM +0100, Angelo Compagnucci wrote:
> -BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_GIT=y
> -BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_URL="https://github.com/linux4sam/at91bootstrap.git"
> -BR2_TARGET_AT91BOOTSTRAP3_CUSTOM_REPO_VERSION="v3.10.3"
> -BR2_TARGET_AT91BOOTSTRAP3_LICENSE_FILES=""
> +BR2_TARGET_AT91BOOTSTRAP3_LATEST_VERSION_3X=y

This is basically almost exactly a revert of
82e7aa945a6c961b69503dd181db00344e833bf1, so are we sure this is the
direction we want to take?

Also in Buildroot normally for defconfigs we try to pin the version of
BSP components, so that they don't "move" when packages get updated,
so what we have today on those defconfigs is more aligned with this
Buildroot policy (and this is why
82e7aa945a6c961b69503dd181db00344e833bf1 was done).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
