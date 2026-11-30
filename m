Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C83606A31A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 21:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G7v9QUXm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69DEF80F4F;
	Mon, 30 Nov 2026 21:47:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yisS0YoqCHH5; Mon, 30 Nov 2026 21:47:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BD9780F48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796075247;
	b=HKAWyKFbkmG8sPS2CB2zhnbGCTOFAZPZ0857IYfyJ7lMXWff+OH9BlLqL8xWqN28jjbm
	 6HlUTYrDtjKg2/kZfk2Ow1YCs5uhe+pxSKhU46zolflmIfkltMKFh2XmRTBNohqUkhBD1
	 iYLBhipnpt+iUmYJkpE7Zl72gLEMAKwKmyGTUXJAtFeKN/jiJpXRCG8lKeexCsWw5t650
	 T3X6qZEbaNG+zAEAd1ztgnN28KUUMgyCwu54MRjbsHmP54KqTr3ZruWXf9AQpvVmYf9wb
	 FEBMZCf7U3lsn0hz1k2fw0CmzDr3koN5q/HgPRjWxYqoOqyyVwMJeENHRGyHHy1mw0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=78Hn/kbg1bfFeLYlP4RzbElYNM8nyYTAfPlnimzo33U=;
	b=r9fiyCC2mgJBpUQ8v1TkJrS6SBYMG2QzTQkDvURfcGORneQM8s9kpM89KDMQFEDVxADp
	 v2W9F3TG4ZaOWT7ZA91UiaIjCOk01eMA8PsAKN2ffjdSq9GIKHaUqSl24e8Xwtl8NndOz
	 OH5Xi1zihlJ/5w+XYlf6o8mpXNHFD5rxBtW1xtkoi0qLbl4hCpSu8Ua8qSo3Msa8YSFef
	 vIPhNV+3GxCAJdlGlMdkTrgYn+p+v+YU08xIKt/xTAq82yh0dl15wErQUYghnVWMseRon
	 /m8oeSiTM8sjRtqdaAv2jzmoe4Q56vImS+J0pekr9GbBP9CDUn4N3I50UN/I2USlomg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796075247;
	bh=78Hn/kbg1bfFeLYlP4RzbElYNM8nyYTAfPlnimzo33U=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G7v9QUXmKmBGLGIUUo4gEKzNoMua30DBaEuaZhOAnCMApncffAy5boFGu93b3nfHI
	 VMrlzKjYWs4cftLjhYPKwz0voHhCq7SL+A5WbfP9sp0T+9rLEb2MInJNxJL8w1EcI8
	 5i86FBjQ970FExUaOUEu0MbZRQeY9kgcAtlHm29Kco+xX1o4WGN0B1vbyg/ecKCPPz
	 xR2qSxkyfszmSWhXw6h4RsGgVo0jDNL8h6dtNIm9RCFSoJBev0Pbbb/W0TurN/qzpS
	 yEckTJqQLo3jyAIAKtenjqnrixULvsTRmWFVPHw7Mcr+SzvBesu79pRFZFJba1o2Vu
	 fatTJPurrVTHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BD9780F48;
	Mon, 30 Nov 2026 21:47:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 71C51325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:47:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 62F5880F48
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:47:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ok9bNzzLPL9l for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 21:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4808380F28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4808380F28
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:47:24 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id A6A0878035B;
 Mon, 30 Nov 2026 22:47:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 22:47:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 22:47:18 +0100
To: Sebastian Michel <sebastian.michel@oss.othermo.de>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261126150049.905428-1-sebastian.michel@oss.othermo.de>
References: <20261126150049.905428-1-sebastian.michel@oss.othermo.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <08f0ccb6dfe09c0aaf1ea4a2d029e8cb@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-can-isotp: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/11/2026 16:00, Sebastian Michel wrote:
> Add the Python implementation of the ISO-TP transport protocol
> (ISO 15765-2).
> 
> https://github.com/pylessard/python-can-isotp
> 
> Add a runtime test covering single-frame transmission using the pure 
> Python transport layer.
> 
> Signed-off-by: Sebastian Michel <sebastian.michel@oss.othermo.de>

Applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
