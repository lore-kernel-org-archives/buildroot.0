Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33762606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SnmgXd2r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1266460629;
	Wed, 30 Dec 2026 10:24:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sja6_6RaNNH0; Wed, 30 Dec 2026 10:24:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1FCA760687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626296;
	b=HRBd58PZTfXroib/rL8myYt5OJa4Dg2dxnXlRgolvdadSdJ4/6PmV8JGbT/e6H3Pv5lu
	 KvX7pXc/2q0FIr+U4WnTKrgHHCdoUMJJdOmDO/sAa4XyxpNmj6OdPYP+t5uz4HCDwriBi
	 M07n5x+ENcWo136JeQjqXPI/VkfuxCwh457yt0DenymJ/VAiW6cPwMhkPYfwIcUlWYKwq
	 4UZCm0JxgGkHB9GA9W/MzUn7XNxr5FxVOKbCh8Aly4obpF6FKvdszZ/UI9Y2JGKcOoJhb
	 uKzPeIs759XTpBBzw5MuVuTlPo4ZJhUVDgpIVjSe1aldMUZ8iTWSkcjL4X4djWyJBcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JrsxQTOt8Tj41Mm2+noSMDATpmXWVgheeSxeRan0Lyw=;
	b=MjxQHCcxUReKhKZb8yuldAa+tBm1rn9qaTu2OEls4RhAZD+nubV6ZWy8peWLw+iUcoVT
	 CVRRQbmDU0BVZ+NomATInZloz2bag3iiULEw7tkwQkivGQ8avsV1AoX7SSQS7Z6RBwa6n
	 XPM/ms4XtiRu9OwcmrTOmGI0rkuFesQ+rdXmaTyHgCCjHoog54ChNil6a7T/odNmsOPOB
	 3GJJPFoI1dAKy1rV8trUz3Qp8EomaBMUAO7iYrcTEoptj2ZOSQEhwztjqiKSUhQWv2507
	 /uuKUyfCNzfAu0KxbYMGl6AjjgmubBrt7N5fDUJ6kq9gR1UPYpoATcwh7BxS1+ffqRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626296;
	bh=JrsxQTOt8Tj41Mm2+noSMDATpmXWVgheeSxeRan0Lyw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SnmgXd2rU0V+yyauHq8GlFzJc9Q/AMgAXvYKnQ2nMBgCsqKYfesqDVToy/sSWiw6x
	 g8EFgbr2tngl5j5WYuMVDqYexKl+m4ZNpCVpc+B2WyoU09te0+/VImhgWoAgQwLB0M
	 SwXKZFJPD02cfkOIIUISqeIkLpMgbw1SRV+CodznzOOU7mykwgkuOJrnNHp0BgljXs
	 VdcfrN6ULAhCoJSQh5iWCLy6O7d9Jybw0EUlaOPYnNU3T7IMmGf2I5U3CIEs9p9T5f
	 vJIjbVQXkzMyg9f0mmLNJ+BCQ4fnU7PDoGeBWIWvy82D6fxd7jA2q+ElGEbflMn0x6
	 VpZT8PkVd1nEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FCA760687;
	Wed, 30 Dec 2026 10:24:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 148413F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12504808D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2EZxS2NZHBCV for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:24:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AA51F808C1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA51F808C1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 729C14E41B45;
 Wed, 30 Dec 2026 10:24:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 47CEB604C9;
 Wed, 30 Dec 2026 10:24:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 236DB11550051; Wed, 30 Dec 2026 11:24:48 +0100 (CET)
Date: Wed, 30 Dec 2026 11:24:48 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Grzegorz Blach <grzegorz@blach.pl>, 
 =?utf-8?Q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Message-ID: <azTb3X6bj1qeDBJx@windsurf>
References: <179821605125.2553928.1711242401923636066@benettiengineering.com>
 <179821605125.2553928.11439179167405802201@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821605125.2553928.11439179167405802201@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/2] package/python-pillow: install
 libImaging headers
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 05:27:32PM +0100, Giulio Benetti wrote:
> From: J. Neusch=E4fer <j.neuschaefer@gmx.net>
> =

> Although python-pillow is a python module, it is partially implemented
> in C. python-rgbmatrix (the python module corresponding to the C++
> library rpi-rgb-led-matrix) accesses internal state of objects created
> by python-pillow, through native code. Previously, python-rgbmatrix
> included its own definition of struct ImagingMemoryInstance (called
> PillowImagingInstance); since commit bf45676 ("Refactor broken unsafe
> SetImagePillow()")[1] it includes pillow's Imaging.h to get the struct
> layout and ultimately the offset of the "image32" member. There is no
> direct linking, both native libraries are loaded into the same process
> as part of their corresponding Python modules.
> =

> Due to this new dependency on Imaging.h and related headers it is
> necessary to change python-pillow to install the headers, prior to
> bumping python-rgbmatrix.
> =

> Some of the headers have generic names (Mode.h, Bit.h), so install them
> in their own directory, usr/include/libImaging.
> =

> Debian only installs four headers[2], but this seems insufficient,
> because Imaging.h includes at least one header that is not on this list
> (Arrow.h).
> =

> [1]: https://github.com/hzeller/rpi-rgb-led-matrix/commit/bf45676acb9aad3=
e453833c3a13033ab0650abb3
> [2]: https://sources.debian.org/src/pillow/12.0.0-1/debian/rules#L106
> =

> Signed-off-by: J. Neusch=E4fer <j.neuschaefer@gmx.net>
> [Giulio: rebase on pillow 13.0.0, install to usr/include/libImaging]
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks, series applied!

Best regards,

Thomas Petazzoni
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
