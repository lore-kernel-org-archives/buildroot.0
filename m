Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F185606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LjFYEwQk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 443A980C2A;
	Sat, 26 Dec 2026 21:19:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWprJES3YxQw; Sat, 26 Dec 2026 21:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6530580C0D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319995;
	b=Am9ivxSvnMDsMG0Ghz9RbmN/FfOl9fExaRcvffEf+OrQIKzGEEeOEQGZcqV77Vr1phzb
	 V/i3gl2/ABMaHOj+2zGfcR5gAU6yYqE0khiG1U6fDoqZ+iCn66ABfd9+7XvJ7Gcv338/k
	 FB05v+dv5h3KRjqo5NEkgTzKZQTIJLkxw6Ouhn8s8/ssApakkU57q9xMVs1evscuFJRgL
	 JqsDZYH89uoOJUdHh2SqetV9kpEV4LGTqTEQxiKOpAk97SROXCwwFub96hdVHdXf2fIvi
	 vyMnxrm+uFbwqKAMILPWaoFln3wkkMBMdJDREi2LFWog8ulJCJ7HQQGnm9RyS7JCvSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5KazgHYrsD/5qlg2C0F3eZ+qaxvUWqfh6/zxoaCVbLk=;
	b=rBRDprA2XiqtsWKy1R/JRY8wlvBBorQCBcQRhFY6PVZ2Qmuzy2A9lGdZrmqlJkocVJo+
	 uY0unUMOQbyE8adShD0h70vmFF/CU/adDjDVGJZUTY5HPGcnr1ygzOCBWKpEKptTJj03v
	 lbALamuqhWnrTS3jjnWuJuHXMBRoYRUoXVm1QB6uPaTQTGdIBhYoZKJHzsijMLIXiKVHy
	 1gcGGe2MY1LAR84zuJU+9L8B+11jznCTom/0vSi7Hs8t+BYWlRVScdxv1PvPqMeT3uGrS
	 5Fg8KLWk0gtt08DCdW29MrafECenVbkU2kmMi3StqW/50rtxlG+Av1U3WSwu/TH/xwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319995;
	bh=5KazgHYrsD/5qlg2C0F3eZ+qaxvUWqfh6/zxoaCVbLk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LjFYEwQk1zsIl/sbsWGg9BEacPgtgCmC0lRMBjcva2jUliKxQMCwc1WWMp2BCa+GF
	 jGWPMcZLXvyFSeaq9Y1+JOA8+us/0CddSIqjtlMk6efqVzFOus9/ArszOgUScfof2G
	 SAq1BZjULlxM4x7d25UokXm/4LICcPN1JOUguariyLhAfOkJK1RvIchX/FYuYp0Bgc
	 /Wf8bHHBCaoDOOL2qcD7MEg/SKNAkc5ne+4DxGV4g5SsCMilsIoZEWOzlZd+QU5HXr
	 RMxrYI7he2pz3asW+rch+IyrUBQd8scjBpinVQxV9ulrug3cRFzMCRxDj520HfW7ep
	 oeqpVPeUaEi/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6530580C0D;
	Sat, 26 Dec 2026 21:19:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F2FE475
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:19:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8A77400AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BtoBwtAHymb for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EB7E64008E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EB7E64008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:19:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id BCC22C072AF;
 Sat, 26 Dec 2026 21:19:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A96CC608A6;
 Sat, 26 Dec 2026 21:19:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D74A611550051; Sat, 26 Dec 2026 22:19:49 +0100 (CET)
Date: Sat, 26 Dec 2026 22:19:49 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azAvTNWJH2sMWorZ@windsurf>
References: <20261226150106.543819-1-geomatsi@gmail.com>
 <20261226150106.543819-2-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226150106.543819-2-geomatsi@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] configs/orangepi_5_plus: update bsp
 versions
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

On Sat, Dec 26, 2026 at 06:00:04PM +0300, Sergey Matyukevich wrote:
> -Also keep an eye on RK3588 updates in kernel release announcements, e.g.
> -- https://kernelnewbies.org/Linux_6.12
> +You can also track newly merged RK3588 drivers and device tree updates in the
> +KernelNewbies release notes:
> +
> +- https://kernelnewbies.org/LinuxVersions

I've dropped this part entirely, as it isn't really useful. This page
doesn't contain anything RK3588 specific, it's just a general overview
of all Linux kernel features.

Applied with this chunk dropped. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
