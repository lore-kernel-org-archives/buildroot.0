Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171E7606A32D
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I/pN35Hy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E629C40631;
	Sat, 26 Dec 2026 11:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3r75cma-AxA6; Sat, 26 Dec 2026 11:35:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0A48040639
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798284934;
	b=mpqHDEn0CXIfTyNtXllFf463nvE5GzwOvc6pyB++8cbIyjzHhE7Lf1f+OdL47OmPXiZM
	 gp4U+Zdg2uesEi7t0PNXmvJVzu1DHKE2T61uQk5IxYyKW/TlxJAyzS2PLK8zRyB8VWgOA
	 k4lEHfRmxthQpphhfy3Naxvmb8cqvdZVhMUG5BleCVohCVDtHHFAeZNFt8vvegOzX15gT
	 f4WMKMCcu/18GJ5vTTPBH0HXLi0h7ERgeJfFYKV121zmozNlLEr6o9JqE/qcVxPIZImdi
	 6Ug8mx2KjKc9dezsByt7AYq0vet5dP8jmeJIQgY8irq3Gng247T091Op7EnX8pOBuZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798284934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1TqVJAcGRz2F0mrH50dRyiyJK8y0T2S8z85c1AnYJQI=;
	b=QZEgteZbPtgWewoJsp5nIeOnLsxv85xcww8R9wa6bTGYYmKcD59w+C8U+VONwAg8fthd
	 w5vwNv3S5V6vVZKQ6Z5ofpsDoKUOakjfcvnrNee5K6QoUhLd+7vrOOn5k2So+9AKPhE91
	 8ndOubSNgSqa5Pla4oUfkk8f2D/mqmIelDkKnlteJ4w2O5jxTfd89yO/VwZn4AwCwrXGo
	 SiEFpv9vctys5h2DaTrJj4O/ZYLd3xUoeIM3v8IDoNigDZueYdyYP9p3yJD7xY5NBfrDq
	 F4cWAIcrVmmHZSWjml7M971S89UY851dd4Kvwu71IIY1/TUe87Dc5LZ7WMYxNzLKXcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798284934;
	bh=1TqVJAcGRz2F0mrH50dRyiyJK8y0T2S8z85c1AnYJQI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=I/pN35Hy6cBnKAVfnHu2Khl00AD4U7lFn9BiXsMdtAUHJF88bXA1N2oJj6uQzK2HD
	 ZUWp9MR0ARuelJJc+XYz9zLOzr0Ln4L9mry3qUQYxyjGX09axHfB+TIFvvTFsksLbn
	 baBz1krUu7nlzoNZWhd1t3rKdGWr1krqkTxwPmCFP//WjpBtZDVge8VH3xAlNcZO5y
	 1h+nW7e49Ow2KJs4DiW36CyXGQSSOl7Gqm2m79wIPDjpc/CTenL74pq896Pynj7XHu
	 phzk/JNTW/aCrDLxxF2+zKWzBeFx5JmZI34uYbjFp54KUGMD7HQ4gXijSVhXCZ2XaR
	 gH8yb2L/2TJ9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A48040639;
	Sat, 26 Dec 2026 11:35:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 00E1B6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D956A40639
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0CNBQxA4Yae0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:35:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0CC3240631
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0CC3240631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3BA0A1A1B42;
 Sat, 26 Dec 2026 11:35:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 03708608A6;
 Sat, 26 Dec 2026 11:35:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3B01B11550051; Sat, 26 Dec 2026 12:35:28 +0100 (CET)
Date: Sat, 26 Dec 2026 12:35:28 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <ay-mezIr3SS16p0B@windsurf>
References: <20261209132954.1096396-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209132954.1096396-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/gst1-rtsp-server: drop libcgroup
 dependency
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

On Wed, Dec 09, 2026 at 02:29:52PM +0100, Marcus Hoffmann via buildroot wrote:
> libcgroup is only used in example code which we don't build.
> 
> Fixes: baa771466406 ("package/gst1-rtsp-server: disable examples and tests")
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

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
