Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E389A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YbVsdOL2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B331E80EC7;
	Thu, 24 Dec 2026 13:54:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VYWTBVVJyBGS; Thu, 24 Dec 2026 13:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CFA2080EDC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120445;
	b=CtdqJGH7bPMwYguYmAsggHyozp8CpRoPRLsEOIc9Q2gYChvT2C0GSnvniKTF9TOTcgbT
	 zFdKU1Ek0csI4JoHRTBeDo+z+TrCcuNimc70bxkwdmulA1r6PUZuZag+UN1BguvmPlwAW
	 scsFMWzoMwR76PhahGODdzZjxqcooUt++74dQB1CVX0Rxi9nMOYc79pGVqewUT4VdpKgG
	 cpisqpScJoJflcr4Fi5zPqyNBLkmCXveurVfvg8quzWxGkaL3udwjisCr+x+VcfJiDWwS
	 SoWBm/Kax4+HUBY+YQov/XCEvqC3bKpqG28GyDtVuVineu1XQtoRBWHvkCG80JaQhFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=zsgqvP1Mq9O1Ec+GSZlQ00SAsp09HoPPBQs5sWSRqZk=;
	b=ThF7dz38/SG3oIwt6bznKhCtdpfQ07u1E7BSzBUAw0MKTgfaZOaJQ/QrnBkQ1/Shewnc
	 ga8XJ6F+s/Zl1Z+lYoSUr8w/wktxv+chmJHVdvy2BucYR2SfZENtfUZe1rQOPaJW8UeNo
	 UbxjAw1lerz1+ZkUhqVo4Tl2AQYXJKzrgdE9c5pfclFG1Oyjb/UNkk63/+ESqDTXJx6MU
	 2Zoc3pY4lSTjYkab/nBw/OB7QAx8Kvz3wQRlxbWCMrTSviyYkGj7CJubCOPLxbb/8nyGY
	 2MNHsZl8jacZTEoz5le3NcprnhANGqnobtblOXZwLRpSnzOYNudYlf0sRvKfLPiuVvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798120445;
	bh=zsgqvP1Mq9O1Ec+GSZlQ00SAsp09HoPPBQs5sWSRqZk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YbVsdOL2d6bFP3wfyKL/tNnL3aBjn1BGd/9Te08eQt9zCdYwQJaRmjG6I315nM90f
	 QVB1poeA7lzyVoVbfFfrYt7HrgeKwvIE9fIc0O/AIna0Pt23FjNDuKRbV3R3/gkF5S
	 09Ino//wbGS5QwZFaySfU3mBDByFCUl3o29N+fbbxVtdX8ApS/cqdK+m7YvApXJ/td
	 psCe9Xd192MtLfonWe/G1+wPVIjzAFp9bCNtVdFje9wnxuuRt31CXnA8FLZc5hQBds
	 yFTrI8KBSTh/gsMi5wr2JtxVaGNVrVPbP0TKON/tO9GWtV1YhG4tclnsr1LV8cPfXN
	 1pRqXKyc8FUxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFA2080EDC;
	Thu, 24 Dec 2026 13:54:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 343493A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:54:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 31AC480EDC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BB0tBfn2woGv for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:54:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3CC8780EC7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3CC8780EC7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:54:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 19A26C0D61C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:54:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BCDCA604ED;
 Thu, 24 Dec 2026 13:54:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5F738102F1ED1; Thu, 24 Dec 2026 14:53:59 +0100 (CET)
Date: Thu, 24 Dec 2026 14:53:58 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Olivier Schonken <olivier.schonken@gmail.com>
Message-ID: <ay0j84u7KLiTEFU3@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <f4afbba2ee7bca78b0f774bc2837299494e5b17a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f4afbba2ee7bca78b0f774bc2837299494e5b17a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 09/10] package/qpdf: needs wchar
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

On Thu, Dec 24, 2026 at 09:54:53AM +0100, Giulio Benetti wrote:
> Since version 9.1.1 QUtil.cc uses wcslen() to convert wide command line
> arguments to UTF-8. This code is also compiled on Linux, so the build
> fails on toolchains without wide character support.
> 
> The only reverse dependency, cups-filters, already requires wchar.
> 
> Fixes:
> https://autobuild.buildroot.org/results/912770cffeeddf7ffd083ab0efb072825c11d123
> 
> Fixes: b7c1ab49cdbd ("package/qpdf: bump to version 9.1.1")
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
