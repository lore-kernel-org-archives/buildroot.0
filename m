Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF754606A689
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b/ympeLb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87042606D7;
	Tue, 29 Dec 2026 12:53:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGT9GaUKhZRm; Tue, 29 Dec 2026 12:53:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B400D606E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548815;
	b=U/hM1i5IzlrMgulZwkvE9DCL2DX6ZTmPFn3n4NS6dXGnEXU8tW9U7G7q6JBWwZK4LTG+
	 OkoInm5Q7OVai9jZ44+oYsG7Z7JuFWXA3gjT3B5KEifcUkc3MyyZjNLJoqhTf0W4Uw2NY
	 30h+W+F5vdJsl0CnQMePuXuR/Gm/EAJhdazC7YOdC5VhV53lt5Bfy8CKD1HU5PLeeqlYN
	 fs6bzzlnemRA63KwT4BHnvvBd7LOK3bowzqu9zKy5XvkYt30Pf4mJ2HPA17VdeXDbCicA
	 quwu0SbJX0O7MGqW2lu5NocD7A3BovEMl5ru/kabHQLp1/RI3Db+EtQ+ntB4WIcUaBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8+dtd4TtzNiIjSpZwycz+wMtAWGzpKn3ZR0FHuxYHSo=;
	b=rzzEpSO4AJQ1V7XhK2ErKi3UfA+97LzBDtPyL57dndGE/UlQOHhTy6/O03tc7GnVrrcn
	 4N65upye8G9JzZQK9sNW+wuSBOQV/8S0OhuGPLi4lk/PH0rQpt1uQr/PQuNNe9hWk2RXY
	 A1xDbNzFsNGE8sV0VMkTlBYE1wBy/ze8QKj22cwwDM8D+L/Ngngz8Ox5+4C329vR3GcLq
	 tIl2VpCeKWBJwqFYYePMoYrVjad5ZApCy66hcrPqSBBQyt/PyCLWYFAeYj+ye0kM4htSg
	 67uf4hESu/jOD2mvFLT59mhFTPC+hRy0NtSp7HFYtHRTLmwujEEFRdYIBmpuhxI0uYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548815;
	bh=8+dtd4TtzNiIjSpZwycz+wMtAWGzpKn3ZR0FHuxYHSo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=b/ympeLbpKMZQoywbtIl3J5khGMrExSdBUu+2AStlASakBIT9+/GSQz5UOpmVWEJB
	 R0wGMZ3cbHrcMBRQpRSxanwlKgec1MXhmi768rv7XqJ9ar37ZSy0n+ilGeUyqP9xCd
	 YuicwpqG/POz9yEF0uxYQEN6vhF8rQyHTj0X5tG8DISxWzWsDPlkHjbB3uoMpJmftl
	 HyEaL1ytILZTEyyTsw2g0i2iwT8VCder7oJVJMtFDxue+jZcvbyK9f0nkBI7SAmVUq
	 l1AGf1fPJSfz8bLjfrCltOhNJIEmqsQ2X9vlbyPyYQiwVwzMII1DZDAEfBTcpwE6zv
	 Nn19EOVRmYguA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B400D606E8;
	Tue, 29 Dec 2026 12:53:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C51EB296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B66AE4007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 26JXZ-gdHYOu for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A07E24006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A07E24006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:53:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7771D4E41B28;
 Tue, 29 Dec 2026 12:53:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 39FAB60772;
 Tue, 29 Dec 2026 12:53:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E986911550051; Tue, 29 Dec 2026 13:53:27 +0100 (CET)
Date: Tue, 29 Dec 2026 13:53:27 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Mahammed Sadik Shaik <s-sadik@ti.com>, buildroot@buildroot.org, 
 Bryan Brattlof <bb@ti.com>, Bajjuri Praneeth <praneeth@ti.com>
Message-ID: <azOtHgapIAVHuUoV@windsurf>
References: <20260922084708.391207-1-s-sadik@ti.com>
 <20261223141111.3536891-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223141111.3536891-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] boot/ti-k3-r5-loader: install all tiboot3
 variants to BINARIES_DIR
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

On Wed, Dec 23, 2026 at 03:11:11PM +0100, Giulio Benetti wrote:
> Hi Mahammed,
> 
> > +	for f in $(@D)/tiboot3-*.bin; do \
> > +		[ -e "$$f" ] && cp "$$f" $(BINARIES_DIR)/; \
> > +	done
> 
> I tried the loop with no matching variants. The glob stays literal, the
> test returns 1 and the loop also returns 1. That fails the install step
> on a board producing only tiboot3.bin.
> 
> Please use [ -e "$$f" ] || continue before the copy. Please also
> propagate a failed cp immediately so a later successful copy cannot hide
> it.

Meh, pretty bad review: the loop should have been using $(foreach ...)
instead, but I'm questioning the relevance of the patch itself, so
I'll reply to the patch itself separately.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
