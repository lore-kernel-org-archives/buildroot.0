Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEA6606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pTzQHhSP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FD0A8084D;
	Sun, 27 Dec 2026 20:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8XgyXKueiuLu; Sun, 27 Dec 2026 20:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1CE248085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404227;
	b=iVpJaR9W7dd2GSQShOH0ws4i5Yp7ijvLQLE0qYuBoGd8n960RQpIWogNpxfqJ6XC61OZ
	 ziSVVbUU/4ApjD42opdlOtnTNQ2OzO8goXFW+tZd9zB5vOydAAcsAmxhZjG9czmWUgBhz
	 V5MzUZuqe8+VDu2ZAQy1UiHRxhdOq80deeq0J0RWZYeFEz5xVoqdOgaWeGDVIiyU+vvff
	 cDJV5B0JwLtBNNbBjXh3+p3y3fLmqr7oI0lxG7zaPBO0fRhf72WR5iCLcndh9JUY8wXLx
	 lQgoUdVXtJme2A4ygKtyHGUmiHcEjf7gsPoeOEzpIjC6gPygjqZ+O1ow4aISGvJ0WZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GiIrB6p2xnzo+jB27NbfZYAIah1p12vpbhV2b6wqL0E=;
	b=l5eY/Gv8RUvdPWeL+xri83KXMLxm1T2zQTWazHbJ00zg4P7f8M9mXc0bKzYxIM30I3Ba
	 Sf0fKbOMwQ+g/Ospto/Mrt32dRZy6FnWb0uOjEgHoNka6dQyCcGYm/1vdFYiUk+Z6bErN
	 W9Ho/lRO6CCGNPEIDpgdZdzlK92MwmKxa178J1hEiQKQcaxzYnsztuG575RHButQ85FVs
	 PngzdNr1MFWMHb1CevKDsQKRVonIDOVUHjT5l2hrcsDb/77JQxChuvV/kkq8gsHWNgjnE
	 /N0M3y4F5g17y/lxzOlP+d4i0a8ssXVqHumeIO1BGTTpHmLLZnByKSdwqhcBWuxVAtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404227;
	bh=GiIrB6p2xnzo+jB27NbfZYAIah1p12vpbhV2b6wqL0E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pTzQHhSPNBXquttqrCOSdgu7BfM0lpZduBNTBR7dpa2tKP00fl4WJYfGcX6fdnwU7
	 KH+xEIriH3a89UVn7UvPFBiPhnbNDe+5iyL4oNg4KMIQxAiHS5VTGrbB74CHdDTZRG
	 lJycAwW3vDkl/L8qCJsmAkNVXog/fJCEZWLpilWahGPWWZ8IFlGjam6IwLIJGXRRcs
	 rnJJ44xCtUhrMAUOLfxm+DPm/rz5TsxlGJU+4f6b6GyCMCl5vWBdGBigZnbnh/P9Eu
	 Qjs4dl3i3allyNbyQePj6envv3T4h7jYiVMUfu3L+rRjIBbt8Pshb51AdyYZOsaCN/
	 iKWQy2YOsEUMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1CE248085A;
	Sun, 27 Dec 2026 20:43:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 535502A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 38B3C4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9USQQgfRnzkt for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B681340071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B681340071
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 4BB0A4E41AEA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 20F8A604C9;
 Sun, 27 Dec 2026 20:43:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1877C11550051; Sun, 27 Dec 2026 21:43:37 +0100 (CET)
Date: Sun, 27 Dec 2026 21:43:36 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Lucas De Marchi <lucas.de.marchi@gmail.com>
Message-ID: <azF4dPxRlHpTn7I2@windsurf>
References: <20261209184730.16198-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209184730.16198-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fswebcam: switch to Codeberg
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:47:29PM +0100, Giulio Benetti wrote:
> The GitHub repository has been archived and its tags have been
> removed, so downloading the 20200725 archive now fails with a 404.
> Upstream moved to Codeberg [0], so switch to it. Fetch the release
> tag with git, like the other packages hosted on Codeberg, and update
> the hash accordingly. The content of the archive is unchanged.
> 
> There is no newer release than 20200725.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f91/f91d6d77e4749963366d8b0a6bd57655c3175b12
> 
> [0]: https://github.com/fsphil/fswebcam/blob/main/README.md
> 
> Assisted-By: Claude Opus 5.5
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
