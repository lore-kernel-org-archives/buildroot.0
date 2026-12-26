Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C687606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eMmPGKSm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AB956060E;
	Sat, 26 Dec 2026 12:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WPiUd3yZIK1A; Sat, 26 Dec 2026 12:59:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 312E560602
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798289977;
	b=i0C+8fliCpUveJjSVfeFA+CLatm0w6zoHWvEUycK+FM8Ba1ZGB+7b/1mBQCKN2BZadP4
	 3d7hx/nUxlN7kHwD+cO/458OIyIuCT7+2aw7RsR2sISO1yn4bK8+eL0bE+QYIbCD4pR8L
	 H/AhH7S6kpRrO0oWzJ+rzFiEhSCEU66fqC4q7qV9wpbmW+yw8QWpeRecDx9Qamd6LtH9I
	 mGi03gHj0iS/A8E+F+M18Mr2g9DGTQP/Lud82xjwugdZoLB8Q5Tyz9UuVOgGAyL4gV95T
	 wdUVSeH/v/KcJ4eRwFIQbyqdBkjBVsDUdyu4LF6T8ebxRrb9rl7UV8PKYUrO0RWQdEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YnA/2jWyd0tza1XJBRVlDh+HXY8BFwdQs/uk1nVch9U=;
	b=JhgPtAh6+GbzeUbFMqPimFrDnoChFa53z8l+Afdcnr+kDC+A6c7ka0M5fg1AJhIzp2hj
	 70aBMp3VfjJd76GwPmZkOBPhhGN2WPJflKZ4FANy9MCs7zDaOvqavf7Jqgl3OHvyg3fTY
	 VJDLwCtH+dLyBZGnS/gAp1LmQpqqUhCpvlS+7qBZXjh9l60fMX9b9cG+MRs9L1RPTLM6M
	 Jla6NBuDnv6E/pD9KOpOcRmeZzTfgyC44W+OEcJz7mlfj6BnND1m/jATyBya3aTCy8ANS
	 0Am5PUenQ2SfjXFpTEfNb+UyR5qxNXKjesSmxpinufCU/o3cm6x/srPGJwbj4qxdI0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798289977;
	bh=YnA/2jWyd0tza1XJBRVlDh+HXY8BFwdQs/uk1nVch9U=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eMmPGKSmD0I2pfscANfVoZ2uWPimdyB5YVA+RWTfprteeeU9uWmbfY2E8aw6qaLLf
	 jEQMJJ50Xcm/EHyJqd15KlwtzIbUdLCQlsxlLL99frXubFOh2WP+WQTjKVaGygQCfS
	 R2SCHXqotafbLFoQVJMjd+qjDWf4FWtE/5574eMOUUbEv3jy6ZDwSCXCbpwtKgn6is
	 Dg9Xr7YHUJgorF81nEzsqCcpzPXzpYg9DaHAJ0BhehKAqk6Itrsk16JVeUl5fcISFG
	 7X8i8QmEmmEPGJSa2z7o/R32oPF9yIipOUg07WFEj925KJkajAKwTn2frP0P/ps6LA
	 kHhZHsbfhhRFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 312E560602;
	Sat, 26 Dec 2026 12:59:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C9D2D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1208F4061B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1MHBJ3uJK83 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:59:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82F1C40619
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82F1C40619
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:59:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3839EC0D63C;
 Sat, 26 Dec 2026 12:59:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2B60B608A6;
 Sat, 26 Dec 2026 12:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 39D5311550051; Sat, 26 Dec 2026 13:59:30 +0100 (CET)
Date: Sat, 26 Dec 2026 13:59:30 +0100
To: Andreas <and@gmx.li>
Cc: buildroot@buildroot.org
Message-ID: <ay-5d8SbESFrFz50@windsurf>
References: <20261225182204.10120-1-and@gmx.li> <ay7Xa6W74AWcO6ZB@windsurf>
 <78bbeda0-a208-450f-a696-109871bbccda@gmx.li>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <78bbeda0-a208-450f-a696-109871bbccda@gmx.li>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH/next v4 1/1] package/cryptsetup: add argon2
 implementation choice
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

On Fri, Dec 25, 2026 at 11:51:07PM +0100, Andreas wrote:

> Freedom of choice (if the build framework of the relevant packages supports
> it natively; cryptsetup does).

Well, we can't really support all possible combinations in Buildroot,
as it creates extra complexity, and more cases to test. So there must
be a solid reason.

> Less required package dependency, less code audit.

"less code audit" looks actually wrong to me. Indeed, with bundled
libraries, it means that when there is a CVE on libargon2, not only
you need to update the libargon2 package itself, but you need to
remember that there is a bundled version in cryptsetup that also needs
to be updated. So from a code audit point of view, using the external
library is actually better.

> Less compile dependency.
> 
> Optimize for size (for those who prioritize saving space).
> 
> Buildroot 2026.11, uclibc, cryptsetup 2.8.9, x86_64-v3, static, stripped:
> 
> 817640 cryptsetup-none
> 834024 cryptsetup-internal_optimized
> 842216 cryptsetup-libargon2

So we're talking about 8 KB saved on 834 KB, so about 0.9% size
difference. The argument is a bit weak I'd say :/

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
