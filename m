Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01D0606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MfG4PqNP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7176810B5;
	Thu, 24 Dec 2026 09:29:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMOFK0thDyoj; Thu, 24 Dec 2026 09:29:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DC891810B0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104572;
	b=sIglov4T5WmSAXb2o4z4jesXG5K5WRmO2Jmmsj8ocE7g624f9HBTZU+AGcAlVsPryL+T
	 Zjm9nZ43qtgqWyMQ108yF0xxIS6HCAc/4ObxfDyogYwymRG073iPjhbg5L0YhQ+Fs1Qwf
	 CUwI12VlejHVxnCqDMTVD/9H150D4yi2aL4UnDSaXougfOt1hm0gyOB603Bn77vafmWIp
	 QTvk1vM6+VIQrnMEIjIGB+V0bGPu0IziIz5TCRCYj+ucCYOUJiqshekXd+p/0Dg1MwKrt
	 aOIU6K/Oo1nRva10eN0d2Wq8SafKVyy0D2KNPjrsp6QXcnDUznAXdKZe/lsU2PzAHTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=i63YwimR5u51nqyzx1F2gNXB+c8BaQIO/tl/O7sWVXA=;
	b=I3aCCjRpxZcjEZtZT2AuBsQClTst8v602/Yl49+f7UKvd2gUMU4JlhL2MOxSa0RyPFWA
	 DUVLKS/EZC6Eioafv5EPH3q2EzYFCUGiBmkixmQHGNBZCIl03Kxv9NepvkrwvDMtd5Zrq
	 i16JdeJ5AU3+yWQQAQpOg9uf2rPgs82ByI+8o/O/L5wK/J3oYv23znXUwnpiM1BBPjXYK
	 vGlR9Ujf51jpPjvA2fFlNszdB7dWAUX5yIw8h+2alD1xtJt3GLb7Asb+4OS8Y3f2cq9zj
	 vO8oApLV8+gbnAbUKITTLK6ZDuqyd+ERzgMBP+7BQE8xn0SJokT7WbBD6v6OmFPeOfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798104571;
	bh=i63YwimR5u51nqyzx1F2gNXB+c8BaQIO/tl/O7sWVXA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MfG4PqNP8AO/QICEe4yCO6gF8jqeCcMSUl+Ziv1feqhIHAmDPUyk2HzIH6aX2sc0a
	 wwYpJ+WLhVbEgYkpuzPaXJ9YaDkWEWGWcQNwct62zhn8S1pUvYk1Qfxd0lIZMxGbH3
	 LyfHjC4UZP2Hq0KXX8IiPBw6+Sbc5qh27VhUnXuuQmRKCk6ViJoKRaV/BXkWFhss9U
	 BErslZN+wqvV06eVM4hSCoTUHnolTlfs8TrT1+4pUNGnUcXkejP/sCyb3KM7IGYdC1
	 HuF6eK0P7eoGp+vajPlOdqjzE/AWnuAX/qQqfBfDlRUN1P8Pat5oCeuNxTLYkDvGL0
	 CZtiQ8K5kQn/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC891810B0;
	Thu, 24 Dec 2026 09:29:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A1AC1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E4291400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b_CznYcGXtY2 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:29:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D8D0E4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D8D0E4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DA27E4E41A84;
 Thu, 24 Dec 2026 09:29:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A6702604ED;
 Thu, 24 Dec 2026 09:29:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BF7D6103C0F9C; Thu, 24 Dec 2026 10:29:26 +0100 (CET)
Date: Thu, 24 Dec 2026 10:29:26 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzl8olmovOca09Z@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <ef06ef8db5c00d8e3e6a4d846b4c57739e51a9d9.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ef06ef8db5c00d8e3e6a4d846b4c57739e51a9d9.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/10] package/ipmiutil: fix build with musl
 and GCC >= 14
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

On Wed, Dec 23, 2026 at 10:51:27PM +0100, Giulio Benetti wrote:
> ihpm.c includes stdlib.h only on Windows. The build without OpenSSL
> fails on musl because free(), malloc() and atoi() are implicitly
> declared. Include stdlib.h unconditionally.
> 
> Fixes:
> https://autobuild.buildroot.org/results/358caf6999a7e0f356746abd4d971394dba54485
> 
> Fixes: 749100e45998 ("ipmiutil: new package")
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
