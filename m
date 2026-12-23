Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C671D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gecpzFIt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A5D240B0F;
	Wed, 23 Dec 2026 21:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E81KTeI146Wn; Wed, 23 Dec 2026 21:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B468340B10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061390;
	b=NBwsDR1duBPchii2baSDXaS45GjtJDKlaL244WQ7Q7+b4q/9x9TZZc5bfhhsXC497Q2z
	 sbODP7akDR+G+ywsWzXyWp2QsCwI4yQgRTZGmUSAA1ujkL7XlnUyTB65niSKPGjL+Ma5y
	 jsVtjzyg9fQG8xVQVqHqSXEC96fZeUMxihiX75Bc/eYOkwBaTvMpN+k7C88qgP5KZTr51
	 a9/q68ZXfSiZ2uBa2B89r9+9K/zv8AuazGlsUdGAbW2T38WCdE5ptMoUSZxbbm1ZLJEP0
	 rRTknWRRZKa5Bpf9xDIvQ/YSjsq/HJjpaEaN6+Ke6ujViuwLseUGvYw9QT9LsEmwf6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=k09jWyjQ3bw8JE5mPJ3XjcYcoAzIqAuGSjBep5NIrxM=;
	b=MPFxx1UOcHd0mgTpnQFlg9tqL583xOL+BOiCg/UZbYT5wSG6aRYoxElyZk5dMRUuj85s
	 L3WEuQNav9hYLpABmZIxcJdR5H5mufvy+DQkTfyCQiw9YayiNYJc/DBTykHm7qILMHtJt
	 pZzYUdsLVxW/zzasfIz+DNfWT0ethA6BdESbhByLamNVuYWDwmqfxfwkYZ4rTGfvV+qWu
	 dithNbneND5rJ1jv5YPs1PN/VRa62zYU+hXgUjFQzz5Ol0AUe2AyADyWSZ5sWEM5YCxCG
	 zBLghVUe4g8+x3FVNFFUt/d43/6NW5PschxQoxo21kfrBfMXUNXfT3vSvv68ITE40bA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061390;
	bh=k09jWyjQ3bw8JE5mPJ3XjcYcoAzIqAuGSjBep5NIrxM=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=gecpzFItl77Zhqi15HpRDPDb33WSZIzVHM3BIsdRxrAXFEJXjPlOkNiaTN715BAzc
	 hLboafZJyfZMT5orBb9rq3JsaZd6zdEhvjTclXGLSPf3nQuI37WhUhgdKfFrreKsZ0
	 K2OBGyF54xrpVxZZE25EXo4JUk8j3LTLqRmT/PmeNZGWiUSf8ebhmS+G6cyF8Ab2Tk
	 LJ4tsMDWk6vtEiKhU6bVdxlYNn0TqcU0T+085fX0KlOwa5AX9Cfy+CdvHoxZ4fUri7
	 /S/zYi8EbxU7eRvrtijTa3NpIPs7BdNs7UD6MEZppQ8rjEBBa0wMRJB+jwEBIetCvZ
	 nNyuUe8kbFLGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B468340B10;
	Wed, 23 Dec 2026 21:29:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D6BD3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:29:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F79040B10
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:29:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fKLm9et7-zzU for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 547B840B0F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 547B840B0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:29:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 11C0EC0D60F;
 Wed, 23 Dec 2026 21:29:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AD73B6088F;
 Wed, 23 Dec 2026 21:29:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DE98F103C0F75; Wed, 23 Dec 2026 22:29:38 +0100 (CET)
Date: Wed, 23 Dec 2026 22:29:37 +0100
To: Jimmy Durand Wesolowski <jimmy.wesolowski@mobileye.com>
Message-ID: <ayw8wJ18ZfnJ-ym_@windsurf>
References: <20260202142825.2804939-1-jimmy.wesolowski@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260202142825.2804939-1-jimmy.wesolowski@mobileye.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] support/pkg-log: add support log each
 package step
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
Cc: guenther.harrasser@mobileye.com, arnout@rnout.be, buildroot@buildroot.org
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

On Mon, Feb 02, 2026 at 04:28:24PM +0200, Jimmy Durand Wesolowski via buildroot wrote:
> This adds the support to log the steps performed by a package in
> individual log files. The logs are saved in the package build folder,
> under the names .$(STEP).log.
> 
> When enabled, this defines target-specific variables on the different
> .stamp_* targets:
> - LOGFILE set to the name of the logging file path
> - .SHELLFLAGS empty
> - SHELL set to support/scripts/pkg-log, the script that performs the
>   redirection of the commands standard and error outputs.
> 
> Signed-off-by: Jimmy Durand Wesolowski <jimmy.wesolowski@mobileye.com>

Beyond the implementation-oriented comments that you've received from
Giulio, I believe a larger question is whether we want this feature in
Buildroot or not. I honestly don't have an answer to this. It's not
massively complicated, but the pkg-log wrapper script thing set as the
SHELL is rather tricky. Does this fit in Buildroot's KISS principle?

I've Cc'ed Arnout and Peter to get their opinion on this matter.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
