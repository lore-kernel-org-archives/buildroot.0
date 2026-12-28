Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A00606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=daDnKcIL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73DB380B0D;
	Mon, 28 Dec 2026 09:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wLlIp5qFZcR5; Mon, 28 Dec 2026 09:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A9D280AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450483;
	b=O+s4n6pjVix2+Ula0xaDdJZKl85+WvlMYOIsDdNCon48Efla6WekTpVK8e4yCF6YpD8c
	 1vcM6KvttEGAEr3aoZfMZpBNsdv2adG52jZKG4FVWqUyn/ufs2CZGZv2NrG3i1Gkq8AcW
	 HKJjGfh7E2oV4/FQya55xmXuucDLudsEDQOdtHgL3V+AcXZ7vZaUShHFRWwfvqHJxJC6r
	 r2DhS1+Ihv+SYbrZ27G7U0w90RIwPUP/ZJjckEVzWv1ZehJVlDCKbA+8TjXHLnopOZgnu
	 RZHKw7dWvagTp34ZD9xJrSWHBjkRC9h/C7E2XJF+zRld6FZe4uAFTda6RIpOvDNFw9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hkBNuZrWu3rS2jOJFOJ0jqO0JbUx37Z+6wXTuTECqGE=;
	b=RUM4DDaaye3LzrBSwAWYuHXz6bhXzya5/I+7W7SJ+INOOpd35hXjBUKmEva4FdDjA9IC
	 7E17R/R+bZZZF+NWvD8dZLwx7+Pphb4Ra05eBK5ZLD5XYD3HLQBQwZ4/zeAyc00hevCfv
	 PGeZ8TjqXHhyMdBsSPlT2O2N9y24RSZ52aFu8xV4py4kiVkk7pYQfskMztaHa2z2aP2YA
	 S3xYNM+oJ/exxXbVZNb+KyVhgpzKmypBSz3kSkCPRjV3rqo5JyrDf+6KWAsjpPWnfcAhu
	 jcE507AmK9tTm9ooNvZcISEBnMi9mUfQsIjrfO1xEMRHJfvia9HPws0cP3KJPInk5Hw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450483;
	bh=hkBNuZrWu3rS2jOJFOJ0jqO0JbUx37Z+6wXTuTECqGE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=daDnKcIL5O0mg/hiKW/G2Q2t9r5vCE51S8XTxbRzexCfO1TWEdzzSgI63rdCFdIBL
	 BEGIvAyTNZfDk9kluof4MSRwyAHivqjZ4mxTsFMHrX+z8ZOX9bX/IQhjB///yLnrDZ
	 gihBs2KK3XgMaA0om0rYPBti/H1OLUnYrY3nwNkyw33mqM700cqpz9qH24WGcCZG5q
	 e6VUaucDc+xUbJ4y5fc4G4+BHYELltdm5ReKiq1KZHsOC91qnMGkDKo0EGi6dVbD2T
	 KN6rxdhcwySIrxk8FEpAX7w28N5p9BDyEzq7zWbjNEyJniEtVa+I3Zlj7wu+VeN28I
	 b9u6rMSKnqyaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A9D280AE7;
	Mon, 28 Dec 2026 09:34:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 966D63D9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7B818400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HFH-Jt9Zbo8z for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 98C364008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 98C364008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:34:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 062401A1C76;
 Mon, 28 Dec 2026 09:34:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C67BE60776;
 Mon, 28 Dec 2026 09:34:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 326A811550051; Mon, 28 Dec 2026 10:34:36 +0100 (CET)
Date: Mon, 28 Dec 2026 10:34:36 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <azItFBxzQy2tXcKS@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-10-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-10-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/10] package/mpg123: disable the audio
 buffer without an MMU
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

On Fri, Dec 25, 2026 at 04:36:04PM +0100, Giulio Benetti wrote:
> The configure check for fork() only controls network support. On RISC-V
> without an MMU, mpg123 still enables the audio buffer, which calls
> fork() in src/libout123/buffer.c.
> 
> Pass --disable-buffer on targets without an MMU.

This clearly calls for fixing the configure.ac script, especially if
there's already a configure check for fork() for another feature.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
