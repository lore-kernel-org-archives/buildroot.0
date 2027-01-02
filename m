Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B210606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mG+NB4zB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256 header.s=mail header.b=giBXktus
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0A776061F;
	Sat,  2 Jan 2027 09:40:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tNg-S76sgzfI; Sat,  2 Jan 2027 09:40:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 957E160621
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882845;
	b=eVuJOsN9DcWaMLZOSdg1GWYwMvXsZTCqk5vcJtrrj80qFXyfjUKnJulTxVI9+sd9HQYF
	 5KJV79cTdqlOpo395htwN9s8yrUcG1ub+3KkicgI82mYnN4608mR9LV9/8fN/qQH1FHjX
	 jyteZb80zfD8FS7u7S3jijvn6EsBaU5+54F/LmSarYnP9epGn08NzKXmJyVx1mYm1OfVE
	 sE7plzc/yUl9FtYPyWJs8UIQJnq5hHN108s+SWaKbbK+PFFTvxLApeKfc1+1tY4F1erR0
	 fvYYIaWQTSRYc3jxDoAe/tiWwnO8AVYv4zRkX4pNToxPIAnumZddgC/GJSjSVC/hYsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:In-Reply-To:
	 References:Message-ID:X-Sender:X-Virus-Scanned:X-Virus-Status:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=17cJVeTrMwSR4an1gLWd4fkM1woEVeqZN8E976MCK4Q=;
	b=YMsmRCd/SkSJzkbDp7F+ra7vVS455IAlSw9yneyXpS8meltBfW+3tV66HwDQ7jeC4lmH
	 7Z4+DBOPJ4LRW7CI407qh2ti/fj7Tw0mwU2Dh4LnGaNxQ9SKbWZM1BAYCJNsAP3x5fgWa
	 Ny3CyqCLxEe88csbju+K9ZC7Wo7mvSvDaNXTqbqBURKv+bm0rJkWNrhhXaSjjm4Sh7No8
	 o+jRUKdhSWNuI0cb7GtyyQC/2ITV1TRnUtcbIMcps1txB4cCEx+KhlXUZEv6siJ6CASxU
	 wVBajES7BViMhPSdZ94VzNRymQAymAcUpAxAi4UiepGen/wznohO+xpfmuUYBywK3vQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=umbiko.net;
	dkim=pass header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256 header.s=mail header.b=giBXktus;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882845;
	bh=17cJVeTrMwSR4an1gLWd4fkM1woEVeqZN8E976MCK4Q=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mG+NB4zBsa8e1xk7D1NBFwO43TppLMx9du63+O75+2vOBhfP6w+wdtUTo4HlFEGe0
	 TETmWoQX5sSdAHy0hZN/6I8ekadrR1avZ5VV53kGQuMkwhhCxt0YRlDhc7jqXcaHMg
	 Xa2A0NsZjymS3mgAQqSw/4NnC0g7H8kT4DB+wPbT/X+62m90YpyXS7NTgWUX7N1NyQ
	 FS3Kq9bcazRlf6jaS3kV5fJUdG2O9Jg7/ys6ETRiRee5xVzO/kj3EVbBL1oG5ZT7DL
	 j7qvTZIwXM9u3n/7iYBCJ4d7edI9kvp50NR31lt0iyrw2838IB2wV0M3o0BOn20NXu
	 p/JOstgeVxNBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 957E160621;
	Sat,  2 Jan 2027 09:40:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AEB8AD7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:40:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A04D260626
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:40:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QFxamn-iCaCl for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:40:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 23CA86061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=176.9.89.163
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=176.9.89.163;
 helo=serv15.avernis.de; envelope-from=br025@umbiko.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=umbiko.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256
 header.s=mail header.b=giBXktus
Received: from serv15.avernis.de (serv15.avernis.de [176.9.89.163])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 23CA86061F
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=umbiko.net; s=mail;
 t=1798882836; bh=0Wz26UR23gC2RYe3l/cq/UWjI6hrJBYzrWXsPq1PJUw=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=giBXktusojIEAuM/Wt8g2mqrXWiXtJ2tkuYbPlWQH0iNm7pwjekIBQ+ZmAIIwxTvk
 IyIOgGagkzcajHdSJmW8+jWASw6oZzZvTnqSfKWARlBSlU6feFMCvjenSKZN0imlI8
 Ux256PDab6yPCd1RDGQ93ZUc5bYUp86Dbs4KVhBU=
Received: by serv15.avernis.de (Postfix) with ESMTPSA id A2522BDE0A1B;
 Sat, 02 Jan 2027 10:40:36 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 09:40:36 +0000
From: Andreas Ziegler <br025@umbiko.net>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>, buildroot@buildroot.org
In-Reply-To: <azgxtBNAbpCm7izK@windsurf>
References: <20261125090424.4176559-1-alexander.sverdlin@gmail.com>
 <azgxtBNAbpCm7izK@windsurf>
Message-ID: <110fcef44f0cf4d26164160f0658e81b@umbiko.net>
X-Sender: br025@umbiko.net
X-Virus-Scanned: clamav-milter 1.4.6 at serv15.avernis.de
X-Virus-Status: Clean
Subject: Re: [Buildroot] [PATCH v4 1/2] boot/syslinux: Bump to 6.04-pre2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas, Alexander, Everyone,

Happy new year to everyone, and allow me to provide some information.

On 2027-01-01 23:10, Thomas Petazzoni wrote:
> On Wed, Nov 25, 2026 at 10:04:09AM +0100, Alexander Sverdlin wrote:
>> The revision to build comes from Archlinux syslinux package, the 
>> archive
>> from debian (to save time for git clone).
> 
> Which git repo? In general we prefer building from upstream. Is
> Archlinux using the code at https://repo.or.cz/syslinux.git?
> 
> If so, why using syslinux-6.04-pre2 and not syslinux-6.04-pre3?

It seems that Debian [1] still uses bf6db5b48ec ("install: don't install 
obsolete file com32.ld
"), but Arch [2] uses master since a few months: 05ac953c23 ("dmi: check 
both the AC and ID flags at the same time").

<cut>

>> -SYSLINUX_VERSION = 6.03
>> -SYSLINUX_SOURCE = syslinux-$(SYSLINUX_VERSION).tar.xz
>> -SYSLINUX_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/boot/syslinux
>> +SYSLINUX_VERSION = bf6db5b4
>> +SYSLINUX_SOURCE = 
>> syslinux_6.04~git20190206.$(SYSLINUX_VERSION)%2Bdfsg1.orig.tar.xz
>> +SYSLINUX_SITE = 
>> https://snapshot.debian.org/archive/debian/20260905T023709Z/pool/main/s/syslinux
> 
> What does this Debian tarball contain exactly? It is just the upstream
> Git repo at
> https://repo.or.cz/syslinux.git/commit/bf6db5b48ec25f83939f1fdebb59028bc3c40b00 
> ?

I checked before, and did again: The Debian tarball is identical to the 
syslinux repo tarball minus several .gitignore files minus test source 
files. Two files supplied by syslinux and related to Debian packaging 
have been modified.

> Did you check the different patches that Debian has on top (see
> https://sources.debian.org/patches/syslinux/3:6.04~git20190206.bf6db5b4+dfsg1-3.2/) 
> ?

Arch	Debian	Buildroot
----	0001	----	unreleased-changelog
0002	0002	----	gfxboot-menu-label
0004	0004	----	gnu-efi-from-debian
0005	----	----	0005-gnu-efi-version-compatibility.patch
----	0005	----	0005-gnu-efi-version-compatibility.patch
----	0005	0016	Workaround-multiple-definition-of-symbol-errors
----	0006	0017	Replace-builtin-strlen-that-appears-to-get-optimized
0016	0016	0014	strip-gnu-property
0017	0017	0018	single-load-segment
0018	0018	----	prevent-pow-optimization
----	0019	----	gcc-10-compatibility
----	0020	----	gcc-14-compatibility
----	0021	0019	add-wchar_t-type-definition
0025	----	----	reproducible-build
0026	----	0020	add-missing-include
0027	----	0023	use-correct-type-for-size

It seems that Arch, Debian and Buildroot have some patches in common, 
some things like GCC and EFI version compatibility seem to gave been 
solved differently. Numbering in Buildroot is different from Arch/Debian 
-- we should probably align.

Some problems (0002 gfxboot, 0018 pow) that were fixed in Arch/Debian 
seem never to have manifested in Buildroot.

The host-toolchain patches (0005 lzo, 0011 extlinux, plus the new one 
for syslinux) are Buildroot specific. They should probably get their own 
number range.

> Thanks!
> 
> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com

Kind regards,
Andreas

[1] https://packages.debian.org/forky/syslinux
[2] https://archlinux.org/packages/core/x86_64/syslinux/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
