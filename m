Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D055606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lYXd61KY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E88B06067D;
	Tue, 29 Dec 2026 22:29:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fYP8K2bI7C_0; Tue, 29 Dec 2026 22:29:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1731C606CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583346;
	b=clxJ2yRxWacydZqlj6lc8ihshdLecgzEUv7byhzDuRwv78Nxs1ObLQh8z8T/bHPAn+Zc
	 mOIe2lrDzmPXMRccO7liF0dPxLG00kcMfZ7u64r5T83Khfd/CIwqQPYZjnyff8w75aVxz
	 QX5qsK+QLeMRKye2bh4rJMIGhL+IfB9XGBAUPHVQFIDY2kgNBYRnAnFv3/SkRAcLqJegz
	 Drb0YBerv0+CR38m2NYBmFCzWgwuHYyH5QLyq8YDC3iBta4O+yZERkeKBHPDI7hV1KdTm
	 EvWZUIW7KwAyQGOcSxpZ2PGSaLq9AqBgqIIatQscsa9o14Z8+AKA85DQaVhI6iCByEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=J7LfroY656B0/QXuISAUtfjHN2pLmJ0rZ1u99JeJU+8=;
	b=bGJ2NR0GfdKTyGjJQbfBL4gvbWieyiNSbfdf4s/1ixuVrA3zZbJSLlmG6JulmuP+WCcn
	 A9Vqj3hl4SdTKU0CNOkYrHmNxmCQ80VeHXDxXQoeYCjxIvKPzJXzuHXA6aHq3Y+aXGKdX
	 zQC1DciUTXkycyY5DqsY0dKzNccVQ/XpOH/yx15pIO1/wsMwn0U4i1jptvRFX/ghjcDpz
	 ydw80tXk7tbwDgjo+X08HoHoIWgJuqkAxKLVrevr3+CqKF5YLj27jAnaJbf2k+HHGY+QF
	 TbDEyon4h+PrGGdNfWlwe7evN6/cLDy/V/91tQ7KsEMfoM+UK01ktEgcdJyPVF74bvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798583346;
	bh=J7LfroY656B0/QXuISAUtfjHN2pLmJ0rZ1u99JeJU+8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lYXd61KYNXEepJj/MwYI7C/Ggm8KUPCO7gfFUATOjy6CXeVL0LcJqkukt4THLVDps
	 AQ8uIq3vZiphbzhvqqjEzGfVBb8sSoCXyM0KLCebjcNmKs+hmpjJP5NesZftfbX0oa
	 W88Oo5tR8z72wK6yLNvKKt6mAxvytLUxf3W2EE13GiM4Fi/EflodA26lfu5+P09MiO
	 Pq8WbQnYPtMDTOCW7Gbeurkvdhp3vUrWswX64icgAXfL5oMqnb/6h6R65JL+lHzijT
	 mAWDgpGP6vDzIu2r3QkpsiuCAUDrHR5/+a7F2jwtrPcSMyPOfaDYK94D+0TgMHy2XF
	 VznEEciWnwUcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1731C606CC;
	Tue, 29 Dec 2026 22:29:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8442A760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:29:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6A17580AF3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b5lclsnPw4uK for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:29:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8DEAC808D3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8DEAC808D3
 for <buildroot@busybox.net>; Tue, 29 Dec 2026 22:29:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 842FE1A1CAB
 for <buildroot@busybox.net>; Tue, 29 Dec 2026 22:28:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 52620604CB;
 Tue, 29 Dec 2026 22:28:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AA7B01155006C; Tue, 29 Dec 2026 23:28:54 +0100 (CET)
Date: Tue, 29 Dec 2026 23:28:54 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
Message-ID: <azQ0IukvHbaX2VL_@windsurf>
References: <20261207080415.273049-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207080415.273049-1-francois.perrad.86@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/pango: bump to version 1.58.2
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

On Mon, Dec 07, 2026 at 09:04:15AM +0100, Francois Perrad wrote:
> see https://download.gnome.org/sources/pango/1.58/pango-1.58.2.news
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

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
