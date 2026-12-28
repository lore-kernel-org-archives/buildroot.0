Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7681606A683
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d2x3hahN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C35ED80B0D;
	Mon, 28 Dec 2026 09:36:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sW9r_o7oQNDz; Mon, 28 Dec 2026 09:36:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EEF7F8085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450616;
	b=Jh/0pAX8GV+9B8HLHI0dHECw21TrFGaWIP0iQwPRPsmuYTi5T4lCVdR5Dq69mWtw2tNv
	 aK7/JlKDK5C8+qE2ksNklXMueYCvrswh70RaXHD3/6Hl5Z5XA6tHLEVcyTSjgxlh1l420
	 naOXbwjg2FxcUER6WpwpYLLt9tYP5TO0UAAv20ASTwmaVBCNPRAj5vHX3GjgD1yY7jLUK
	 g4MGycA8QEgxWB1UP3UFJ6WqxT6cg3fYqfmb/oaUQoS9nMGLmDuuAtlp2vh3YZdmUqQVs
	 px9ASu9GWCYJ9XOeYznwoEh2NGj8f3VBtUDzTfLf5uWayQmR2s+MSpyJn2L75soYGew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=p3oq/0uFovj3cAMFQra7ewVkJhbQdUyB1SOp07Tsi8A=;
	b=gtHQHhkmuidupWqfVPgeSgHrgffwkp6OuxUG42KL1RqW/EVpnQYOn1MBJ9pAKDWRtDkI
	 3oQhQTQ3rmozjtROe0wr/loyvQyLAzQP886Bm1kQR0578LC9kOhMbSLBuIKvyDHN5LP+Z
	 yyPRpJ1hPVfZa75tn0d7U9WcGfpvvCRM8yad7pIrKhGaklVm96tyrFg3vuIUDqnbcFk/H
	 SWbdV3D7YrY2H/ROA8TrEFtmSdT4tjnIuPoOhnc+ftgO/goZGWYVv0ulC1TjQViYRTEMK
	 S6ZWf+4nCm3uYMjZGhWUrjoyj0ajNst+2XKOEVLECWE2EJqi5tUjG+6RdtltrsI8cNQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450616;
	bh=p3oq/0uFovj3cAMFQra7ewVkJhbQdUyB1SOp07Tsi8A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=d2x3hahNp2rziWhUZ9fW5GjX1+TBOht52D6JrowmWXJrs4oNjx26UqY1LImR6MNDv
	 8ECo3nVgYlYDXQZNKEAs+mzHlw+kMJXyEEWZkH8aFfQJ4vOr2SsmXp/I+mZwl6+sDS
	 FcNMgCrudi6QveHckv2O/QDAciflZw7twj2MA3iFhqV34dRodxxHrYDRuYq/K9+W0H
	 ZTfaw6Js6snNDFvJLJfI8nA1ntwbO4hyEoj4HVUz44ucOYNgUN64xT24EXnuGJDD2L
	 bjDTVljAUsn0HNgWAGbE8+gDaJ9328MNwVeqqv5krWIgFL5M5aD1iPsflgM4f1iPHU
	 CNdOSGhKm1kLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEF7F8085A;
	Mon, 28 Dec 2026 09:36:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6567049E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4B4B58085A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1D9_Jm5Y31y3 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:36:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6FF4980857
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6FF4980857
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1A55D4E41AFF
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CD83D60776;
 Mon, 28 Dec 2026 09:36:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A0B5411550051; Mon, 28 Dec 2026 10:36:49 +0100 (CET)
Date: Mon, 28 Dec 2026 10:36:48 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Jun Yan <jerrysteve1101@gmail.com>
Message-ID: <azItrDJlqKfUPQjs@windsurf>
References: <20261227140058.1143358-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227140058.1143358-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: fix build with GCC 15
 and -Og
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

On Sun, Dec 27, 2026 at 03:00:58PM +0100, Yegor Yefremov via buildroot wrote:
> Add a patch, submitted to yyjson, for the bundled yyjson copy: GCC
> 15 at -Og reports outputs of ptr_next_token() as maybe uninitialized,
> which fastfetch's -Werror=uninitialized turns into an error.
> 
> Fixes:
> https://autobuild.buildroot.org/results/e49db836b162e08f7f25d193f21286137262c1a2
> 
> Fixes: 2c25aaddc4301462a0920efd55f3f83bad202d19 ("package/fastfetch: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
