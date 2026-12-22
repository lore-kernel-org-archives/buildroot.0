Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE106606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n3tHZe+e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84A9C60A5E;
	Tue, 22 Dec 2026 22:41:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G_6gCTt_dNG2; Tue, 22 Dec 2026 22:41:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A1446071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797979269;
	b=Eh5VJFVDEgjsvlz6f51cf2DKykS5I02E5KjpfS9Ydt9ZuwTiAhb6oO6s3uU04VzrO4zl
	 MzNXv5A7u8/vIYxzlvzbdMsRnozXPK2YW45YRMInGt2ha5aKuqHtQ7H4KwIgIttjRs+pA
	 ZDkaB7dSSHGAE6nV8uHZfdi+5SMxHVHaCXfM7OoNEkQjEJGQN1TukWyVum14N8Y2+gnw+
	 JhfsJzUPV5udFT2w6dWP7ZmE6j/3EUjAp/bKZGSrmK3WWZsfLa48Cak87Lrs0lJ+Ke9oA
	 OsmHYLa9CyjgBGYtH93a3GJvHi49ZVUKGHheNCPsxTcAh5JmqpuL3E9PtATDhdi3KyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797979269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8Oh+vpWri1rMAvDuABAFDPjheqbPS4pvyDZ4d/kuP/4=;
	b=AEiHd+iLrNObkpCw8kd6Ay4TetQ1UjC6czZICRIZcTX/b5096iFFkZbA8spOxkPpLmsd
	 waGWpWT2fHtw+MIl9UYx5ejg6nWrfVCLB4HDgg+kk94HFbIwEemmOWBZT+/3Dq2Va9Fuj
	 1DVTigSedktvrFtNPcH2mZyzsUA1Nc9iBDGB0gPn4FgWg8T3haSjulYfEvZctBVy0Eeni
	 xuGBw3y+6vhJZUG5/CKUXq4uyYywx9wi/H3dstxfKf1ZKbPWF70FoPAUlm6uOgmx5M73Y
	 1sDcz96eQi9bNmIqCxLX/rjLtEapPfGegnUgO1BwK9lRZN0DlIxPiJGrzNL4YZdL7Vw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797979269;
	bh=8Oh+vpWri1rMAvDuABAFDPjheqbPS4pvyDZ4d/kuP/4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n3tHZe+eR2UhUs+MXx9C/xGyIiR9/ppKK1dNTYzaA2EhCFlH0g622RW3FSD+2K/VC
	 1fLizXZMW0fXECJpbMz1E5YHiYTVa8yE3R09DZdXsdjRYs7bS4URG0wjQNzE8V6u4/
	 bM5Fy9LGfbuQBhr5aTuE377n9h4nLcZl8W6YjZcuMuYX8P2n6hXhUHJux0zl+XmuqK
	 s37q0ITTWqSoF7ZS7y1ZQF6uVq9DfAT0wMF6aadnJqD5LSUyHHRrV4pkgqzFoKLYkq
	 KTGMzGXT784sWqJ9vOGAVttpwDOhDAPZ1NTmFy9r54wp6/NK0NpAGhDvsf5B5AYCks
	 h78cam8NX9Z2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A1446071F;
	Tue, 22 Dec 2026 22:41:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6043F75
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:41:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5DB136071F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:41:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E6mLnI2bjNuW for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:41:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF0796070A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF0796070A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:41:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A6F4C1A1BA6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:41:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6D322602E5;
 Tue, 22 Dec 2026 22:41:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 117F6103C114D; Tue, 22 Dec 2026 23:40:58 +0100 (CET)
Date: Tue, 22 Dec 2026 23:40:58 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <ayr70G2tAzENLI8r@windsurf>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
 <72cc0b08095a953bf427c5bcf6890c5fbeab4ca4.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <72cc0b08095a953bf427c5bcf6890c5fbeab4ca4.1797694348.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 02/15] package/libva: fix build with
 BR2_SSP_ALL and without PIC/PIE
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

Hello Giulio,

On Sat, Dec 19, 2026 at 04:32:33PM +0100, Giulio Benetti wrote:
> meson checks if the linker supports version scripts by linking a shared
> library built without -fPIC. With -fstack-protector-all this fails on
> aarch64 and riscv64, so the version script is not used and the build
> fails:
> 
> ld: va/libva.so.2.2400.0: version node not found for symbol vaCreateSurfaces@VA_API_0.32.0
> 
> Add a patch to build the code of the check with -fPIC.
> 
> Fixes:
> https://autobuild.buildroot.org/results/d56/d569aff5afd7b1caf521aa0555c7d7d48ddcd749/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks for the series, but for all of those patches we need an
indication of which commit introduced the issue. Otherwise our LTS
maintainers will have a huge amount of detective work to do to figure
this out... We must help them by making sure we provide this
information directly in each commit log, ideally by way of a:

Fixes: <commitid> ("<commit title>")

tag. Worst case, if finding the exact commit that introduced the
issue, then reproducing the issue on 2025.02 (oldest maintained LTS)
and reporting whether the issue exists or not can be a good enough
alternative.

I'll see which commits I can merge regardless of that (there are a
few), and I'll mark the other ones as Changes Requested.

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
