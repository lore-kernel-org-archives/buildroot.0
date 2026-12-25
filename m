Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A02E606A33B
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VgofcmLI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E99B40744;
	Fri, 25 Dec 2026 14:54:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KMQ-zSVpmLEi; Fri, 25 Dec 2026 14:54:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F64F40651
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798210460;
	b=jHIpO/KG6Qkerki98c+7wO32Q4oCbL3bo6dJR77S4ETbBUxTYJ6vB+NlLmzrQu3ajzgH
	 qmX8uwV+DP/441ZdmqTgJ1/QHmoxD93FtuwcIAh2EPvs8Cvlc1+FcVvzdbhmtk9cIG4vb
	 VhK7fL4nULsCJkl9bQ0OrDMADMaKKOdwd23NVlUJBftItvvzG3tvCVZnOyfIBE1u+6k5Z
	 k/eCbDiDbOrcS8xbZIr3/3tESEbCwxq6zL/r6stVL3ejEc2nS/wDhCOpjNKcyHLkzfZ9O
	 QwGK18Eqku+ZvDxn+9bJtRwgFx6x9NrhfWvLo+xzoe50m2asQwegw4kTBQkcw+P/fUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798210460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MmZtfS4Kr8Fu9PgWxyC/6PFSTlxHb8iJ25dmNv3gQfo=;
	b=iN3TsGmEtr/hMs2v19ee4SnBtwXPm40i6KJ6h1GqDJJVZE5RGSSXiSXh97Y9lNaNzlcc
	 nJsnpaM0WmLZwbSu+WlIp7t8bYbhn/if7DmiT7gaAETyXP6SfVmJ6/XH8KHKAJ+kDFw1U
	 lWsz1gyl6m+8TBO0gZ6AmnOJuitV9cR4oJRo2kiBDEDDhLtgs5PErElTzyCPCNRo/VUJ8
	 DnHHdqsKjD4SqKHhlYWH0KseQMw/PPk9eT7ohISiCQ6/SE4v7LdGL4CPxsntNk256DAMP
	 ssgv5Nj01pYXVjgE522y5xUv7c93J++Hz8MyN+nG1ujL171Klc0bG7dtGGoJ6FKaVSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798210460;
	bh=MmZtfS4Kr8Fu9PgWxyC/6PFSTlxHb8iJ25dmNv3gQfo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VgofcmLIGekMhRe3bhll/Wl5ZtK8Icp0JsQ6SEf3e5WLdmVrpdlKWs3YM4mmwFrHB
	 2iqoWnmTTCLg83k+ZjMGvPOAoE+Wj3RkA+LEqIIb6WsD3juP4CWyQWUD5q/VONMOpm
	 gR/osSBut4eCZqZSVI8TPVsb1PsJAPhjJ1OH20QBasxQxgETRZqQh6pTheDLliY9N6
	 4OGTKFXD9sjznboK9+ZrWvLzdsoGK3CRN1YV/ZiGbFBCEgS0Ivi3PT0rVDGVqDfPxO
	 YDzVzS9dYd0TOCffoEH8fTdEyB9Zn4nyfN2fylR3PS9LLdgpSE5waCAnymNTo3GkdA
	 g/JuhnwG7O7fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F64F40651;
	Fri, 25 Dec 2026 14:54:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E98936C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:54:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB2534009D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:54:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tFSDKZIQ6end for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E650640087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E650640087
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:54:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0A83E1A1C09
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:54:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BCB03602EC;
 Fri, 25 Dec 2026 14:54:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9DC5511550051; Fri, 25 Dec 2026 15:54:14 +0100 (CET)
Date: Fri, 25 Dec 2026 15:54:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6DkdUWAGd2jhrQ@windsurf>
References: <20261212190059.3749100-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212190059.3749100-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/uclibc: add patch to declare isinf,
 isinff and isinfl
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

On Sat, Dec 12, 2026 at 08:00:59PM +0100, Giulio Benetti wrote:
> uClibc-ng 1.0.60 exports isinf(), isinff() and isinfl() from libm,
> but <math.h> only declares __isinf(), __isinff() and __isinfl(). A
> configure check that only links, like safeclib's, finds isinfl(),
> and the build then fails on the implicit declaration:
> 
> str/vsnprintf_s.c:558:24: error: implicit declaration of function 'isinfl'; did you mean 'isinf'? [-Wimplicit-function-declaration]
> 
> Backport the upstream fix, which declares them under __USE_MISC like
> glibc does.
> 
> This issue has been present since commit 1ebfb47601e5
> ("package/uclibc: bump to 1.0.60"). It does not affect any release
> yet.
> 
> Fixes:
> https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6
> 
> Fixes: 1ebfb47601e56ba414b724dfcc8709a510fc986f ("package/uclibc: bump to 1.0.60")
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
