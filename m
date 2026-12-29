Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98318606A510
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JVg0dsIc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78D6640312;
	Tue, 29 Dec 2026 16:23:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xb_O8ojqDaqU; Tue, 29 Dec 2026 16:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5C71140275
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561396;
	b=qCsDJw9LGdVA62XuHhEni4xRGSr+ZQvBwV8npf06GAWQQS+u3QMGF+G8fk41FcNwdeN1
	 tQRx5uyDTK2PB9bOuwDYMIo5K8pPokRWPrhniU6mOqCxyb7sBzv/D4GCOAwzLJIe58IGr
	 xViyQ8UsW/9G9DYois6LX94PWBIGghciYOrPlEFSKbMeoh/MYfhJ+VLbWcxSKzD1TOigU
	 yfug4hnSPx33e2uw8e+hm9lGgpiXVYRcqL4KxfR3gradU4XfT8C7HBfVz7KHwGp12CHqs
	 DkpJIs64wCBGGPIH78Sdpn2FW372o1KziVgQSbEOCJASCqYTiPqY57c/5QaBQ/iUfEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4aIHaWKLvnDDHqfCBZXq50XbxWNwKghF1BxLQ1XfL5w=;
	b=BL1kWzilSfhuJF7LQ7aVg1NSE0ia3vZbGpCKef3XH9233v6lID/y05W4yvE2DZLrnHdi
	 YnCDX1J2SWyK7wH0YjA8Edfx4GKSGy1+dkdfCC55AWTQ4qpTSnzFREPX2DSpq0hyFls6C
	 mG0dbmct3iDzaJON2WU1eNDdpp7sCCY8rcvF+DYm8fT2fToatQi7bftv2iXCw0GOrSeYb
	 8aAvyclS3ZFr3TrpJ6CWMTwjiKr632YzvMaeVog+o9KDVR63WFEPGerCHWhDGN/3g3SZA
	 XWHbMJnEuEcgz6yF1MHnuj9NJfTTO0CgXLfvaEaFJfmzIsmlNXJJN+N9Po2e+dRwZjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561396;
	bh=4aIHaWKLvnDDHqfCBZXq50XbxWNwKghF1BxLQ1XfL5w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JVg0dsIckeQyUK2iouzGWpxGUnDjKJN5lN6xzVXQfOEgaQjP7K5Aa80kAnBFZY3bC
	 KKNkkwvWAuDqIgrK2crNZQmV6I97M7d96vEHcbZu9QVUBDD0Q2E3nkABPl3EoqT3wm
	 PTswUn4Gtdun+Q31JPLeBPV/eWKTF0t5WgSLam+d4oCkSFtU624yyxJCA3yjrPsfn6
	 hcLyaz3xoiZGM7DGEp7WUy+RQIkwXYsa6YRv2Oj2+qzqrwnfHchTs+yYkHPPV19sF7
	 8l8m8vJca6kL61dgCBFQtNomhOOWrOl7LpoG8f3fr/CLbRtKKMCA+IXqLtufMWuyPN
	 oiFGf91TU5aFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C71140275;
	Tue, 29 Dec 2026 16:23:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD73643
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF43080BE2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nm1mNmLKPKuH for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 381CC80BDF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 381CC80BDF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 41F201A1C9E;
 Tue, 29 Dec 2026 16:23:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 17CFC60772;
 Tue, 29 Dec 2026 16:23:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D636D11550075; Tue, 29 Dec 2026 17:23:08 +0100 (CET)
Date: Tue, 29 Dec 2026 17:23:08 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azPeaKyzHs8r-THI@windsurf>
References: <20261229160304.1125134-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229160304.1125134-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/httpdate: bump to version 1.1.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 05:03:04PM +0100, Angelo Compagnucci wrote:
> This version fixes the time sync over HTTPS when the clock is wrong. The
> certificates then look invalid, and httpdate could not set the time.
> With -t, it now skips the certificate check until the clock is set.
> 
> Use -t by default.
> 
> Release notes:
> https://github.com/twekkel/httpdate/releases/tag/v1.1.1
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
