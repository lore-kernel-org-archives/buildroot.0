Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89DC606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CBJ0+yLb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 810E48087B;
	Sun, 27 Dec 2026 20:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kE-0gmUXXbWE; Sun, 27 Dec 2026 20:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE98F80851
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404576;
	b=pI1TQGeuUUZCF8i/RO3UyGbrVNDXzSw58LpZka+kBGcDEl9WEHdHUR3JAYG1zSh6/tNe
	 kCuFzTh1NLa/YNvdl5MsI+fpAoV3kmJBmTblrB+FrcCJgAiZ7xXCwRIfUfwwyzhl6iR0a
	 IP1KEoJ/NEJpp567zEPJB+zGHhQ9CzcDVLv6Q+ISU++7OfDLjS88t75pqCIWpbIpFe7z1
	 xfTwOxf7BI9Tv+exTdntG8Ve2/1/aptfQulIlLv880W/Jnw+38Bri4oFy3Kj5TSUC8YkW
	 XQC//T3yAmoQBEdLaEeyufXwfrekdK9rY60MWdyp+PK/bS4C1vWd54eJ5qrH8SSsX0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404576;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iLRuqxZUXgLoJ8cSI9tfKRGCMzl29wwVba9WHXHuVWM=;
	b=m+b1IeKLh0/tWEtzOOinukiJl/TgJlN2m3dkRlaGlt/AuVbilE+s7dF1cldn2J+8HdHg
	 yDwa3+twBwCy2vEPfhvpPMaKY89xgTKZYiwXOrL2+V33V9g1ACsz8RqihjKHtOrfMsB7o
	 5d8kLIFvdMNNsUcfwWwIlz7VqOoPdszQ4YYWFUb4kaUEych4qUOuKEPh0xxbImKXdH1X1
	 QTysd4VwD5k7Aq8DeEffQB4wKiXpb/TrMEJPXxmJioMbl/9OWmNfoTBuOR0R5tWyxPEKS
	 WVqd3en8F41lGQn5AHNidyn4qPVDI2nC5Ylh0NRPFwOBeB/CkkQ041YeIawvavRs9BQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404576;
	bh=iLRuqxZUXgLoJ8cSI9tfKRGCMzl29wwVba9WHXHuVWM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CBJ0+yLbqjmCrdDCcOS2SwRhKevw1MKY8uoQ70iLWSUxrTe4LMOUHYWYO5DxW9A79
	 sBWARaAlij4NRix9tVQU6fjd8kBT7fRv8QVziQ0ARTubJESa2V6xPUXZkcfH2+/AuC
	 uI8PKXz8K5CyW3qffJjyr1h+8nk59DWR3UMD8vbl5GlE2ro2WqiMjgqW2q42HGmTag
	 8NLL7iXtsjlVcXsOoCpLk9i7N4o3qR/UiyF9o3sKI0UJ+zQaXInLS5JM10lFsXMTsU
	 wDUjLC+a2D1anHwo9FOTEB84SBBmRnBC42GePXl9jfX+2SNJrSoxW9NN90kSqpks1k
	 mq9uAvkIIi/BA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE98F80851;
	Sun, 27 Dec 2026 20:49:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A79052A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:49:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 991AD40581
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:49:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJo4vDfsikuL for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:49:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5B00840580
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5B00840580
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:49:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A45D0C12D4B;
 Sun, 27 Dec 2026 20:49:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A0ADA604C9;
 Sun, 27 Dec 2026 20:49:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3FEAB11550051; Sun, 27 Dec 2026 21:49:29 +0100 (CET)
Date: Sun, 27 Dec 2026 21:49:29 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azF5v1dRDn8VcJFK@windsurf>
References: <20261209214300.3306579-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214300.3306579-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libdill: fix shared library build
 on i386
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

On Wed, Dec 09, 2026 at 10:42:59PM +0100, Giulio Benetti wrote:
> On i386, dill_setjmp() loads the absolute address of a label, which
> needs a text relocation in position independent code, so linking the
> shared library fails with:
> 
> ld: .libs/libdill_la-cr.o: warning: relocation in read-only section `.text'
> ld: read-only segment has dynamic relocations
> 
> Add a patch computing the address relative to the program counter.
> 
> There is no newer upstream commit.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a0c/a0c288acaf5d19c52e3cbb340cda67769a4c25f3
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Needs a Fixes: tag pointing to the commit introducing the
issue. Perhaps the commit introducing libdill?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
