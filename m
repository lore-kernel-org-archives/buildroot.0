Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73817606A322
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j8Oc/ao+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FEEC40613;
	Fri, 25 Dec 2026 14:32:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UA-WAcepy1n7; Fri, 25 Dec 2026 14:32:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A7BE40624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209176;
	b=Volbrdib9hwDYj4dXF5cDGnp8CT6XxWhE0tRY3v8zsTzilsGVYpUjeXF2U9P1hEqaHBu
	 AYJSJaT8JSqwNUIdKj4tdVLqxeSIlowzXweiWoXBj68rfCU9HOFIX/Xan+6oy9e+qYicF
	 Z20mUQ5EJlSRBmyqVIRVCYXgoRFdRQNRrsKFtkRE5kmrgioasMrLKCKZnJlYvSaHBVbUd
	 sxNITRnmDh75D7hp84aUWKHKrYOOt19NyONT8ou7n9UaLFj9+FVHj6JcjuIyyT/7tltCQ
	 YUYyGb4+tDxZ+HprqtzRhvjo5L1vqBWFZ4DB1piZg9G3SOURTcxbZ/XEIeeRY7IraiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XKchY8stKCGu1JjKG5H1y0GpsBAAJN7KOc8psJSKOck=;
	b=KyR34z4mTr42x/H3u7EQDbWn1qsdip+SNK38xm+6OGBOnqdftV6XDs8cUFWuFpdQjOu1
	 7qi391LP+zqUQyKGRV+g8ooxgAgP00n19i77iHdLXZ3jgNb+QaTWVgQixHc+ajtM5Rqp/
	 +Xl1bly/TNSaM1x0prJt79+8bfC3fl4J8H8qiggHbjE8P+mo15dtE3Q8XVUmsnWC4yT2r
	 PgVeL9i2dPJtKo9wmzhr95N/Qu+5YxLgt2RnYeaeqbO0/ItU+4EdsDasfCex0NLfQtpT0
	 8VGAQLEa1NfjA36JCzh55fLqL5u6h0V5CCqOvpw3qXZozjfgNkLO9ErPgcm+cH9whYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209176;
	bh=XKchY8stKCGu1JjKG5H1y0GpsBAAJN7KOc8psJSKOck=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=j8Oc/ao+pwV5/v4LjGvYv7i5qpB6TyYbS/upzy9WNJLHTtTp2uhxsqCNnyrsGyRyR
	 vLldYGD+SJgLsvn09mvoJMi6tx41ict6o8dzHHwra4jircwMGB4TXDabpM/yD87w0y
	 BGEynzxfiEOEBodrmhWrEzXHwss/YgsKfpnUV4DMQdMnwmQ6PzxjdGrUmox2XmxMyb
	 9uEv4W5rJo0kCMz7hGxkMT0fdUWh4RLqabkkMYjXrG7R9h4fqGiqPRPHJEd92tvVB2
	 QfSpATpD4Egt4K4ds6ag7CKb+i0PhBAjv9PgYfwSRu4aBUTadeUbwnd2PNL5O5sFPh
	 KcFA22tX39hzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A7BE40624;
	Fri, 25 Dec 2026 14:32:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C4A442FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:32:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA97A6064A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id in1VqXbAVdIF for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:32:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B867C605CE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B867C605CE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:32:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ED8194E41AB8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:32:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C382B602EC;
 Fri, 25 Dec 2026 14:32:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7FD4311550070; Fri, 25 Dec 2026 15:32:50 +0100 (CET)
Date: Fri, 25 Dec 2026 15:32:45 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <ay5-X9CTXqlQ6kYZ@windsurf>
References: <1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH]
 toolchain/toolchain-external/toolchain-external-bootlin: remove gdb
 dependencies from staging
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

On Fri, Dec 25, 2026 at 03:20:09PM +0100, Giulio Benetti wrote:
> Since commit d98e15a3639d ("package/gdb: really fix build with GCC 15.x
> by using external readline"), gdb, also when only gdbserver is built,
> depends on readline, which depends on ncurses.

But is this normal?

> The proper fix is to not ship those files in the toolchains, but until
> new toolchains are released, remove them from staging after the
> toolchain sysroot has been copied there. The hook is added through
> support/scripts/gen-bootlin-toolchains, which generates
> toolchain-external-bootlin.mk. The files are not copied to target, as
> only the toolchain libraries are, so nothing changes there.

I would rather fix the root of the problem and rebuild the toolchains.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
