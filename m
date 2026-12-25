Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C93E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WS19krKo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3427140A76;
	Fri, 25 Dec 2026 15:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yve7E5oLNLX1; Fri, 25 Dec 2026 15:15:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4EC4640902
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211712;
	b=lDTg5Y5qajkebk0g9NtU8PkpAQVUPCTw1EiDWFSToBuZ38yuLCSQKGA5SvOv2D6ZQ40q
	 Hl2LtqpkswnXI0BMAFeCAyeYkKrA9h2fB5PnHIGbhYWEsIbE0jck7Ek5KTfOGtG3BSVNi
	 UL8BmWODr9q08ulxtouZYZ48q/7i2UMF+qmsJRbFhY0Qx0mL6KMEE0LwStWtGe0hupozd
	 S4IhlDZ+Y0cscl8vMV8lf8jNPdPqBgoXDe+q7g7R5U2UHJ9OkKmPkQ9ME3EWiBuHiNakk
	 y2vGq7nvJbyPjsievXrApLoZ4iqciBwmeDEi3j160zqNNJslugKG/j3OktOHWy+s8Qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iqbl/EQtWnJvQJ1tgFxBQcAXNmY0PbcslItrIeKaDsU=;
	b=s46kLK7PEYV8CJVF5TmZdFNDHDvEho9ZftOs5Tfr/Ydwxjfw8waaU9ldv7R3F1/jdVbL
	 1U6naXgn8UOatTIFb1vVzEFX61HQbp36cOPmYVRbUnARIzwU2F8ns6i4CHm1w5W9KA3/i
	 3v37KtUfknHqNVokm7ncNvF7ofGm03aRJaBdqkihBAtDVMAiNUMG6cMAYnTjNrObhsOz+
	 yAK3mT+nPKdJFfhoZumixyrVOA7od8uMJqzeswKwJonEo4tsZe0PuqTvgV//cMwNkGV9H
	 SC7nBJLdfV9zvs5R8IoIjep/y+koVouRFs1bmE9GsAfopSFgr8YypnjP0lhVlcK7tgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211712;
	bh=iqbl/EQtWnJvQJ1tgFxBQcAXNmY0PbcslItrIeKaDsU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WS19krKoEnElgm/34Hq70y5C+YSswel1F3lJ5cQaUdQB//ZYkvAiQup4ZLnR4q3w/
	 2Qct/ZuwCND4V67om3Mf9uAzXdAfHoAH5+UIgEo9LCzQnNGrqmML/TRBLgi3bXfXyw
	 RpkE5rs5IaHX4GfKS9VLOyYaOyyC7TtIEyvloPF/x4vdOOxPXBu/TODA3Q+W7SkxKB
	 kBWYndfnHevmXroNhym00PBfH6Zn7IpCVF9LhxkWePX+mVd4+o+sqPu0wjQ7iWofK2
	 MVsl4ihnvmCWj90zT99Z5ogQvfqVOGaE5goBK2HGzvRURynwAae/eR6cPUDUmcH1oY
	 UQMWbwOqsj5lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4EC4640902;
	Fri, 25 Dec 2026 15:15:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 435EE3A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:15:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 297BF40A37
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:15:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wow0vEYUlNCR for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3FD8640902
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FD8640902
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:15:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7C95CC0D634
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:15:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 71B21602EC;
 Fri, 25 Dec 2026 15:15:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 77A3F11550051; Fri, 25 Dec 2026 16:15:06 +0100 (CET)
Date: Fri, 25 Dec 2026 16:15:06 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Gary Bisson <bisson.gary@gmail.com>
Message-ID: <ay6Id6Ddd_L2UIFC@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-5-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-5-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 05/10] package/libimxvpuapi: fix configure
 with Python 3.14 or newer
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

On Fri, Dec 25, 2026 at 11:20:39AM +0100, Giulio Benetti wrote:
> Waf passes two optparse-style %default placeholders to argparse. Since
> Python 3.14, argparse checks the help strings when registering the
> options and aborts with "badly formed help string".
> 
> Drop the redundant defaults from the option help. Upstream removed these
> options in version 2.0.0.
> 
> Fixes:
> https://autobuild.buildroot.org/results/c48262ff4945e4031878a51e1bcf3d6ee4647e57
> 
> Fixes: a0a6abc8b193 ("package/python3: bump version to 3.14.2")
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
