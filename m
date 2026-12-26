Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5A8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SmWdHiKz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7471240623;
	Sat, 26 Dec 2026 21:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0LzltRszZc-c; Sat, 26 Dec 2026 21:48:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 122814051C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321691;
	b=EqRYkw2zeByBxmgCJ+5VKunx8jNY8kupCjufE70r8CvFqE6FRLQ0FJCDVWfb2RJN+0CU
	 C6xJNOIyuv+x0TWp/Q6UWFFXUfHG8Hjx6UIbtgoToU6FZtNk65ORg58Szkm3QK47fVhuB
	 eXne4ccAVNh85e2m9Q06EedDgJkKaobodvyi9Y/XhMnqLoNyXXUSebx527xnAgczQ+saa
	 7ouTWJpahaaIor48PT1aTlxjZTcdw/SSG2gZFpmB3A1gQ/lxwfiRSrBA+4g+n8ujCM4NH
	 Pr/nz3eofPCWDD+9DXrirfd4lt4V242ARVpxugNGE72WLcXbUNjxI3t/LIIcvMst6IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NmYZhumMoiTpUgY9WhOV8XRuts+wKaL0t2Rg4hQVZsY=;
	b=Izibn/ZiVGqAQB9TFhScm6d9oCHn8keJqRJxcLnmW+CItPEajuK6cruq8MxOatNPYPya
	 wSKxoXSy2uHMAjf7PiT1iJTDwwYM3g20g+nbcEb5iqk5g18xR1vvIPH3TTXdVGQZPLw0+
	 FcSJJyHN+zXRQM8RW8tt+7VZ52SE4RjdhDoOj8dX6EZaWwi7cKj9Ejk7J5uL+ijnpoDZS
	 816gwqZJ9Pnwgl9ywHnBs+AkQJC53lJViNPTles4M+6JtYYVEoK7YRBpDk7lYbDfAocDh
	 qcp0fOweL2JCNd/yQFHfreTDbdF+pp/3Kq2DdzY3W4saBtpUoUfGnOGILumEM2FirZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321691;
	bh=NmYZhumMoiTpUgY9WhOV8XRuts+wKaL0t2Rg4hQVZsY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SmWdHiKzwX7cLdjWtCA0rF6r23c1uNnFFZKPDVzeBKjU2ZSjXPS4grsNQT7/KB9la
	 Eg2aEM4L7M4U4VSK7FELOLyh+kK0dKdpm0cDKSkRdgajkz5BF1fN+RzC3WDWfmFHeu
	 230yOwtX02x/myuekzSx9GfoPiuApoiZ4vZOYb/ZmCmn3l8A2NZBqod9kWXcpULxiu
	 X147EjlBhLpjEP1qqJBT9WpRm0OCDCQz1XDerYUFwg6Sg4k1iFjiTEk6zno6ZYy8Hw
	 UBbluagkN8U4tvGnSiblgeWV4epj+5iikBXUPSv4/TmxqR6HQwqelBC7xGZP08LsAh
	 yPpeQVYViJ2Yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 122814051C;
	Sat, 26 Dec 2026 21:48:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9637E2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:48:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 88189605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:48:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3vtPrDfL7fNZ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:48:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4FBA2605F9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4FBA2605F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:48:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D46624E41AD5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:48:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A17DF608A6;
 Sat, 26 Dec 2026 21:48:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C244C11550051; Sat, 26 Dec 2026 22:48:05 +0100 (CET)
Date: Sat, 26 Dec 2026 22:48:05 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azA10ikN8NA1lGJG@windsurf>
References: <20261117083825.2359598-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117083825.2359598-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/openntpd: bump to version 7.9p1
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

On Tue, Nov 17, 2026 at 09:38:25AM +0100, Yegor Yefremov wrote:
> Release notes:
> https://ftp.openbsd.org/pub/OpenBSD/OpenNTPD/ChangeLog
> 
> This version includes upstream commit 8e4fdc1c2794 ("fix incompatible
> check for libc compat"), which fixes the static build with GCC >= 14:
> the configure check for __progname failed, so compat/progname.c
> defined its own __progname, clashing with the one from the static C
> library:
> 
>   libc.a(__uClibc_main.os):(.data.rel.local.__progname+0x0): multiple definition of `__progname'; ../compat/.libs/libcompat.a(progname.o):(.bss+0x0): first defined here

It is a bit annoying to mix the fix for a build failure that affects
LTS with a significant version bump. Indeed, I'm not sure we want such
a big version bump in LTS, but we do want the build fix. Is the build
fix easily backportable, to have one patch with the build fix
backport, and another patch for the version bump?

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
