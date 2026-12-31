Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFCB606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iriXHHdQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6380C4064E;
	Thu, 31 Dec 2026 11:10:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqn57--WJzGQ; Thu, 31 Dec 2026 11:10:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C2704062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715435;
	b=Y7mLzt5nUMyn4MPfC398l8VyanAEFpLMLRM2FhZ1HcbKw7bKQpR52PQyrYpG2W8o49Mm
	 U5/PbHDKOsXnN8I5uvetyIvbC6fP6v21gtZgp/6WR6DnV3m8iZ+5SsbIkhqmvxYK/KlHu
	 qFoBZJ+OUJFX2X2H9sL/Eu4FsV0fA612KHY6V9T7+7SQKrctgjVWvvdW1eUI9Uh69WW71
	 NxjJNtBlKf8TCcSAaFAayKWaFIw196C75JKl3ypEl0h5GEqI4hJWv66p3/WEfnjYH5iaU
	 JYWgaZsp9c8elj3zWXKRbsL+WKfUuQ9DSkaKpg4IcxLsrwz++LAPo2yHFBssGwplFLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SJqWCzfOQ5BKG0e2MqqhzExHdgFTL+SMhJLX/iB7vq4=;
	b=kU+L3SJK7sx/SgEaY0q3tViUsxdl9TC3gPe6EapboevyRoE7M32oXcWFXQ8L4T86tYll
	 zGP2PRxvdpANX551ScSiDK6vpuaPND0vZeNtnTXXJxM8JabiBy00lWgH14ioORzipNY8G
	 gdfQtwAzY1dFYuxtYQQ59QVGlml7Zdk9RlsASRROeIAFTXf2k0FSKiLpFZiHtlrWmFWbj
	 BE0EALw450A16rpdhkJsb8oKCBApiVYlZHKZi/pimCzTmfk/B3PXKpzoUWCtWb4ax/37O
	 TYAFH6b28Lc81/pXMTjP86nwTDXRnETkFim3hBl/iso2sKFk8wq5L3HigIIZAf+y4GQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798715435;
	bh=SJqWCzfOQ5BKG0e2MqqhzExHdgFTL+SMhJLX/iB7vq4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iriXHHdQBqz8Spc134/jOdWHn3yVwRIQfh475IqdkYeal/Ylw6MFLXTi6oBY3FYxo
	 pZMUx5o/EzLBeNMv3/14PXbCcJgZShfHwThTtNjfK5F1ymPinbu3SkmFUqZDP6Bh36
	 rsgrZfWbNZj6NFXPkaY91jIb1I4298B91DCuBjDjFTqXVo3/MOB6FlQ4gsB3tpThBS
	 M+yH+hH0kNqjRLWxaDgrERoqkpR2FoJoCTZngR7nnzvEuRhNLZiSJ4xSmlfG1hxxXi
	 oWUezQcqxvH9lOOiUEu/wn1xcl9/IdiZ166vKTMhGUNfshiqz6q7t2H6CwRo5tni4r
	 GYWLCjYTtTkxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C2704062C;
	Thu, 31 Dec 2026 11:10:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 17E4B3F3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:10:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 096D54062C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r3bjOoYSNryG for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8804A4059B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8804A4059B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:10:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E87E14E401FD;
 Thu, 31 Dec 2026 11:10:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AE81E5FB45;
 Thu, 31 Dec 2026 11:10:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6B13611550051; Thu, 31 Dec 2026 12:10:26 +0100 (CET)
Date: Thu, 31 Dec 2026 12:10:25 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Arnout Vandecappelle <arnout@rnout.be>
Message-ID: <azY4HXEuyoWRPdN5@windsurf>
References: <20261231104814.2749024-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231104814.2749024-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] docs/website/news.html: fix the new LTS
 entries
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

On Thu, Dec 31, 2026 at 11:48:14AM +0100, Angelo Compagnucci wrote:
> The entries added by these two commits have the wrong markup:
> 
>   591ef2f096 ("Update news.html and download.html for 2026.08.3")
>   23867c4113 ("Update news.html and download.html for 2025.02.21")
> 
> They use the markup of the old website: glyphicon icons, which no
> longer exist, and a panel without the card classes. On the page
> they show with no box and an empty badge.
> 
> One of them also has the "timeline" class, which is the class of the
> list and not of its items.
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
