Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9241B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=arzFFaxI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E30540659;
	Fri, 25 Dec 2026 23:17:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkdGvlZikwhv; Fri, 25 Dec 2026 23:17:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 69C4040662
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240630;
	b=kx3T1AK6tRR5cDWv1D8irmuj/OQaa/ygf8VhHAYT3TKVb4kFW0jkAdkSJ1FdLHYUFiOg
	 3UFea5lV3AIxrT/sy3kjxhtyuXyJq6lT5Y9Ilc2roBHsUF82262zOjBr3InEjbEKkU+9i
	 zi3r/ZdL67geVELY0eTeMqhLniab+D52d7XpOC3dKYswOnToiVTncKkHcl9Ftb/WYL3UZ
	 NcTKGEzStEPjwubzuKNEKyzNmosZrAAor7QEpiU872Y3LCIuGX0bWPQzuk6HNl49258hZ
	 /jdc70J1/juehTxqGxvuQND3e/v2UMRqNo00IyLRiqEw31vhm5IompDgJk0Xs1lrFhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8JEYAf6L9ebci6iaAN17xfSnbMxKO4U984VcLSRJ2hU=;
	b=SYUHXs65Ob+XKOKZI5klOxxiBWpHh77DK8YF5+z8V+JLbjYmK/do2ycfZN1AkKItSlP/
	 8zYlluK9qW0JPXdy7j4kFwHDpvZcHKwfdGzWVRdEubvZk3ziP+UMr6NstH3+wrZ8xfa15
	 CtHeF6pGMAeNxXxS72bmplTsMj4/eX7XRTzQ8gkgFC7zsmMpzU7JtEu3mR/NYhbOi32Ai
	 qNqfZQdNrp5bEGUZdHsa0YcCzc3HiZTemD5ZMPhjB5oLLWknpPqadlhTvnQn785mhVWo9
	 jGjPvi/pHl1p+i7uJoRcODew5k1uSQtuzucmw2w3Z3lxOOcMvBMEHFVECA9fR4rDOAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240630;
	bh=8JEYAf6L9ebci6iaAN17xfSnbMxKO4U984VcLSRJ2hU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=arzFFaxIvv2SNig0t0lrQF5XKYjItIjxK151OQMHYvT2fX0Omx6QfO5CEhwSH+KXt
	 J2OQ5SCdxs1qauKk63teEO8pzyYpN3eCJezN59ymyTIXB//yahXhAxE5sJAIV7e22q
	 FsNaDOQSffGJwcWqNPcbscrXtIyHYlJOXNBhsYEIny+Og4frEAntnuyiqqetiCRWOT
	 fPi8QapTZQW2wc3cx3+iJJHTPGW8YlQM5wVamct/gBI/O/FvspttHH25G7+53ifR97
	 rqUDk7+BYgc5tBMYkeLkW3MMRWgxKrqHUiiO9xUNnIyJiBEFZNJ2eSeotLyxXOrfne
	 fG/twvXRobPag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69C4040662;
	Fri, 25 Dec 2026 23:17:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73EB6266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:17:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6594260652
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:17:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEjuvOf6SlS4 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8BDF16064D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8BDF16064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:17:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C06DCC0D63B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:17:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BCD9B602EC;
 Fri, 25 Dec 2026 23:17:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A3DB51155006C; Sat, 26 Dec 2026 00:17:05 +0100 (CET)
Date: Sat, 26 Dec 2026 00:17:04 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay75agyr7sgNIV8U@windsurf>
References: <20261127110550.16853-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127110550.16853-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] docs/website/news.html: fix the markup
 of the LTS entries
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

On Fri, Nov 27, 2026 at 12:05:49PM +0100, Angelo Compagnucci wrote:
> The entries added by these two commits have the wrong markup:
> 
>   30e5a7f2f7 ("Update news.html and download.html for 2026.08.2")
>   ec7e6b7d17 ("Update news.html and download.html for 2025.02.20")
> 
> They use the markup of the old website: glyphicon icons, which no
> longer exist, and a panel without the card classes. On the page
> they show with no box and an empty badge.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Series applied to master, thanks!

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
