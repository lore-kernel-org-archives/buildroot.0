Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F18606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BDwVh9jo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA60380863;
	Sun, 27 Dec 2026 21:16:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N2n4PonuUh7D; Sun, 27 Dec 2026 21:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 02EF280898
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406174;
	b=nSD18Ei51CHO5rjBQT5KxVmOFZ6k3tXT2P1ZxLBzb0PXohkXfS4iyDhmRGrzKnHX8dvG
	 AwSQTmOPED9btmyBy410BvOjON+teS+CqXSOENOMLV7zUTWc3y70u7lVX2GdOH5cjYpmt
	 xDXWQZ5Bx/AJaJpfBRH61JtElFodqYzmshiv/IKcoWjfcCx9su/E0vDy9+3iDJkPosM/U
	 4sbacit7yHdHoqiDa7+JXX6fY6mYjawW4TCa8JNgyOwKBDGTVmVIrjg5DKBekphWStmFM
	 3O+cWV6g3V+870KM+dVzAtPCYkAJeQ287zJylJFqP2wzdsDpe8BZUaEQc14eQZGQAeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SiCoCzjQ4Pds58EBmBfbXb2tMkEOt5adlQXQLZsjE8c=;
	b=tJLf83kJ01Re3xO7xPBzL2UYnIIKjbj0QYyl+9ipMJL15Xxe4BZKRJmfdsoOvgDAg2F9
	 6ej0isretZYBNCKWVPuzZbJ/6E64REODLDfrDUXZnzzJQUMp0IyXsyHmO8zzdwqFD7cY8
	 RqwqBMIIAmN8GaxgfDubmG4vo60lF2Oh5Aur+B7qPKwbwwOTCDQutxy3+okQvZsBkVPQ/
	 JFo2L8Jf5ErzI/fNW1sRy0ZZ95e9UDxk0oYPmB/WOYfj9phXSk5tURKSWjFaZ8IiO8lIi
	 CKLby7uypPtTEjypXGecZcDcq36HlZYSZZP6DiIZwd9e0Jo0UwUgP6vIRpwH5mkYFSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406174;
	bh=SiCoCzjQ4Pds58EBmBfbXb2tMkEOt5adlQXQLZsjE8c=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BDwVh9jo8Nu3tH6SxHe2Td/LbsNpnJNkvFNQXotpWb/x5zQevM5XBvJF0nEUE6Jkh
	 MJAuFFLiM7zGYiP2GIGtPBu2jTTi6YLUXZNfEgxTXb/XtoMJYfK2zCmS9l+1u6mvm3
	 YFLhlMv2ct4Toy2UUqUB7n0rwFagMmlOxRQpni4+Bx00b0+SBKswMFXn/4fA/SG9ak
	 ej5uMHsNzpY2TXmLcKvU4vJh2GxK9jzqMYsaRzCbbTgkQT00xJDkXz09iCqHia7FWq
	 bgM6oQJwyw4ZLubAZCWMxRXwCsjiNFkrLmHeskjUZWIyGHjJ9kj5q3CgxADnIIVkV5
	 i21kpfgSXdIQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02EF280898;
	Sun, 27 Dec 2026 21:16:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6457DD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40D554007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0WjauWNa7RlB for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:16:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5529940071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5529940071
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5B1CF4E41AEA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1886F604C9;
 Sun, 27 Dec 2026 21:16:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7388A11550051; Sun, 27 Dec 2026 22:16:08 +0100 (CET)
Date: Sun, 27 Dec 2026 22:16:07 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <azGACR2d4pIct6Pr@windsurf>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/3] package/rtl8821cu: fix build failure
 with Linux >= 7.1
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

On Fri, Dec 25, 2026 at 03:13:00PM +0100, Giulio Benetti wrote:
> Linux 7.1 hides the flexible arrays of the PPPoE headers from the
> kernel, so the build fails with:
> 
> core/rtw_br_ext.c:92:50: error: 'struct pppoe_hdr' has no member named 'tag'
> 
> It also changes several cfg80211 callbacks, and so do Linux 7.2, 7.3 and
> 7.4. Linux 7.2 removes strncpy() and Linux 7.4 removes ndo_do_ioctl().
> 
> Add the 4 pending upstream patches, one per kernel version.
> 
> Fixes:
> https://autobuild.buildroot.org/results/fe57c0c3dacc76591e294faf083e0008a29215df
> 
> Fixes: cbe867b895d1 ("linux: bump latest version to 7.1")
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
