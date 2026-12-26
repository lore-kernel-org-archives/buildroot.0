Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C41606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q9NKBK5q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32476405D8;
	Sat, 26 Dec 2026 21:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9eT3-aTeIg7g; Sat, 26 Dec 2026 21:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 60396405C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319729;
	b=hYLmmOKop3atCfbpnS6qwle+q/wUrd+as5iNWm9Mdb5fjhqFvqFN93iXaasLneU21yA4
	 arXwRPDmi5WvNizBvANKiJz7kDvhwwvskTmSo6mMYFacSm0H0lrJQN9hoFH58Sp1uEzX4
	 eGdEA2AJwYEgyq+4uNIB4EbO/du9QgZtX1BezN1CkRTXTcdkQl3hqp5NFQnyDzbkdC3rx
	 cJh048y+xW6J6YzW/Hw/aBCzyxsB+F8zeFoV/nEBJtla4GNLqqpw4NB+dhAaMr6CxmKUs
	 3t6WAOVDr+27Xq8NMSRZb+AisggsKEPTV/z0DI00CGihxxmliFFnxCM/DLhTRJiFnLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0Hs2F8TQGtIl+Udrli1aI2Qx+XMzYsbnvrhLxRmKOt0=;
	b=gP2/QrYggb15gcVkFPsnXylSj0pq6/R7ttKQhwn7EWNcNzGk8wsBSDe/l3OserWMjtdI
	 RixRlpV9tap6kpXr9DbZh2iy/XSXBvMqLinzWySihYEyx0AqUQ+R6xZgBZGH+cvN6tVr4
	 6GW3BKxRXIYagV8W0C1A94UoNUCk7kuOV14lYOszBdSX6nlBAVR6x+uB4xO8PHc/c8N7I
	 fdtBR8V90RHvvitFIr3LATEOGlSMNbfR/hLfCniy6oBRUaIoBiBV7Yu/s00QsxBjeqNAq
	 MgBeayJwESQKaJ5VXVdFwwzuhu9aREIgxDTqDARHDX0BoHHn0iR7A/Gw0ccZTwZCMSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319729;
	bh=0Hs2F8TQGtIl+Udrli1aI2Qx+XMzYsbnvrhLxRmKOt0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=q9NKBK5qYrU/Ouc0y0rjctBIg/wuXAvjCClUmFYyWKRhYZixFYSypo4YywvKghEUb
	 0g5NSC539wYuNoEq8++lCuswEXR0Et02tq/SP+UBeY4pz7HL7HsPMdsAnGdJ4b87dN
	 XYVzpfQYsuM3FdLcWYmTY9OnjzWR1XfcEyhbmFKlMyl4fZ5oz9S+RmyEE8OG/g38ZK
	 Ge6WvcEaXOuTshJwADNztKhfs/lO0NRezOiWETwLn9ObNWHZKeltaLWO/e8lFfHvse
	 /QyvG4K/MfPpZQHwt5d/xR3SSplY2Fkno9FpsLh4l+FXNNDof7bsNE4WnkxiWehYZP
	 QgedzhktRcTvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60396405C6;
	Sat, 26 Dec 2026 21:15:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94E1775
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:15:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9223F400AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:15:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gxfe1VhI259L for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A94ED4008E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A94ED4008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:15:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9A03DC072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:15:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 75E74608A6;
 Sat, 26 Dec 2026 21:15:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 70ECE11550051; Sat, 26 Dec 2026 22:15:21 +0100 (CET)
Date: Sat, 26 Dec 2026 22:15:20 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Brandon Maier <brandon.maier@collins.com>
Message-ID: <azAuH-zUCr-vVJY9@windsurf>
References: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 0/4] package/mtd: fix build issues of
 mtd-utils 2.3.1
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:03:51PM +0100, Yegor Yefremov wrote:

> Yegor Yefremov (4):
>   package/mtd: fix mkfs.ubifs/fsck.ubifs build with uClibc-ng
>   package/mtd: fix mkfs.ubifs/fsck.ubifs build on noMMU
>   package/mtd: fix mkfs.ubifs/fsck.ubifs build with gcc < 7
>   package/mtd: fix ubihealthd build with glibc < 2.25

Thanks, series applied. I see you got some Reviewed-by on the mtd
mailing list, but none of the patches have been merged yet. I hope
they will get merged soon.

>  ...s-rename-__unused-to-__always_unused.patch | 847 ++++++++++++++++++

On this one I wasn't sure if __always_unused was the best choice to
avoid any future clash. For the UBI part they have used
ubi_unused. Maybe __mtd_unused should have been used (and shared with
the UBI code?)

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
