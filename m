Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8213E606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EGCRQ4Uu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CA5340AFA;
	Thu, 24 Dec 2026 13:51:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KenFK0yjtSVJ; Thu, 24 Dec 2026 13:51:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6EA2940AE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120280;
	b=SQdDGHqy1e0k51Sc72jF3pJELwp49rgabAr/5PBhDwjdcWmzRiSlLacGABadrxjbzIeL
	 /nYRtTN3Ja/93dfR+aj9bePyHb6SUA7y4nhkHgN/m6SKVmI/XvpMuZ3eWQ+jR9lWnhTVR
	 aSriM6LLJH+q4Qy8OkmchNSJNS+zUAmYTtbAk981QwNWSUV1BwPYLqis7WY5b1TcPwgJm
	 Z8IMoqgzK/zmbjbDK8kTFLZIu9PJRz4O4/9Kjy4oLURV4v2knqda9IGYeZRY2wUTrHYwO
	 bjo3dJC7VGAhbAkJhELrO6pJ7XRn96hzif+V4UZmv3nox6XJrr8WZSn4pdPERGro74g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120280;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rNYr5xwkyMJEKfKL7FwzEXbPEgLQsyvMak9vCScFQ2o=;
	b=JBckLqNwUKb7QXdLCuWUIQqp7qyDdIU/JP4ujb9IfDtFF5srNJpknjjfgmbEgT6yf9hp
	 PP3wF/AK8CMISBCA8BD9+QBxksRZgwD+ehPDNX4Sx1/gWTjYynF0Vm61rX7+o8WbdK2qk
	 1E5FmKg0YZZ5orLfDwHP2YWcp8XDADdK0EicOIWLYNvkOJpuGf+sE+SmGr3+3vwNKUCkN
	 nN18m1BV932G1FfhlLGWHrVI2+pq5M4eKOJU+XYnm86eRs6pUIUBqxOBxl7GTB17eFGkN
	 46cPMTOhztqB4zGJLxYyzFTwkbPuzFU/DAE3vpyKJJGqoCpa9phv9wA7vcuRR+yPhNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798120280;
	bh=rNYr5xwkyMJEKfKL7FwzEXbPEgLQsyvMak9vCScFQ2o=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EGCRQ4UuXOqUkN6qlq7cDD2CIFJgPKP8Rfgn674nHhNjV8zCYRiljUcKAEJvKJA1b
	 KRsT2uaU4XLGcjQEkkB4iWuWmY5lQq+ACF8Wug5IXoV4/Mb5WcgOZ5Z1beMVnuM+Wb
	 9Jvd2l/FL5bg+yY2US1z/IeLTNuYr6rkFn0thIGPSKMlH1RWerUmDTT6dD6pTpiv6p
	 CPqK/+2oB0wWBiwWC86xSns3RttiAQl4ayKIK5Eq4qUgubbtYVj6cRNYTcRR/g5GEe
	 TLM1ARW5V/L4p1eWuYj1v+3kh4YEJCm+l1LbeqM1M/NsVEgG54+ySi6noIQOt96VEB
	 mg93t3tCKJzJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EA2940AE1;
	Thu, 24 Dec 2026 13:51:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8ED9389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:51:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9F865606ED
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:51:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c7kwK9xkwg71 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:51:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AA01960689
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA01960689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:51:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3C708C0D61C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:51:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 14D3B604ED;
 Thu, 24 Dec 2026 13:51:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 088DF103C1941; Thu, 24 Dec 2026 14:51:08 +0100 (CET)
Date: Thu, 24 Dec 2026 14:50:57 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay0jPoF6X3-8d8E8@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <8c422067ed20147dd18b763d45a39a5599c03a7d.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8c422067ed20147dd18b763d45a39a5599c03a7d.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 07/10] package/libucontext: fix build for
 POWER10 and later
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

On Thu, Dec 24, 2026 at 09:54:51AM +0100, Giulio Benetti wrote:
> On POWER10 and POWER11 GCC generates PC-relative code by default. The
> branch from swapcontext.S to the C helper __retfromsyscall assumes the
> callee preserves the TOC pointer. The linker cannot insert a TOC restore
> after this tail call and reports that the call lacks a nop.
> 
> Use -mno-pcrel for libucontext as we already do for musl.
> 
> Fixes:
> https://autobuild.buildroot.org/results/d005ab87bf7db05ce073a4a7ec65287e26e22f69
> 
> Fixes: 3523e1ac79c1 ("arch/Config.in.powerpc: add Power10 CPU type")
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
