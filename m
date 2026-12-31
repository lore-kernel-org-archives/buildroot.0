Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E18606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OhujJUQo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A67880BB0;
	Thu, 31 Dec 2026 13:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xazKc5dvx48z; Thu, 31 Dec 2026 13:45:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4E76080BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724756;
	b=rZ4SHUOSPPQfDpiUho+8yKMgNboiQBoGUNRsk3nTvtRgPbbx2Bp+3tWsMD8WY1deQq2Z
	 houfP++y4JkM63EJkC/Z0JLqETBqW7MuOy1WfZNWnG4Z+eBN2luv4M4G/dm4hs2XSBxEz
	 KK1JqhK8dxdSOLePM+7HCPPOAnGHd7icok7b11CutPgoWWZx/UYIOprVXYeCyuo8wnMwq
	 kYqfFFHDXv3wQtanwlFfz2D4LRwWHILkWrtHVJxlXH5Oz2CmhgVOu+F4PVAkjSMZfCA5r
	 FMq3UI8DAgGudkHlfxhQUOKSCtA/sP3YkcRu1P5g0YpRZAA2Y0svIbIRggSgbyZ5DPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W7ED8Xn+x/Q9vvSRRraYglt/ESckF0LGfrvDbAd+lz4=;
	b=g2SzHRTaJTNmjS2Z1inhihi0qdV7uiKrS7xDZb8WeWoAFakq69GOPXJLnJPVx9qyG4xu
	 28t0Ine9bPw6pjNmvpetIJ0xxbwU4rDRR7HQVV5Lp4UzF3KZ8f3yfFlfGDOD+q3fYJt79
	 gizxuGKGJ10Rqli1YLJgaWgL59dzWKuInJVTCxwLzsE28Eyqdyr/dKBBu1ACKjDStJjCB
	 l2nkWW6DJB1nWoz34zCWOF4CjVUrVfJvksP563QJAR53BPopOWBs8cYZ2XLiioIdvzxbU
	 QJO3mAGDXdGAlZNdDpfeyBUzLWjdzeqmES4/wUE7VdgvEJDf3K0icE18Kl4jTeR4fOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798724756;
	bh=W7ED8Xn+x/Q9vvSRRraYglt/ESckF0LGfrvDbAd+lz4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OhujJUQomhpTdtuQkV/EEKVX4lKEgY63C/vlYANrwPJWUlxBiOJsyF9B1d0RKMbte
	 3M5MUygyuREOexebF9gL3QYw5tmMGiKQYtP06RD5f8ZyA0JsE3lwpMukBidOTcYbuh
	 Bh3lmiQYkGC0+m8ZCUFEBx2M9fWnIkX9hlBtaKartf446KJDQ/ICti6LO6QVqE/hr2
	 /QknAvLp4f7ona15OUXcw8doK+/tFRgLdoY298hStmEPdm8c8c5EH9d/riA+3DN4y2
	 N9InEsmlcEAHTkp7qXfgm/4NadzJdq/fvsNs0pzdd6zvP536TL7CiMUtewODmJPO7r
	 wDIvPBI1Ycsdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E76080BA8;
	Thu, 31 Dec 2026 13:45:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F006B43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:45:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E02EB60710
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:45:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SA0MxEbOCs6N for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4E6A606EC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C4E6A606EC
 for <buildroot@uclibc.org>; Thu, 31 Dec 2026 13:45:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 43DDEC653ED
 for <buildroot@uclibc.org>; Thu, 31 Dec 2026 13:45:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C65560343;
 Thu, 31 Dec 2026 13:45:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3A2DC11550051; Thu, 31 Dec 2026 14:45:47 +0100 (CET)
Date: Thu, 31 Dec 2026 14:45:47 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@uclibc.org
Message-ID: <azZcf_KD9UxklNBX@windsurf>
References: <20261231130348.50881-1-thomas.petazzoni__10022.8791403183$1798722251$gmane$org@bootlin.com>
 <pan$c9829$83f907f9$cc8aebde$228d6185@ID-313208.user.individual.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <pan$c9829$83f907f9$cc8aebde$228d6185@ID-313208.user.individual.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libmad: fix build without C++
 toolchain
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 02:24:26PM +0100, Bernd Kuhls wrote:

> done: https://codeberg.org/tenacityteam/libmad/pulls/49

Awesome, thanks a lot!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
