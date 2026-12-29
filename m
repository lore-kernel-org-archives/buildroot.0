Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B192606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 15:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lyd/izft
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F418D607F2;
	Tue, 29 Dec 2026 15:35:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qu5GDhjsQVY5; Tue, 29 Dec 2026 15:35:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2F318606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558509;
	b=MA8rb2KRKplOc5DhMtM3SyVOvQ3Mcv7J8zcPNqu8KOrpAgnQZE5QoRhRpmeg9Lh8rtRY
	 GPelQynz/CicQLPdwkvWo5SuB2u1/Rg4lX15iTGdbA0khNj5W04I46Xnh3hw6AGyaO0Vy
	 IXbziSUrTH0SFdDzeu2ZCoDJ08FTQt/j1ZOTMf4XCdNhAv4fjI58VxqNYgNH/Dm8/Q1wO
	 w9yDOZTp0OTykX8Ien9SSWDqnkzfEaJbLAkcQobNN5H7LZUVzdFwevSfzR9FudklCDFl3
	 hkty9/nI620HuSgchHAUyv2xW1SasvhLAPPgHpG6LP39uGAFcQjT1BEUdyiLD5n3pwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558509;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sv48MtCkLkK74WVa1CaPZ1q8LheW8G4gro6RvsfC+iU=;
	b=M8HwE3DSHHR6dAue4lQVTVL5gr8JZzwrKVw/lr36Uy1KoClVxdAPQi93sU6Pf0I0b9xr
	 Lvz/YpENij1JFbHKSmIos7QVW58kvpQCV3k3QDrgacxq0HBcL3QGPW1zWSKMbQM4hgnzj
	 pHd5pDUUjhi+c0sRLGr/kvuYtyaOWYpocqyLYcxPy9tkTGpBMJyFinpxnnT+g1bg1FiVq
	 Prpfq+tN5hNepYG6OYBc9GILCq8AGvSSLGRy4ccQ2LYu0FSwJcnrM5+v0ngutzT+JQWbU
	 kdGPk4/3p9dImLQFh/8eXe4JMou8irslakJuPMve0zJN4Cldvx7X+JiK8pXine07Agw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798558509;
	bh=Sv48MtCkLkK74WVa1CaPZ1q8LheW8G4gro6RvsfC+iU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Lyd/izftX/enbZxGaKBTOcz7Ir6ksQGq7ihhvW9brzFsMUKl40lw7LDnWRD6sqFpG
	 g+AxfYH9TSWApZB4q2rlXOcgFuGpf8lEfp4Vpjb2xNjwlz3pnbsRKs6VsTh/l2jzy/
	 RRbxaf4+L9pz8PeOwGNSDo/bRGT8c/6unkZBbOy9G49Sb6kIc4Bqvmh0miARLHzW8I
	 vNdFQe6RXoOv8oveJB9uu1rd2AXSBuGU88ozyIwviXZEfXgkCmzRdDNgKWV/6oJ3Ye
	 ITZSJd5wHlUwVxilPqzM/r5Byn5vzq4aWS8URRPjPAf2B2uJeX70rhLR0b5iVfxV3f
	 r9Ib/91cfA+NQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F318606F1;
	Tue, 29 Dec 2026 15:35:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8ADF349E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:35:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7C5B240198
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I3hAya0VQAFC for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 15:35:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org ECD1E4015C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ECD1E4015C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:35:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D60C3C17B6A;
 Tue, 29 Dec 2026 15:35:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8379E60772;
 Tue, 29 Dec 2026 15:35:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A262B1155006C; Tue, 29 Dec 2026 16:34:56 +0100 (CET)
Date: Tue, 29 Dec 2026 16:34:55 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azPSxXVT35J6xQ9u@windsurf>
References: <ay6Wr3_TeHKSzKU3@windsurf>
 <ay8k9Zryt_JQn24O@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay8k9Zryt_JQn24O@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: strip host build
 paths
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

On Sat, Dec 26, 2026 at 10:22:45AM +0800, Jeffy Chen wrote:

> Yes, Linux 7.4+ already fixed tests/Build upstream. The DOCDIR path in
> tools/perf/Build is still in master, you can check with:
>   strings output/target/usr/bin/perf | grep -E '/build/|Documentation'
> 
> I've sent a fix upstream for that.

Thanks! Then I think it's not worth having this complicated logic in
Buildroot. People who really care about not having host paths in their
target can always backport your fix from the upstream kernel.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
