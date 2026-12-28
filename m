Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C67B606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mntkz3h3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BE2E404EF;
	Mon, 28 Dec 2026 15:46:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qJNXT39PFL23; Mon, 28 Dec 2026 15:46:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 81E96404A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472810;
	b=nI1or7eP9HiYeMbqxaS5RhWL+jC2Ml5HbMqOp8euWQj/Z+YLlYS5vCZvALNUz95zQ/0Y
	 OkPlRg7t8Pvu9JppLEyIbqS82IpALq4w1FchpMniH/bmPKwRjSKEHCzwXG8FHkIcf2iu5
	 0V0rgFS04ftx0hDkoLwepHutyVjUPW2HIal0q1SOPQVhP9n61QiGnpKP2xzYnMTYVR0RB
	 SIf1SrhgW6WTpVSYN2XrwiN7ozAmHaIDcoQFJ4eRSaUnddiuyyPPpBdoOAUBMXMHUdQ2I
	 zfaCeW2oG3/I6B3vXQKTGodiVqK+usLaNVZj4NxW5TzctanOCDSDpt5uYJukRoQCekg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=l2TZMvhi1xancPE9sedXSPXfW3kuZRCbfUZjwco9ivA=;
	b=c45EQXLMmBrYl3HurWOATRd3iOGjxE24/Ri9Dy0IZ0YbHk4BVYvVl2iHqFH6ykEvD/Nw
	 h3LP25ZeIFLYW/jL9YoYcD7Z+Ny2hAgTDk3P7Si2bDtTGpzCiNj2b+CzY6b3QD17adFG0
	 gOaovfNgnUmyXEzVcv0P5wGJzsBbjZ5c8RAnvVFGb4jvLunFtUaKGHvnltnjgIF4gNAu/
	 Qy+Puu0bW9zwagUxlFxXKKTdd26ijgmGQ/gTUyflnBEAnqap7b5rH3gVGAGGgveTftLbU
	 2G8CBex/kUMYEXnqPL0w5cqVqfrNY1TJbrdnw4ZgsA3uh5khihddjxV6WIjNQ66kidA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472810;
	bh=l2TZMvhi1xancPE9sedXSPXfW3kuZRCbfUZjwco9ivA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mntkz3h3INlw++B80fKesThlnutdsVLpIZq0PsN7ct4GgN4EepURiA5MxVNLRWEPK
	 nSlL4aBlzJYgQnVYRggmNimf3LdedMLBOa6jCG6qzynxelUBEa0czd8Iu12aOrBOJH
	 F5dKt1xvqMAoxyS50PP3dosn5rntpYH7u80rM9pODUXtdwLPg7iQQ3HNMexwKWs+/s
	 puIzvOROIHgLlnkqJ3cDm8NAY4PtUnWgoZorovkX8bnfjLGNqkOr68Y/8IJgBTx1EA
	 sDJWgY6gNIINiF6kpoWoYzs0sjsNSiCbPOy2IM47dZX/0ooN56xg/aF+74hzGDJKFI
	 +T/cx5b8/RfCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81E96404A2;
	Mon, 28 Dec 2026 15:46:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 159A243
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 07206807D8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wqSVTGLXqt6 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:46:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 084EF807A6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 084EF807A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9B71FC12D64
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:46:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B5272608A6;
 Mon, 28 Dec 2026 15:46:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 001A21155006C; Mon, 28 Dec 2026 16:46:43 +0100 (CET)
Date: Mon, 28 Dec 2026 16:46:43 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azKEYIVL6AeyeArd@windsurf>
References: <b38dc082fc8d04db0d0503dabcfb332a4eab0b0f.1798468890.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b38dc082fc8d04db0d0503dabcfb332a4eab0b0f.1798468890.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: remove Grzegorz Blach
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

On Mon, Dec 28, 2026 at 03:41:16PM +0100, Giulio Benetti wrote:
> Mail to grzegorz@blach.pl bounces. When contacted at a newer address,
> Grzegorz asked to be removed.
> 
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
