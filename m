Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A01606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d9ood00K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BAD364061E;
	Sat, 26 Dec 2026 21:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TIy1YAFlchKB; Sat, 26 Dec 2026 21:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9208740569
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321185;
	b=PrysmDWcc8MGUdf43kOeNVXTo0yu9NFOrW5l14r9cv69Yi3lRCY7SICeQtHCXpfBC5mp
	 0jqXTEehggibiRtDwLSE2daJaCka64Wi0CnykXa+gWRMYt2bf1FtOrViSeLtDlrV9tTwV
	 nOyXL6EUNRmiDHxjClgBMTaTJFLpsF1cWf/NlQmuEvSRxci2CkpREEFX3X/7XgtjzLlZX
	 mSYqhPKR95KjrUqofEjMgMWYcGJL2Hv4YIseIjyc066JpLRIZS3BtHIcOMLJgnBAfLYqV
	 AEOaw9b9iOdF9WCSTrYkjpDLVA88ZT8cyWJSQh/I4fXjAJty4JHWCXNv/6O7Hvc959g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lhm0gouP9juidLmb2K+B+OvCGAaK2GcPdVcZiAjusoQ=;
	b=b5hEXJIJE8HtPTKIEkrVRdnqtJQQ9ICf5jqneTKE3st2XMTat+Ia3Nos06EOIHmXIVL1
	 jhD2jWXvabejmm3JPbQty3mKLqor83baDKGmy8Aon367Izdoh7cUKTuHWGwuW2Pal4AVN
	 6HL6cAcN3+nQDgF2uGGIgxyJBJELOCpzevJtpmb4XdwoWF30lpydfN0fHr1+lECds4TWC
	 rSxcuifAo+cOjIcqXzmIn1fbYXZl/5kQKE0Sjc0NudlvO/Sh5JRpVaVWWHyBkY7V4MYjw
	 kCy8lOJrQwsiXDQ0PcqhTlQOnJkBBXt9H/tO7iXFsnXiupQWzC6C1xzGuUdFko2552Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321185;
	bh=lhm0gouP9juidLmb2K+B+OvCGAaK2GcPdVcZiAjusoQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=d9ood00KiyF1lcLGCs1MtqD5IEA0zEZK+0w55+HA8COKi/q0qe7bWL5o4AJoQeD1g
	 /nSyW/WENESN36FZ7k4pxDe23xLwSeZmsUYBIk9WV24U7PWVt7P+J163Hw0gDx8NsW
	 +0y1gLhXE86UJH354yRAfIl7bIwRbNkgpbnPuDzcTzJ+KBY8+4kgE9TiIi1ZPhdClS
	 zFLDqupOtHsyTIM718DX6or2KJILb7w0V6tcxoAOoaTf/HXxsWMtgS/4w+gAYrn4JC
	 OcE6EBC8UxrBqcBLTj2nLUxHTXJutojzjepaMFfrb5AczRwDFiPwT7PNLUIRYNbr+v
	 7CojBXwqJvlRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9208740569;
	Sat, 26 Dec 2026 21:39:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EBFD43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:39:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7BF2B4008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jvLlJoyZZSqh for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 469E840068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 469E840068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:39:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5C6454E41AD5;
 Sat, 26 Dec 2026 21:39:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 22D59608A6;
 Sat, 26 Dec 2026 21:39:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CECF011550051; Sat, 26 Dec 2026 22:39:39 +0100 (CET)
Date: Sat, 26 Dec 2026 22:39:38 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Pieterjan Camerlynck <pieterjanca@gmail.com>
Message-ID: <azAwA5y8iryYK7am@windsurf>
References: <20261029213538.690273-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261029213538.690273-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/mraa: remove package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 29, 2026 at 10:35:38PM +0100, Yegor Yefremov via buildroot wrote:
> mraa was mainly meant for the Intel Galileo and Edison boards, which
> have been discontinued for years. It has not seen a release since 2.2.0
> in 2020, and its listed developer no longer has access to such boards.

This stuff is actually not specific to Intel Galileo and Edison
boards. Check https://github.com/eclipse-mraa/mraa:

    Raspberry Pi
    Banana Pi
    Beaglebone Black
    phyBOARD-Wega
    96Boards
    ADLINK IPi-SMARC ARM
    Radxa CM3
    Radxa CM5 IO
    Radxa E25
    Radxa ROCK 3A
    Radxa ROCK 3B
    Radxa ROCK 3C
    Radxa ROCK 5A
    Radxa ROCK 5B
    Radxa ZERO3
    Rock Pi 4
    Orange Pi Prime

Also, even though there has been no release since 2020, the project
has had commits last month.

However, since Pieterjan maintained the package and is no longer
interested, and nobody bothered fixing the issues I've applied the
removal (and also I think this kind of abstraction library is
silly/useless).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
