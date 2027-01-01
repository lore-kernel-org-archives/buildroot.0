Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FCD606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 09:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=enP9/JTo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C442407A3;
	Fri,  1 Jan 2027 09:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CVg590NaZ-4h; Fri,  1 Jan 2027 09:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B5C2F406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798797134;
	b=Zz32tzp1Q8Xp/rzLL9WhpwHGE7m6atscbJftPPO0MeUmKe4nku4615lAmOTXtXQtN6ti
	 paSr3bCJ2hgHeFYYFHZ2lyGFpTmTEP24sG6jA+Z8fFMx/6UqwWtMF11ldk4MgWHtB79Au
	 cZh0VpQdns2OqzJMU16SvavcERAkC1KEvNlkvza6nAK3jyuWG9q0I7QufO5NtsnPVYq+y
	 aa7R8limN5sYMevJ9C/hELkzRtFEV3R4B+qD2DQb3E0PgCBVRyku4kIdkRBNrtFQgJncv
	 x3fVztnJSP06eo79pijb4a5VRyFwPdTVWnoeNKnwIVzwSW43LVCCDSe3/Ys1BVbq+Dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798797134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eZUbK1S6demRw4E7z5x+TzLWDJekeRpaxO2gqlrA6gk=;
	b=GMlkJUCCFCXZl7TuJgszLGgEL8NiwwZ2P/ZNGou4TkGTJifi9N+roa2AJql5QRGwyZTp
	 71TT4vct1yCW1isxrjfOGtmJOiYgFR/DJ6YrP91I1S239h/TL8PrTU0XOqhj30AsFMHiD
	 hA8u9pJ7PYESriL4Gr7HJaAIlVeTiYmgRzDEHBD81JcOEW+XFqPMIDI3Tw8nbzCTnP7Ud
	 ByTI8f1e1Xyu+eLHRGYiRHgn1QZqjDhAX/AW3nUgyVwr87nI3UMV0IThoHfYXJcXzcsVX
	 siv4ITd0Yanj1Ul2h5/Ab+fRlun/CPcCUBWy49ULjN9/DLFMiPcij9VinB9sQejBi2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798797134;
	bh=eZUbK1S6demRw4E7z5x+TzLWDJekeRpaxO2gqlrA6gk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=enP9/JTob4BVllpjv1RqoIA6v4qSEkjiRk4i+owTusCJu5T7GkvCSxaNpbj4qtuH9
	 iYbdeN3ATddL2mxtd5CP+kVAsMAAPIHSLe7JtbKRyeR53g7eeMKs7EGmugHRIwCyDU
	 Tohy4pCWOFl1zSuw1Pyc2h0Spm5xylkiQ2aWozhpIgD+VS9IsjlQyHGfn+EIkpeIHb
	 hcUONONYaobi4Hu6jp9HvVFr9liOvVRkf0UXDrWVUHPnklhzxu2so0O3YhdmOjN8xx
	 KafbuMXl2qV/ntkLzNa59esj/c0Agq9Ysb9jB6yjTWgaW5iLXtp2APU23H5M/7Q8Qb
	 uUCdhe6F5NC8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5C2F406E1;
	Fri,  1 Jan 2027 09:52:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 240B73D9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:52:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 15583400E2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:52:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vR6Ld9ZEqZpL for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 09:52:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B6DF1400B5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B6DF1400B5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:52:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 17AB61A0300
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:52:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DA421608D0;
 Fri,  1 Jan 2027 09:52:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BD25A11550051; Fri, 01 Jan 2027 10:52:05 +0100 (CET)
Date: Fri, 1 Jan 2027 10:52:04 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azd25aWLbiFiSW_W@windsurf>
References: <20261231134901.247217-1-thomas.petazzoni@bootlin.com>
 <CAGm1_kuz4h45zZLdJCpc8AZe-WsvjBAak35GNbuq18+E18yo9g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAGm1_kuz4h45zZLdJCpc8AZe-WsvjBAak35GNbuq18+E18yo9g@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-automat: fix build without
 host-python-wheel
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

On Thu, Dec 31, 2026 at 08:38:28PM +0100, Yegor Yefremov via buildroot wrote:

> I was working on this but didn't have enough time to reactivate my
> closed PR [1]. Can you add the link to this issue [2] in your PR.

Done.

> Have you checked all the items in the "Contributor Checklist"?

No, I did not, and I have used an LLM to produce this one-liner
patch...

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
