Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17651606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f6fzhOMd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFA05406BF;
	Fri,  1 Jan 2027 23:06:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4wPLCpR9yvSt; Fri,  1 Jan 2027 23:06:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F3F85406C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844772;
	b=rjwfOvyz91yklUwbRMfwbojaOrvILVAHahernsW4FiycnxRY8jupOHXLApP7eExx97Og
	 G5WPpJMqgFf+igv9GAVmNJpOy1CmZP028aF1HGhVPn6O19WnUELMEHO7cw4J/1lL6cBwC
	 XVAaw83q7g6vEY/rt45euykBrr40bo9vs9tnGnjE7E0fGYhE2NyYQvfHR4PSthUsaNQR4
	 7Zvely9Zch5paeD93RQICJA0pjhHKMeiHURIJAknUDB4LQhl6nYmTqEd0+WMq2PEgeh/H
	 WsARyrQ5VqyaqrwsGaM0m/ZSWYpnalEfVhaualtMH0WpJQDVLR/PRUDXlCt3WASFyGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IsXv23hWLURVvMRJFO0R/hc17B7cMCYMZuNRKZxYTbQ=;
	b=hiz4LSfbAhRtH+aF8lxtoZ3m7jD7vmO+tK4XWBI0vlp2x5g7QRX9pqFvbjB2Nvjoz9kg
	 zhe5S3sd5TJxql9bNIo1VpyU2pKe3+Li8gh4mLDgvwbPrJfXMgJmqpLM+g6vI2NbxgS6W
	 por8YCZJnVVqODj46mfbd6giRPWYVc6qYoVrm+008IlhBESpo8rOMxp44EKaZhd9QTdj6
	 cWrlPxzzNZCapEUYoKgI+slOzKE5rbFCZITjoWiZuloL68CipGmGIZT34utHHv+2UtbJq
	 5lsPoAtUHtGpWRAjDR2SHmNPlLVyLW3K6FDFlVjndw89dVViQbt1ZWzCerCDTCpw2xA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844772;
	bh=IsXv23hWLURVvMRJFO0R/hc17B7cMCYMZuNRKZxYTbQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=f6fzhOMdtV1uNfyS/oO+M0GZU01T4ZSbZM2zO91arzLST7zn8arZTbFf8pygZQeKw
	 SP/9jlcqLzZfLLoo81TyUy6oZMj4gvvrWBWfD90cAX2DcN68GiEz0VVUTv+dTCKJCa
	 8u2ItlPuM7kTFLWdSA+FslYgyUgyPsOjbDvhPUuJny1JrXTjJW4TzgaCqL8tkAfB7p
	 UmqcykbPY4h40pgXpsShUsuxgb/P/qruauLufXa9eQkS11/fswA+wlnW/Ljdqd8jCO
	 OreE5rZp9Fie7v5qGKVG/7ZfVBPKuah8pCnChScfDykneENvJ89mlS0shOvwupA0Hr
	 VOswJ0ldhzrwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3F85406C4;
	Fri,  1 Jan 2027 23:06:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58B2AD5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:06:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E76E60635
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:06:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mnj2FR3qjuTw for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5407E6061F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5407E6061F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:06:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 67BF3C6344C;
 Fri,  1 Jan 2027 23:06:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 66D0B608D0;
 Fri,  1 Jan 2027 23:06:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 454611155006C; Sat, 02 Jan 2027 00:06:05 +0100 (CET)
Date: Sat, 2 Jan 2027 00:06:04 +0100
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: buildroot@buildroot.org, Andreas Ziegler <br025@umbiko.net>
Message-ID: <azgxWJTM6NOD_ZyU@windsurf>
References: <20261125090424.4176559-1-alexander.sverdlin@gmail.com>
 <20261125090424.4176559-2-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125090424.4176559-2-alexander.sverdlin@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v4 2/2] DEVELOPERS: Alexander Sverdlin and
 Andreas Ziegler take care of syslinux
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

On Wed, Nov 25, 2026 at 10:04:10AM +0100, Alexander Sverdlin wrote:
> Let Alexander Sverdlin and Andreas Ziegler take care of syslinux.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>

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
