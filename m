Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7237B606A689
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NXSewgY8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C6346071F;
	Thu, 31 Dec 2026 16:59:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23y4Ee1g033n; Thu, 31 Dec 2026 16:59:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 736C960707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798736381;
	b=Ti3srmJHYP1B7QCyPBsv06tU0NNVdakZJu8WbMWkaPklPAZtZ9IzOeVqIjS9zQBa0R6T
	 c69Nnx3Vf4xsjVHEU6ORU1sawrAeZ3rDqJlkI5xm5jrPkx85oQja58TSu7/tKZItayJt4
	 jk0aBQFVNWh0F8Et4fedAOPeQEO7XAuUeylxrdenj2+ayK24Fjpqh+RESaVvUums5nRRH
	 u1Cr40z6Wjd0P2BTwwOC/nHAFfWSFHEXnSrVhfyS8lZ6jNHAWqBKI+rJ7n66UBO124l+6
	 nGhcm8ZVxjuRWd7F6dF9KCy63K62r2i625moFK62lltRcShRAkUcSgUIfwWbkJBE+EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798736381;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hv2wQURcbSD7gxipi7aKwHOuJN3MGKi+5v0qb4BPdtk=;
	b=RplMRdjygfk6pUMYPQhMSQQbixF05+cVILFXAt5zvG6JQn+be3FQSQq5T3KNcaq1mQAB
	 GOuzIQJ3TkcQ3TwHvc8DMCsvtEe48n5Z2CCuxSN+9SS8q1lrxuYU9lWROWnlZUXZXttW3
	 H3CCq5Wegbt7zkya46VsGKqnr5PyypvBLJInqWP2CMGirERUqX6qY4XH1XudjrhrtL5/X
	 XXCwcH3Ok3+U6qwCNwQovSbq00Gqxo59c1owUFDSHGATSGYzldyFrw4CozYigYuGLfePB
	 sUSJXOYkQ9FuTKBznWA4KhHotHJF2EWJIs6IY7J2TT2fpRypHXJRL2sVqALUYa4GvYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798736381;
	bh=hv2wQURcbSD7gxipi7aKwHOuJN3MGKi+5v0qb4BPdtk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NXSewgY8yp7QLLCg1jz1jKVNlcSXfggCZ7Eu6S7J/GQGUrJdM8O7Y5x7p8vEJNeK8
	 AiKoAVCKGCKMDnGz2v39+9GVUU+5HxKx74FYV5U5Z2OGlwDc4Ag/Nl7CMTMN3EJ/r0
	 fP/PFcsW5LJYLSzFX5zBwOdmLqNM+p7aRAIMaBHPOLojN6OAkAhxEUOZVIQcOPYAqX
	 xmsadlRahkq8yvefYNXP5V+JtSSLgbKSFTHMSqabtCnp4FcClP0aF8K4JRx1I3xkCt
	 gNR7DUFK8xf/Hod48bMDgpD17ayCV9hIw6n7gCE1sGTioYd/0EkEkcF9XX5gz/a/DL
	 mIigtKXJxyQNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 736C960707;
	Thu, 31 Dec 2026 16:59:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E605E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 343294018B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SRdsANHEKktZ for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:59:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 29A5640074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29A5640074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 0FE1A4E4014C;
 Thu, 31 Dec 2026 16:59:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CA661608A6;
 Thu, 31 Dec 2026 16:59:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 225BD11550051; Thu, 31 Dec 2026 17:59:31 +0100 (CET)
Date: Thu, 31 Dec 2026 17:59:31 +0100
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
Message-ID: <azaJ1s7QBV4mjo1-@windsurf>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-3-adam.duskett@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127112507.2594905-3-adam.duskett@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 3/6] package/flutter-packages: bump to
 version f455dfa6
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

On Fri, Nov 27, 2026 at 12:25:04PM +0100, Adam Duskett wrote:
> Upstream removed the following on commit 4e4cddd1:
>  - flutter_adaptive_scaffold,
>  - flutter_image
>  - flutter_markdown
> 
> Update LICENSE hash due to "All rights reserved." being dropped from the
> copyright line.
> 
> As the flutter-markdown-example package is removed, switch the runtime
> test to flutter-animations-example.
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

I've split into two commits: one changing the test to use
flutter-animations-example, as a preparation commit, and then the bump
itself. Applied to master, thanks!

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
