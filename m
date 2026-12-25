Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D69606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X3BVQVmo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1AE6406DD;
	Fri, 25 Dec 2026 16:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vwE0DmDVC5bv; Fri, 25 Dec 2026 16:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E13F6406CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215676;
	b=ZSwYUek05pHqd4WH3Z6y3wxKFaWUnJHBcfoTeaGT7XUuX6MmJfSXN5yW0Y4bcIJ+2M88
	 vIZaTGabMzkyLgz3HjCoPSovfgT9H2YL45MRcCnq9RbP4YhyU82yYpAiYMrg7xs1UttPa
	 aEYebfW1DklphOjaZT/UuXnLz9vVmZu5UEb+5OGGRyDSyQuU0psVJKiCbe8Dwj0PRJ05i
	 pwSPS6PfyT904ZLUy+1MEVuybfkDTowI7DdkaqrE/WYsGd4FCywmtVkUfYj/4IDUBg7R7
	 ap80fUEpirmQU/OqTrS9ZD1HwbJbbadhVqafvIEMJHRyYXn//fJap7YJf1G3WEEeUeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tu3K8vc2JPllwfQxTFe28erKdecI0WmA9sKJIL3jtSA=;
	b=jCQNrcseEmQotvQ4JMEDKernGo4V6hMkS8h1WLJDjko5JlZn6DrUqQOVzyei9/sOw/5V
	 8agjHmcKf1pmka9j248majHN9J9K+zwyhEDcO8OFbCAX2dDcbMKHTHBwOuS7hTXEyUkZk
	 yEciOMg7ppJG4fv1AWBS5ARsOat0ipJYZoZ1clCCwXExekpbsnGKdM5VKa082tkS1p1n4
	 Ls2MrH+NQNkckF2hBlMWIgBR7uNbWZOtS1Gil+6WN4zUN/9NeIqN2k5PS+yvivOmOFalY
	 zyoQeV0ZXRaFWCbA20LJPCF4g1lsHljG9XB7Y8hjBJ64TJzpPzKKpG7ACQYGAcRK5wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215676;
	bh=Tu3K8vc2JPllwfQxTFe28erKdecI0WmA9sKJIL3jtSA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X3BVQVmobZoZnUrgotgBbCsRQ4wFreGOD76PR5vvpz6f08IRP+vQyUMgUQ3+F5oMS
	 JQezwrIPs5IVdmH4ouImyN6Fa7lFquDts7Zya/FXPWCVumae+cTHmgBzHFi34wI+FW
	 /bCESAgpYxOJYYoa+Tyr2BJiQyU9Ez1qe0L/t4ORd8qpXScQN9W7Ee+SyuFuep1c4u
	 9UF0K4hImyJAalt5A8Iw98cFYgk94OBoQs8CTDcw0PUZP37E506cXo53wEKA8k8U/E
	 p5LbUwcMWr6DIXTkkGZm4s4z4uD2L5HzU9pt+2Rj5d1I/Axa74UtKMLB6XaDcBd2wo
	 MCkuWR01qO7Yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E13F6406CB;
	Fri, 25 Dec 2026 16:21:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AF9C2FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:21:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2677160626
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:21:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HkCVPqRcdMaP for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:21:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5458C605CF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5458C605CF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:21:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 598681A1C0F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:21:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 274BE602EC;
 Fri, 25 Dec 2026 16:21:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6DED011550051; Fri, 25 Dec 2026 17:21:10 +0100 (CET)
Date: Fri, 25 Dec 2026 17:21:10 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6X8_xtMkWNakqu@windsurf>
References: <179821459089.2182616.11078385478627532297.br-v2-1@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821459089.2182616.11078385478627532297.br-v2-1@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/trinity: fix x86-64 build
 without optimization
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 05:03:10PM +0100, Giulio Benetti wrote:
> With BR2_OPTIMIZE_0, GCC uses %rbp as the frame pointer. The 32-bit
> syscall wrapper needs the same register for its sixth argument, so
> GCC rejects the inline assembly.
> 
> Allow GCC to omit the frame pointer only for syscall.o on x86-64.
> Upstream has since moved the wrapper to dispatch/syscall-exec.c.
> 
> The same source is used on 2025.02.x and 2026.02.x.
> 
> Fixes:
> https://autobuild.buildroot.org/results/fcaa2bec4d4d47d3fa730f6330759c2ac97f29c7
> 
> Fixes: 092a4955cea8 ("trinity: bump to version 1.8")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
