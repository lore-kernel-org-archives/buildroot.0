Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6040606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BcDYbPBl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE4DB40674;
	Thu, 24 Dec 2026 14:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIqf1y3Jzjxh; Thu, 24 Dec 2026 14:54:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA4D1406FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124097;
	b=YqIikNMjeQKRij+9X5NkSlMpWOIW4JjG7qOUSvnKrjTeramRMYdmIv5kVRPtONgAF7y7
	 oewk0jce8ip7TBQSTmH20oiABGy0nTHrM30d39i2E5S05zy1xoYKvApomyaXITb0xe168
	 qyWH13ZQZgeGCZDd990xzA+HQRz1GXZHsV9nc5kX0hI+nkmerT9kJJ4U1NooncsvxJyuX
	 5qkMJTy2mrqwwe2IGlh6NlbYWjSFJvogtK6vq8WYy0yNkHTvpbcpwgLjvl0JUYl6Tr54B
	 BJFxjY2boFE5unAGd2gNQEZvypVpeDUB96vL8QGlVTPyeIrdsJFb/tgaURLb35Zj5Tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=up7nHyJzYg9aZCLFZ8cVRcz8NdJpaEX8WL3Q+Sb5b9w=;
	b=KM40MjK7rtnJ9NDc3iF+7VeNICvw66lWy2L9euH7C+t2gBbIbSFxN/ensYCKKB+yyizm
	 ZChJUOuEJlCSwKO20VXtRHEGjpvKQ/xucLfkKhMaNQgxMTAdhnE2gWSrj3FJCvsaUW2TQ
	 7V8S3ZKd//CdQHA6EyBpArW/jIzgpcPk7FvXN1CLL/A7vdX1jvi+95tEcocssGP3P1tEy
	 s3sJWz7O4iWoPh954QFtYANKWCZVAczFrLqTmhCHL4sB7Y/9FTDddE1NU1ky6w724T0r5
	 hLlQA5I/MJzsBW/QzW8NpLaPRZoyXmPAwgkxpPONuyC80JCM7jwNbSTpTN4XCtkddZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124096;
	bh=up7nHyJzYg9aZCLFZ8cVRcz8NdJpaEX8WL3Q+Sb5b9w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BcDYbPBlu3odepOBPKIC1rsaZjQfKTLwQXhifG8mAZK3VvCQL5H+Mq37LA/6R3/yV
	 KJZzjWNZoaowG7JPo51t/D9j/P2BmGQcoR0OFxQBOiJqZg8dyfUP1nXYS2t3BxXw6i
	 jvfDC1hH0pkm+nZhDGvo0dd7QQwM1spZ3VjzxyxvS4KNZNKCIh3qXaXxTaF4NepJeT
	 T7Bqw4dVNVfMpVzpWfMcGPLlUX46vE8MddOk3iCmXa56+aI1f1/g8Sf+/1zcVM3iE6
	 qU8q7uC4zHXzgBl8r5JmWntYuB5waSlZALUGZc6Qq/OpuDEMGwXBLkvG7HhJphO4I3
	 k3fsEPsb7fKiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA4D1406FB;
	Thu, 24 Dec 2026 14:54:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C14382A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6B06406FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GfW4X3NZKwH8 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BFB0A40674
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BFB0A40674
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:54:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A193B4E41A91;
 Thu, 24 Dec 2026 14:54:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 709145FB45;
 Thu, 24 Dec 2026 14:54:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7A834102F1ED1; Thu, 24 Dec 2026 15:54:51 +0100 (CET)
Date: Thu, 24 Dec 2026 15:54:50 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org, Jagan Teki <jagan@amarulasolutions.com>
Message-ID: <ay0yLASoqJWiQeHt@windsurf>
References: <20261223181949.3763170-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223181949.3763170-1-geomatsi@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/2] orangepi: bsp updates, part 1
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:19:18PM +0300, Sergey Matyukevich wrote:

> Sergey Matyukevich (2):
>   configs/orangepi_zero2w: update bsp versions
>   configs/orangepi_zeroplus2: update bsp versions

Both applied, thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
