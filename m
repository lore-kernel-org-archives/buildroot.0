Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BF7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q7nLfKl0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4802080ADA;
	Sat, 26 Dec 2026 21:42:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kLa5X9m9OOqf; Sat, 26 Dec 2026 21:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 600BC80A89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321368;
	b=kWiOvi6niWUHK20jqQtK9h5O0Gm53I479kKMbW6/02q8uceNT+06L1Ce8/rF0esgtX7w
	 XyQ1ba9+IV6x8nsGem0O+mlh1S9Vyrix3Lz4wbpzgslO3YrrFkrL1JGzEPtiSHEfJhT0u
	 YQAG9bTYfLubZ1WFGXjhiIVO1daf4aCF/L6sQSJ5rvEmmSoldGZuXXap62pqwQdr0ACdm
	 slwe5ph2hagcxDLrJxq7KwNr3bJ1X+MAkj+klnwcs+YiMHwlu4tiOTygSyTlYg+Yf5bon
	 i1BfJ0VaRCInchm3i8q7gImsbqdI2qzWwfLZ8JCQqLCP+13TH47+HhRL57onZt+duqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0DEm0BAE584yp9P8gF9HWNQzkqorjYptuk54XHUY/Vo=;
	b=iMGOuzbklPJoAe5O1J5Vg0/sQ1e43+HjBkCXgf3vZJumInnchknHSbNOpWrqkA9T/icC
	 RXRG53Q6Vdl889e7i0VYlbeLfBQigMGFuh0z7Q6ciy2spTZbt/hME6S5Zrdf/O99VA1nA
	 Y3cHdd6TK7Dc/8dM9wOGaVgDrv+LA1P5hkkqJhfPNKalNTHULktnmdzCk4K8Uw8REbi3W
	 zwIxxZnme6efcHaJSfitIAedLQlH5RJZFuiux89pOkeA5xMnsh17rgy8hUX70qINKtd+Q
	 GJJuuRf31MOoGRROk2fgBe2kMjZzdFJ2W0uWB92539Opus4+6oIeiiFZR5STxZJ1j9g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321368;
	bh=0DEm0BAE584yp9P8gF9HWNQzkqorjYptuk54XHUY/Vo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Q7nLfKl0h8gAr8VB3YnOri/gS08l8JZS8qqIuizGc3OgwtbIDLnF3VcWGf10QOB5X
	 2S/Nsu8BYuM9NAT1EMmniB+qxMSxvJDa3a3KIoaxgjX15NmsnGE+ufUjAswyD+AVn4
	 kEd14SDDrV+F95SWnp9ifseqTvzb6IQ2Fo+wkDNLDJKzgVHWKtifOG2qBmb4TglTbb
	 SwkPv4MHnvClGIJDf/NQ2E1Z/wpqyQNmcHPCH2WtrE7gLXMcZG7H/7LCdtvcRhuc0c
	 jrcoSOngjhmDRWHgM56CL7R4jTHuj5udnE9co1hnInMo9COI8vrJ0QZT6OMVojUzzA
	 gcmTu5AzcGTHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 600BC80A89;
	Sat, 26 Dec 2026 21:42:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC7182A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:42:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C21324008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c47TzKseodWW for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:42:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8CAF440068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8CAF440068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:42:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id BC2CCC072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:42:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A641C608A6;
 Sat, 26 Dec 2026 21:42:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9BCFE11550051; Sat, 26 Dec 2026 22:42:42 +0100 (CET)
Date: Sat, 26 Dec 2026 22:42:42 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julian Scheel <julian@jusst.de>
Message-ID: <azA0zeAKWzAwpah_@windsurf>
References: <20261027210314.2194629-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261027210314.2194629-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/cryptopp: download from GitHub
 releases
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

On Tue, Oct 27, 2026 at 10:03:14PM +0100, Yegor Yefremov via buildroot wrote:
> cryptopp.com has been unreachable for about two weeks, so the download
> fails:
> 
> Connecting to cryptopp.com (cryptopp.com)|93.127.197.30|:443... failed: Connection timed out.
> Connecting to cryptopp.com (cryptopp.com)|2a02:4780:10:23e8::1|:443... failed: Network is unreachable.
> 
> The same cryptopp890.zip is attached to the upstream GitHub release
> (same sha512 as in our hash file), so download it from there.
> 
> This is not caused by a Buildroot commit: the package has downloaded
> from cryptopp.com since it was added, and all maintenance branches use
> the same version and URL, so this should be backported to all of them.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a50d355d113cb177dd21d71755bdf29732e58d7d
> 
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
