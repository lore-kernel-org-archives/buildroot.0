Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8180606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MEO6L3kI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BB07F40668;
	Sat, 26 Dec 2026 16:12:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CuGlDNxmugUe; Sat, 26 Dec 2026 16:12:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D0F3B40644
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798301533;
	b=raGNAgLhhG9C7bwj7LyZXQlZfifmmsA68YP54jw2QEcdv3gSR3GnrQO0taw9tk9+Bfma
	 mcOzWLsDbuekDCPsFUhBjeboHPuFfgrkCaR4MQ1rdqSQTXoS60RrAVjxfjXzKlZPOpa5/
	 evdhp2B7bTZfhALCVuxWwcRdB2zv/ReJ+qxFCRf/E5sOSLhSW3NXIx643j8hArATnFtG+
	 RMcMeJhDIN1UPHaGfosK46qoXB42fK1FVZT+CIgNi2klK/mYZJ9RSQaf5vNayALH01Sbj
	 /fZ7DdXINjXLUUrstIXDIGhON8hQBB66HhxYgmGq0W7xDlOEHpOBOh3TiYxgMTtgVYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798301533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PZ8qpjKcaUoQceruXeYKQjOe4f0GSVKMYvmduuPnAXw=;
	b=qZXZ+2JFsgbg1eWOcvllwLlFrFecWcrZl958zj/zHepYwaYQAXTtJKkhFrNfkmek5vGV
	 004kQbtP8+RgENvTi6paZpuTOpGA5hUSnczDO5z976IJt+MSL9CQvhRxeropXPs7PJMRp
	 q/I59U91Sl8TXXjnRAckB5mzKwHTlgBzSbKndwItAeUGLfcSm4egjLeIv8qMgrwl31Pqf
	 HlXYB8I3ka325bKYgwYUSiNUX0QKnciwLg0Uek1pJwy1n0R5pek9NKfe/esagG0aZmXac
	 VXBC/em0mf4EkXs5T8fKlDEed/P5d9Y4WohiF9Ms/bkRND0JJYjATjb4LzeBKiN/3TQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798301533;
	bh=PZ8qpjKcaUoQceruXeYKQjOe4f0GSVKMYvmduuPnAXw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MEO6L3kIsq1qNMT0iTjDc56EYBxF9Lu1I/ljx8i6M4JNolianuZxa+T+r92nmgCUg
	 2x6CRkXefNevYDq/bAAU0PRaXKdZZNlO64kQz5Fk4dMCgv8fxx6BJoW91QEB7FFWFz
	 VH5asEV70Hdr8MVosMRR6I8Y7ptoXSiOT44pcN9XXKW9EVkU6i25G6wy4iIuDNkj5n
	 hUvVjuPmwjzinOKuHQdm3kYimEdi3mEw+WwaVdn4iToPyZ+QlEhfT0+h53mpcDEbKw
	 fyLdJzzXLVQFZBYowFNPoGlRD41UTP9fCsSDjvJYJd4YGS5XyrduQVZuWKLmyv9GZ5
	 gbu9fyQZF2idg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D0F3B40644;
	Sat, 26 Dec 2026 16:12:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 638DB266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:12:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 607FD400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:12:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mbSoDo7SHb6w for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:12:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8021D40082
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8021D40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:12:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id BD5D51A1C43;
 Sat, 26 Dec 2026 16:12:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8A2EE608A6;
 Sat, 26 Dec 2026 16:12:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A16CA11550051; Sat, 26 Dec 2026 17:12:07 +0100 (CET)
Date: Sat, 26 Dec 2026 17:12:06 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Pierre Ficheux <pierre.ficheux@smile.fr>
Message-ID: <ay_m5xIjR8GG49-p@windsurf>
References: <20261122143450.2973760-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261122143450.2973760-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [RFC] Xenomai users: which core and C library?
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

Hello,

On Sun, Nov 22, 2026 at 03:34:50PM +0100, Yegor Yefremov via buildroot wrote:

> I'm working on bumping Xenomai to 3.3.x and have sent the Mercury
> build fixes found by the autobuilders upstream. The Xenomai
> maintainers asked whether anybody actually needs some of the
> combinations Buildroot offers [1], so I'd like to ask here:

I don't personally used Xenomai, but I see that you Cc'ed Pierre
Ficheux. Unfortunately, Pierre passed away earlier this year (in
May). The news perhaps didn't spread very much in non-French speaking
environments as Pierre was mostly known in the French Embedded Linux
scene.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
