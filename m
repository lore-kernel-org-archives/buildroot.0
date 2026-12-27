Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ED0606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jxgf/8eJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D04F4808C8;
	Sun, 27 Dec 2026 23:00:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1TddKUq8vy4M; Sun, 27 Dec 2026 23:00:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E74D6808AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798412454;
	b=rw/7kP94Cfk4cEElTYOA+pnBR1LgZz5MEArbSMUT0oh3GkVAYIowj1P5AbqCGBmHUOPG
	 YQKAHIBq9QXXshbdM00A+hXcbVJXOJFiJGA3yx0ugjMhfChrzcTdqFWUJ3nD2wpMRLKQ6
	 bH6wkk7VWgO3n7+uNWZriEwNznY6zduFwyXvEG8O15FWB/LzZjjP0PuAGC1RXIlnadVWl
	 xKIjaW6W7WZHZyKPE9vY/dVg9lkSvkdBnW6lO2sEohrgLypVjkvR+uSHJr6JFM48cetcE
	 44tPC7eYKbEcwFv6CfTH/mXbjqeaXvcfyVq4hg19Hg2hNNmyvy9INVCq45lsfoerYFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798412454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XIu19tM1ABv4OhK3pOLQk/H3T6EMK8gL6AC3YyDHEI4=;
	b=B6WHRAN9YSLwvCNZDxT7PPtXTOkYMJOjyvLFSGQ2yxDmv5wiAKdHBmaNyGKV6AXgAtPV
	 bnn7XNP8bVuUcZ83y8xvSChAJHl8cTSU0CcteXpIaDWiAJPp3O3rKDDSmJO1tyGgzk+qE
	 yy3pxytKmlOfTh/RxZisZUXL3Dszv+Kja07JIg5kIijN4WHOl3OtJ8P16eB5BxQ5TBUB7
	 CVsszU/Yu+ShkpSjF+31CErvAvaGeKDzMEaJw6gyK3Uscqayon2HtX0rvd5uO9PSJ8GmA
	 yjCWTa91dCvg/gAcQByBg3v3JI7T57ZrImgtRbTcMlNKcaK3qKnfPnghCRIJoDwxG8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798412454;
	bh=XIu19tM1ABv4OhK3pOLQk/H3T6EMK8gL6AC3YyDHEI4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jxgf/8eJLVhbXqvjJSdgZcX8eJLy9QkQvSO4iSQdNcFAQvl9qDnbcwM1LBlLzoGQ+
	 TEcXe9x2Hcm3af8+yonPkb6b/2EV9XPa3FI+pHJt+l+NuK+FswKj+1WgXAcP27fCPJ
	 CvyG2lIhEW4wl+PlMAleaM7pM5/iZcJ/Mg2HUmoifDbg8Fg3MKnWU/lXa9voE7flke
	 6FuTTfAFg7zPXzFc+NWt2jDMdBlhs0xYa7yMpAxBK5/eP3mwKn4LnAZTchsMFB13Il
	 z7GOIl91dBQyyqdsMdugCVPhrOZdmxG4knXhUhxs8vYrozYwlL+0TkB6s1aVQD5Gty
	 QRfem9mhd4QSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E74D6808AC;
	Sun, 27 Dec 2026 23:00:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C2EF7AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:00:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3280F605F8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YhNQYvSs7jab for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:00:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 55B3D605CC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55B3D605CC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:00:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 695FF1A1C69;
 Sun, 27 Dec 2026 23:00:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2D4A9604C9;
 Sun, 27 Dec 2026 23:00:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1D48111550051; Mon, 28 Dec 2026 00:00:46 +0100 (CET)
Date: Mon, 28 Dec 2026 00:00:46 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Marcus Hoffmann <bubu@bubu1.eu>
Message-ID: <azGYdxfqS8fVioL2@windsurf>
References: <20261206190042.267471-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206190042.267471-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/nethogs: bump to version
 0.9.0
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

Hello Marcus,

On Sun, Dec 06, 2026 at 07:55:29PM +0100, Marcus Hoffmann via buildroot wrote:
> This release contains the upstream fix for the missing time.h includes,
> which fixes the following autobuild failures:
> 
>  - https://autobuild.buildroot.net/results/7b3/7b366de7f70fddb755de01a096e57d3a01b6e275/
>  - https://autobuild.buildroot.net/results/8f9/8f975abdb9fea5d6bed0d8cc34c219ffbb5c2ea0/
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Thanks for both patches. Can we have some Fixes tags added so that we
know which commit is being fixed, to help our dear LTS maintainers?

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
