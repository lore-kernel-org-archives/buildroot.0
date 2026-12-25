Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A62606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p/pUXkfc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E74C40A38;
	Fri, 25 Dec 2026 15:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CtFwjDHKWzOf; Fri, 25 Dec 2026 15:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 38A2D4068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211570;
	b=DvkEmfT+K/uLlyz03VG1FZFw+TqOk0BjA1QaQmf0DZdbwfPZToBdMj8es40YJhfYPKv1
	 08+liFSGf0lk+I9nMhXSyYFUVIeOpAu9XdIkRH5lYQakTwyuivT8r6gQFgCZuZU4e1ZEN
	 U+9VuULF9RjQn18xDmFK6qPC1F61O7JIRwk82ZtZsE3Uhecua3sQ+SMHYf3tIRoWL53ah
	 Sh3NuFYmV/qZW8aZskE8HXXNVHrcWvOj64ELZvNVvYmMIzG4tkx6ThgbYj2k87wSiYmAx
	 l3Bj9EKag6JCaLpLlDRPb5fhiQ8IngmzJJA9ZcfYiY6HqIe+TFdZ61wXjG199l4QzQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jC6uuif50XwN2+8fF6OBBgxlXYTiUreWZZ//qdOSKnc=;
	b=n30FB8GWhQPTixb12HUsctVReub3Fk27c8SUAejpuvPAZVNVcsbDCFnYnzZ+xOgY9FAJ
	 nEBqBhT1a4YgzP5CK+PUZsZt1GLYrS/yr+UAXgZhynoQd+B5hZQN2U2ezICH2x4L6QiLi
	 D+HFQkwWN1ya8JzQSfQxuPyPBqCwBRVJwMmkdbg8keBa1U1xYg5opm6nAvydhMNf85hVi
	 6WKjl77FGJjPxYohBAYTSPDsRJ8HcpogbaYSnKucmvrlEk/1xK/hWXmRSxqihQnNUCMiD
	 26MVBD+TPWT1hdbhPRBOcO4ziHXZUgW6VWklM7OT/HEJeeSWIoudT3dwQay/7/lwMeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211570;
	bh=jC6uuif50XwN2+8fF6OBBgxlXYTiUreWZZ//qdOSKnc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=p/pUXkfczBx4q2sXMh/y0yPr/pQrdrMmLViznzdVp57BxY3kCanPHUs+XJHGmt98p
	 BYdJdsWwhOL9+R/Ug5EwSqaKZq1cy4H+LbuxyfCkI3BqVyxjDz9k60a6kwfv4okUdb
	 tPTNZRMPtQSIvKrVxRWjnq7GD52qgS2k5bpsln+ObrYpFGvn/5i3xk7KV+y1+5117T
	 SjOg7IyCVRR2oO7Qj0U7dzx1xbztwTqsOj/bKiw+x5BjB1p0B7hWF5RShLLb0zK9cI
	 IlTil1MAz9WatgnOLGWMACWnF3gVw1NepiAujqdOmlUwqZAEPxNhcaWfKDlQmV0ewY
	 hCQoLY9/fxbnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38A2D4068B;
	Fri, 25 Dec 2026 15:12:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8C7A6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:12:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DAC106062A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:12:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOLdh2525IsG for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:12:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C9AB8605B5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C9AB8605B5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:12:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id F0980C0D634;
 Fri, 25 Dec 2026 15:12:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C6AB6602EC;
 Fri, 25 Dec 2026 15:12:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CF56611550051; Fri, 25 Dec 2026 16:12:43 +0100 (CET)
Date: Fri, 25 Dec 2026 16:12:42 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <ay6H5zRME1uLZlek@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-2-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-2-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/rtmpdump: fetch from the
 GitHub mirror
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

On Fri, Dec 25, 2026 at 11:20:36AM +0100, Giulio Benetti wrote:
> The FFmpeg server advertises several refs with an all-zero object ID. A
> fresh git fetch fails with "not our ref" before it can check out the
> requested revision.
> 
> Use the mirror at the same commit. The generated archive is
> byte-for-byte identical to the one on sources.buildroot.net.
> 
> Fixes:
> https://autobuild.buildroot.org/results/842758071ee4297e855566c1eb9330766bd0d0fa
> 
> Fixes: 6626bf7c5fc1 ("package: replace git:// URLs with https:// URLs where possible")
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
