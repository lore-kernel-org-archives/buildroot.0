Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8BF606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H4MVionL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E21E460626;
	Fri, 25 Dec 2026 16:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wb6HeDeiGnnu; Fri, 25 Dec 2026 16:26:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 217D76062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215977;
	b=X3ynQMD8ODleQ5DSTi9bqbUIg9UHclsDsZbJHi1/YHw9sx1TQpabh5qEWb5epr54N/X6
	 LVCmz9xIj/m4EC2O9kN92T8CgAGLfu+nnSf1BJRZGxD2NHZ9z/kedVUUFxIbr4IQqxxRH
	 LKBX7FJgBGirbkYQj7bJenjAhLFlZJ7r3Xfz4GPDq9mR6QkGAQ51usA5Ow+IsJW5YCtWq
	 /cnL7hXX7aBhMA4H5cgk437wNo3nqITnhNvwuuSmAs5+Hmp76THmU2I4BXIyWH2ISSyDr
	 Aggw2KDj9O0sxkFZeSgI4mrsyNdDzlSCkS+TOABShDXfPFFApJYDEW7eJ65/KyxgKlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LubP8Yhu8A26697IaMs1hrZSNUEX2SjXwbsduXwNZt0=;
	b=Mr5OGjLigreREAcs/XsH+jZWbxB8UCxdkoWiK5ljbcIT5LWxA2l1Fs2r7dODWzjoc7uW
	 DZRxOWd+pWTRe+dl2AdMC3TULGgYhb7CPm56oQkYJuo/1TJyInDwxYqWJK8VakJ1vW3Ow
	 Ps/JTHftrkzwMdstzSnzKPgYNdPuVyU/C9MyOR/SPeccHqcLUA0vd7hVx0mpm8D2zez0b
	 4o0cJNOJttEe2kmHUiKJtWmiyTQVHa9N+uYI1HwNlCnHrdl1gklIHr+LYinkYzV3iRNHN
	 U52ehFS4u09KNjHiInFX29GhOZMEkz4J6CcQSDUB3kRenpXO8H9awV0P0F5lVTLjQng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215977;
	bh=LubP8Yhu8A26697IaMs1hrZSNUEX2SjXwbsduXwNZt0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=H4MVionLl3rqWHvPWiI/DSX4qh7EhEBPuwJD1rpJy2Bk7v2S0Pe8gmmjPZOwX0y3Y
	 RHpBprNJ6IFO4y2geCnZc+ymE+LBZKjo27C6E+Vnhyntp2fEhWt5w04adAMQMeQoJ2
	 KLqh4wER3GTE/gfTPVBsqH5FFh8LLB7GgnWiMD0nyiT0t8bxnm4bzH7ogM0S7IF5lU
	 j6vSpx8JtFZ4eIHqf1uKs8mIeHhCAuApJsxjK4IGisZzNVKs1r0OjuKhLd33ThtmPM
	 W+vjKvKAByUQZDqrmG83XEeBTw9VTnvAz/LE/wpDtHPN+v3XTN/8C1wAEojbr5i4fi
	 tN3c5qH8oX/0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 217D76062A;
	Fri, 25 Dec 2026 16:26:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E98D222B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:26:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF455400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:26:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NCZDVBiFfHPT for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:26:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EEAC3400A9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EEAC3400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:26:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E9B591A1C0F;
 Fri, 25 Dec 2026 16:26:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BDC75602EC;
 Fri, 25 Dec 2026 16:26:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BA49E11550051; Fri, 25 Dec 2026 17:26:11 +0100 (CET)
Date: Fri, 25 Dec 2026 17:26:11 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>
Message-ID: <ay6ZHyOwknub1QZB@windsurf>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/11] package/bcusdk: fix download URL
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

On Thu, Dec 24, 2026 at 07:00:49PM +0100, Giulio Benetti wrote:
> The old TU Wien URL redirects to an HTML page. Fetch the same tarball
> from the project's SourceForge directory and update the homepage. The
> existing hash still matches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4de14135a7f30966b2e3c1afd474def1403f178d
> 
> Fixes: 94e147012bd4 ("bcusdk: new package")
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
