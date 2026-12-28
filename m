Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0250C606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G+i0DitJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C46F280780;
	Mon, 28 Dec 2026 09:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QtW_7YM0zy0Z; Mon, 28 Dec 2026 09:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E8B1B807E0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448757;
	b=jtEc1kw/XR64hiQMB7IPLjm/6IoZqJEXR5vnwstrY35cgcvdtAwLVf5ld5A88vy0RJ7f
	 plFz8QsJ9S5yVpIfNJ73/dnTD6ETMZzRW628j6YjJNUDfqnr1JA7eNMShpaa7bzSIKFEd
	 gJeGceqtX/g6q2ztTOIRuvUz6lQiAIpaAIjqYMDwzQHvlyM2voP9x48gRfFhPB0f2J5dA
	 p7U+66cZ+UsYzvFbXw6+AHfJ380ei9/izY4ZGv0TKu+UXCvRHlPGB8EoVZ7S2H54iPnMO
	 HE2CPsNRSlj2kfeh2SO8peTmjS8T+P/jZwb6E+oR1D53yV/DJCT8RIhPsxiQxuthMBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m9B7bT9jE+kbPPlwD52gzRW2xF5lqAHBkC+niejqZag=;
	b=XZqR9il1x+mkPOU9fcE+4wPHMluHr2DgStC0poj2FzkhIWgOhWtKI2KiFLN0JCr3UOuI
	 mle+kkDJLtk83ZBHMPgsSZ9hWRCw8d3YmJLqsPfeGOtXocs+17ch5uUBLUuGS41fqn4LL
	 n6K1pyZDoKgZ8BrBOr7hFG6iU9C7fCHxdSSQ/USlHbe7yFSyViJMJgryOBfObr8K2Rkmy
	 owf1P2DOrnnXImmHE6GGnXHFO/1ITFIQVC6s+MmW/q/jSVD+3l7zQuIl+e3TlHkCvI6cM
	 zM4/hSCq9AzqjWvJYJoGS3dgR4BfHcKeTnpuMj2lZHNn3bGGDkvni2888QWGlb+pdhw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798448757;
	bh=m9B7bT9jE+kbPPlwD52gzRW2xF5lqAHBkC+niejqZag=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G+i0DitJKkMiU3ObQHw6wgxvcyqhdhAsJkSzW55YllxZwGZoOHACIzDv38eb14mkN
	 txN07d7LoFsdB4BKFsQcWvVlN2pRKHo11B2dQno1HNDkIr6eQJl6kt2D9cEAabw83O
	 zSQ0vAUuTD08rrHPGREAxLl6qHrXmyR6yZhAip3/g+6ky/bPcu2mRgDQOHitQSFQuQ
	 W7VyMuNq7l6vp2vccjmDlK6fRtEglN94Bio1IEOmne+6W1B8z8wN8SCNwF31vp7YtX
	 3boLqTLHmN/IVucqCSipBQ+KYgM9LAOUOkHLzaWyzgf9RTymfuMNGzpOsf0WWPomhD
	 jomfhfUOfn9mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8B1B807E0;
	Mon, 28 Dec 2026 09:05:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AAF51A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:05:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 004CA400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DpSq2ZoG9edJ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:05:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EDB944008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EDB944008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:05:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id F2BC9C12D58;
 Mon, 28 Dec 2026 09:05:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3337460776;
 Mon, 28 Dec 2026 09:05:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 87A1211550051; Mon, 28 Dec 2026 10:05:50 +0100 (CET)
Date: Mon, 28 Dec 2026 10:05:48 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 "Alvaro G . M" <alvaro.gamez@hazent.com>
Message-ID: <azImZZzG7-s1rzJN@windsurf>
References: <20261228065818.2927995-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228065818.2927995-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/libxmlrpc: security fix for
 CVE-2026-15928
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

On Mon, Dec 28, 2026 at 07:58:17AM +0100, Yegor Yefremov via buildroot wrote:
> Backport the upstream fix that escapes user-supplied text, such as the
> requested URI, in the HTML error and directory listing pages generated
> by the Abyss web server.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Both applied to master, thanks!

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
