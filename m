Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DD2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eaWZiqpw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D37640604;
	Fri, 25 Dec 2026 14:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ld5EcsoemlTG; Fri, 25 Dec 2026 14:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E2FAD40613
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209583;
	b=TRpSjF3gOAcrB/7fFF2OpixX+s4I+GmWIxppmNLEYyyz4J9TgYu7dIxkIPliweZw876G
	 QVkTcitJrfxxkUPbx6DudMxjhz9DxVk8dAIjILYd8QIavYcA1+/6aFLnI891g6EFd9oDy
	 vBXnWMiXD6VjNos+BQ7X/c3qiuymO/UuaUGGaRvXBEy3867CMcSfb1NX+ADrhcKSP2T0R
	 Uakh2frPuq/hCla3/dNf8r5oWheOt5fz07VdcRHs7Zq6l+VMcktGwgVdn69Y4qhbx/QHm
	 ua9Ebm2bbnXNeCcG0HqUmdhE+stXJGTCw9R7Z03OtEd3+eFMWeTJQ7jKC4dPOVVC/5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gAnioeIL1Jjm8tAwT5ijh7SM3WNgRJ2olZiBxp7nFUU=;
	b=q/RqPbczSn4PGmgXHUUMCXlTeYj1mBkz5Dlhr/qegzMj50VFfz27A125nlf9n1C7RosP
	 00yetvWjumpI4KAbx4OQh49n0F9rtMfKN4NrKTxPtRMmdOHCFJUp50SGUyLRrXDQes4nN
	 fuIjKrVcpjnQYXituGY+QLZVWh63zfqG7KMIKxTY25nfgqBB/ZL9G9yfLK6rVqNPcLD8c
	 heZRTgMv75iN8kQtpBXJxnGlPGFz8m98WIo/2KkQ1b5S1vERNxRXqc1BQL0PtxvZp37S6
	 OeBdPv7Muhm4d9p/f8gcsRXqD7jdHWnovJXf3XOBs0KArSNPWv5tl1ZC7DKBabONnFw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209583;
	bh=gAnioeIL1Jjm8tAwT5ijh7SM3WNgRJ2olZiBxp7nFUU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eaWZiqpwfvUX58NGUXNWXDz3DXxoQ49tZvRMxjW8P0rNf4IzuJGaPsTNofPCQPeJO
	 ryZKw2ce1Qer2xJIEFYpQXB/sJ8Y+CsVRvkqrCSo/CcMNMqnNTg8QxhvydxeOHUHiX
	 OdOFw9KX2uQf658gnweDW4KuJ4L6YCAALgqVAlmdc2JTU/fzlFu0PL6w8oG6YRMaKr
	 u4WyYUdfb5mwGZgpPeUDUOOI6bqsZYyO8K190R67olnigIxt/hDaLCYWxMpcvwf4Ox
	 fOHS/I8TSYlN/9MRzmAOH9/zkMRJ7q6ZxWilEfQiavKFOhVIY/iCrE3DP1nqnRskzI
	 OsGeUV9QDm4Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2FAD40613;
	Fri, 25 Dec 2026 14:39:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0061F266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F173E400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5HKRIp_tRxrb for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 14D3C40079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14D3C40079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:39:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A8342C0D634
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:39:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7E49D602EC;
 Fri, 25 Dec 2026 14:39:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9430111550051; Fri, 25 Dec 2026 15:39:34 +0100 (CET)
Date: Fri, 25 Dec 2026 15:39:34 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <ay6AFtX5KXHxqxps@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <f99405048e2d4b985a64dd91ec02f4c8ad1b0331.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f99405048e2d4b985a64dd91ec02f4c8ad1b0331.1797161636.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/4] package/rtl8821au: conflict with
 rtl8812au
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

On Sun, Dec 13, 2026 at 03:10:44PM +0100, Giulio Benetti wrote:
> Since commit 19714b0842 (package/rtl8812au-aircrack-ng: rename to
> rtl8812au and switch upstream), rtl8812au builds a module named
> 8812au, like rtl8821au. Both packages install it as
> /lib/modules/<version>/updates/8812au.ko, so when both are enabled,
> the last one installed silently overwrites the other one. Both
> modules also support 27 of the same USB devices.
> 
> Make rtl8821au depend on rtl8812au not being enabled. rtl8812au is
> selected by the legacy option of rtl8812au-aircrack-ng, so it can't
> depend on rtl8821au not being enabled.
> 
> Fixes: 19714b0842 ("package/rtl8812au-aircrack-ng: rename to rtl8812au and switch upstream")
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I've applied, but then why do we keep both packages?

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
