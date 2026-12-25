Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D39606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lXUlks5F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E16E640AEE;
	Fri, 25 Dec 2026 17:20:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ki4fowjbbOGh; Fri, 25 Dec 2026 17:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3390F406AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798219203;
	b=KIhUbbunuj6HBaJVGAr5zMAnGjI0weRagYSWbKgkW1NHWncJlZhb1NL6OHrHYkm8rxiQ
	 Q2YxGBMwIKvUEHUZWiz8vWdsBU4yamLHs7wR77pLtuGL4L/MIJQun0O9AvkFghJrLv4kY
	 jFJB2LRe5Ev9CZ/cPDtPsd/yUVrVLu5zjaCwf9gTf4DZeEIW0mJZ8q0iLfqG32ld1hNlO
	 qfbwhuPoe0FYE2gve4avPQUnfSNXwnTaS4rodti2RSy84EDIXLBUclcgXo4y8CHkolgxF
	 5jGW6ZxggF+pMDJi6p/BL9HqzB/0m9b7KG8hEWWYZV6Qi+2IBzr7w4ninqlXL5SCI2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798219203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6n/nXElb3sctwDkDZxaS+i60YEF3i/T8qAYAkHGZssE=;
	b=tUStpYf8B9mwth6FA5Kv9qJH532RrRttodP+VfhRK+tIVq5OVw9IvhUNIoylSPsYA3o+
	 7T2hQERDOoHoN83HaekU4lecKFlAx6uHCAFX6maFcQZFPcperhNTLYyhH9kZTWrt6iUJD
	 E17m1tIeIEU1rrN9IeNX+sRuim0y3YbY9nsb/FwdvG14WrzJctAQ7pxEG5AjCXuW5F1l2
	 Ge3RK3RJpqm9bWuopLxjUxNQkOCIxhkPK9l/RslNf+Dd08dbs4+Y9/hE+B1YyAV7GdIRE
	 9O8cuyZRjIvIFPYFEUhqtOZsmMHQPMaLt1EkLYX54L26nf1kiarcQ5iLAvgGr+JAW3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798219203;
	bh=6n/nXElb3sctwDkDZxaS+i60YEF3i/T8qAYAkHGZssE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lXUlks5F+9xbM4fNfHwuQoxrBpefCSa5HHSTUo+AkgEV6yxO4qgKv2n1+wFIunY+p
	 Pq3OWxpYK/y0XDHVgLaYfXXKmIwShtwmAb8AlMVRRSoRjc4LfkXQgvpJsrLIzGmDoR
	 2diixQLBl2kQdU451p5B/TAjapSSjKfFIi84gaNfwe+VUOgO+WcTqXuL9+kOTwPAL2
	 3n4OkGLLdfqPTl8yAswCyrSFTO4fmX49ozIz17luYlXgfvxxPUl9hdLKNWJ9U5tOXA
	 wb8bsa2Qvx+xFcazg/2D9wrK8Z7zh/VBojKL2/Px1AwjkOy1vC/Pt4ac4KquP0b3jH
	 fDH5Ppb23O6lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3390F406AB;
	Fri, 25 Dec 2026 17:20:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A2D0345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:20:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2777F400F9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:20:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BdLwlP9kNV8y for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:20:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CF1BC40068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF1BC40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:19:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B6AA11A1C13
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:19:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 83841602EC;
 Fri, 25 Dec 2026 17:19:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C822511550051; Fri, 25 Dec 2026 18:19:56 +0100 (CET)
Date: Fri, 25 Dec 2026 18:19:56 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <ay6lpUz0zjRqWNZ0@windsurf>
References: <20261212202938.17878-1-buildroot@bubu1.eu>
 <ay6EIsymZOe7dKYs@windsurf>
 <756eae27-5e6e-4dcb-9162-cc406a664895@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <756eae27-5e6e-4dcb-9162-cc406a664895@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] boot/grub2: honour BR2_SYSTEM_ENABLE_NLS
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

On Fri, Dec 25, 2026 at 05:25:10PM +0100, Marcus Hoffmann wrote:

> It's auto-closed due to the Fixes: <issue-link> in the commit message as
> soon as it's pushed to the default branch.
> 
> When going through the open issues a few weeks ago, I've noticed that this
> didn't work a few times in the past because the commit message used Fixes:
> \n <issue-link/reference>. A newline is apparently not supported here.

We should indeed use:

Fixes: ...

in all cases, including when referencing autobuilder failures.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
