Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0B3606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U+Sscy/T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E984860686;
	Tue, 29 Dec 2026 21:03:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4YWDDWMhzdjs; Tue, 29 Dec 2026 21:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 266CF6068D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578220;
	b=d+QAvX4YLT6Uf1R0j0VkvUReWwQudSM+MZUNyiOhjOKFSTEmRCpeysaCFtgDsP8Rfjlm
	 QBbAYhg2HZshrN9PjSvMC2kh94m3DVGSNY7EfxqlUMm4WVzdSf3xOj2nHt8OIi8ehOT9D
	 a7gPRHASxfHA4iQU/8QYqD7qBUsFcMkBtXZRie+CGiNq9NtVoT/uPH+W5CJ5n6f6dgwCT
	 NWKRyFsroQaHrndcksPP6MwY0dwlO9wVOsLh0MqAU835sY3tPrpe1Yi/dIfvuhGTqQ4Ue
	 k3hZ2DQyOBuh6ydSJWsQhhkLrWsL4PwojTs4sSECDO7mhUQ34fdZP5c8W2iRkH5EKZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vPl4anXoqgipCi/l43jlIYGyVlxwMjfDGwWB4Y8oYSE=;
	b=nih00NkKTXr1OotHs154h1Icxw+R2pCFpZdMruuNF0+Fw0z1hN9s4FCAY4iwsddWqji7
	 5QXAGXc5sRKbE7Nf2m9pu/BlHJKR3X8T1G0ZtV4eQXt9jDXWr75l4hAln4lsKEiYjEBiv
	 GixW0iT5Ihq0o626U8U49KyA6jgYeqaLpAFQtbcNOjF8QvuyMdSK2HCWvKjCoHVWp8sqA
	 VdPprcvWRgmPeMO6YBjRrlbGAAXbfS0fpqaQ3n1j3KRCdOIYwFx9pIS9KJjHEzIW/qg6v
	 XYrzHGgcIxBt6l/PsvlwQB3STu4a+Ka8HQn61xZ6KbAvoN1bJMgAWfkuhLlyEHSRE8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578220;
	bh=vPl4anXoqgipCi/l43jlIYGyVlxwMjfDGwWB4Y8oYSE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U+Sscy/TH2yNHnJAVCQEgenIZFOpjLv3KJPo34f/EGElkvN38mHhai9SkpesEn59y
	 Hv9JhZd6TW0tMZ2iOSYsk4KEgt5UAqfLDCunvCYSJh60xUdSwkXMT8ihPIkTmgM2eN
	 wWv69Zkc8eyHA/EpjolfmSstD+FoRK/FHP8bKstSjFGrfClCK/YUZbdRsHD1X1cjRu
	 sV4zFWSJkL3IzNUgHhMPW+uJ+x36X2WfyZnW4fmhnE+uJKSBHoTNVphesAAHvAtx5Z
	 GdN7BVe26x7kQj8/iAntL0XBEU3FNmcG//OIxjd7BRgP7vuCOQJY6vhKyFMi2OaGuN
	 cexIW2IHnT9nQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 266CF6068D;
	Tue, 29 Dec 2026 21:03:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B1C5843
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:03:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 975F0401D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:03:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LRwpcSXnBieR for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:03:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B69FA40127
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B69FA40127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:03:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C9118C1BDDE;
 Tue, 29 Dec 2026 21:03:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7E58D604CB;
 Tue, 29 Dec 2026 21:03:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6116C1155006D; Tue, 29 Dec 2026 22:03:28 +0100 (CET)
Date: Tue, 29 Dec 2026 22:03:28 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQf_AatjyTlIMpx@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-8-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-8-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 08/11] package/syslog-ng: bump to version
 4.13.0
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

Hello,

On Sat, Dec 05, 2026 at 03:03:06PM +0100, Thomas Devoogdt wrote:
> Release:
> https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.0
> 
> Update the installed configuration header to match the new version.
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

Thanks, but syslog-ng was already bumped to 4.13.1 in commit
df3d80dbdecae07f49591bd509959d475bdd23ff.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
