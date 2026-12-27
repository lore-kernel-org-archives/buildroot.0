Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937D9606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c5FxEZf6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C374605EE;
	Sun, 27 Dec 2026 17:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id owlgIuT64f2O; Sun, 27 Dec 2026 17:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 800DA605E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393798;
	b=jZ+FHVsrSa69tmW0VKycduKwm+SqI0Vb3EqJg6SknhwYQhJ9GM4Qki7Z+MhhZT1WqHik
	 pwjHNkvQpMVlFQFHD4fQ4/egGEwyN4wXSYe7x22eu6xdx1NWDOS5TFu5P4VAbkNM7GXHl
	 YjP3O1tksyIuNnQ8hC6RWnt+YqVb9LxroLtSSZWbYRDkNIcAndttSTu9B/ikZieWJ5wWB
	 siPZeLoSkAdPkXWx9fXgIj54/eprYF/M2FPL794yLrBgHOdDenkmYJqrtSj22Mn41NwaC
	 CtWXDQN3JKvGFXlzSDyYhgbpRRFQJ8C3Dc0ZUVhVakLpHyVQPad21psA/SYJivSLMqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393798;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wGuU6+X7HUwT3nxqJBgXCb8fn2SPNLX6bz6K2C9XVwQ=;
	b=pGkfIcws9WQt57EFUYYAiUhCLYOdNtti1f95vv2HcbjnPxiXvZ0Q9r9nYbyfIKnAIK6O
	 Xfljw8rjHZ+3aZ7+xPOaxYq/ln1d7SZJfatZSzwwjB6X5Td1Ku14JXMOcdhRqEPoXGhtq
	 UMJAF7PAj+Ywxkupczc9XnoCA4x2tnAM4ZOwGFbTZ8ObSNP6jHBwHJ6r4/4ACjnz46GYW
	 Zw9Y78ao9k1ixiji454XEENRLiD/gptnebgjbwL8r5OmY/paNCT7JPxu10baF2uXmWDeP
	 wMcXp/eqb3VgkMxWpTHht0gEJ66cxon0L422OPs2QbC4O491NATsZBGKFfBZMW0oQvg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798393798;
	bh=wGuU6+X7HUwT3nxqJBgXCb8fn2SPNLX6bz6K2C9XVwQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=c5FxEZf6ETCLP5nYz6gCHYvsPkz5elOR5zvn/3Wah0kRGlQDG4p/38dV+0Q9swkII
	 t9zqF8EtXXr4K1zQ899nxSZ1xafPLyAd34XxoXYB8TBxKAzN7BmGahe0sWph+Zeiya
	 D/+t1UggN/mVgbDRjOzRzsMhh1wxl4qjtLyRpeDh5A20fkg85NDyurIAP3f4h85xkx
	 vTaA8cdRXe+Gk3Ejp6W2u13Q+RW+0fjF2ee1Z8VXpxqH6zrLwQ9P+gx6FV2/PahLY6
	 B7R+WIHXY+ok/S+m0e4UfUF0ABxpNsAf78Bt2HrG1BGzn0fto8NSlqoKC/+ibGHC+o
	 flh+EC7Jidg6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 800DA605E6;
	Sun, 27 Dec 2026 17:49:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 041283F9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DE01040095
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j2DIYSsqtOIf for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CBE594007B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CBE594007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 816564E41AEA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:49:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 489B8604C9;
 Sun, 27 Dec 2026 17:49:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 647B811550051; Sun, 27 Dec 2026 18:49:52 +0100 (CET)
Date: Sun, 27 Dec 2026 18:49:52 +0100
To: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
Cc: buildroot@buildroot.org, 
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Message-ID: <azFPi7R1_iF4vmjz@windsurf>
References: <20261227154243.200670-1-gwenj@trabucayre.com>
 <20261227154243.200670-2-gwenj@trabucayre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227154243.200670-2-gwenj@trabucayre.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 2/2] package/gr-osmosdr: fix build with
 python-pybind >= 2.13.0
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

Hello,

On Sun, Dec 27, 2026 at 03:42:43PM +0000, Gwenhael Goavec-Merou wrote:
> From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
> 
> gr-osmosdr uses GNU Radio's CMake helpers to detect Python and pybind11
> when building its Python bindings.
> 
> Since pybind11 2.13.0, CMAKE_CROSSCOMPILING is ignored when
> PYBIND11_USE_CROSSCOMPILING is disabled/not enabled.
> Without this variable the build fails when target and host have
> different architecture size with:
> [...]
> Python config failure: Python is 64-bit, chosen compiler is 32-bit
> [...]

This seems to be the same problem as the previous commit for gnuradio,
no? If so, why are the commit title and message *completely*
different?

Also, you're not pointing to the Buildroot commit that introduced the
issue.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
