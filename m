Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CF6606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KXM1Up7V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3207E407B3;
	Fri,  1 Jan 2027 11:57:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sMlMMEKAz7Ll; Fri,  1 Jan 2027 11:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 480F4408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798804628;
	b=AK+SxU8BflGE6iUF8cdphhFn7IEkDVxeDOIwIDUszR4Gm/KKhfJu6igTB1YuvKwTLK/U
	 zVYjLaB1rMS3GS8myjgyd5saDoDDJ9yP2Ug2WDpaXUgTyCkmZ45yvDXw5PuQ2Yb0WWFVo
	 jt1dmpUb2XTcSogIPPmH8pJhGDt39vSUCPv6p7zvVY/AGAP83vzQ6bvn9M53DPNkpiL+W
	 7gG/bKwHHqdiMXkJkePams1tUU80SgkImpypoZt54SvZK2SGZFPoGnWldyJU2A3YIsmHd
	 UX21teIsIR0N25JT/hyScbBg90qY81xanDfwcMH9eKs689qwoDn2AVVUNfd7L2kfTIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798804628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=uX913GPVzzkAJR32f0/t+M70yWKu9g/kKCkOVwCzHNw=;
	b=tCsDYGx+wxE2Hnp598MF4ZyoeCi4ZQaIBAkZCg7kEmHpNiXE0JhqD7+TIQuOOOoMelqP
	 z9mPz+MVL4g0LkyFSp6wrHV49L8cnW3jX2sRzZu/BzJg5cTg8+ZmUU/u9lVBQKXI5Zrb0
	 jCWI1bdiLm4r7N4bHkoroLl5nb9QGxaob1NVGsM/oHytOFtegnRle/XPguhE1jzTvEH8X
	 qwB3jwDrjx/x7uhMhnrWVLPeL4QaZ0rQk+ip2NhY1o4xAlugNzr/AkrbrYpz/C9FssdIr
	 Xhp/xnGFl98j6v2grdLs3zHGKgXwa7sOzVy3CiEwo3oJGBs6INcz3JAn29zS/ASjhPw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798804628;
	bh=uX913GPVzzkAJR32f0/t+M70yWKu9g/kKCkOVwCzHNw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KXM1Up7Vrdw3EZf1oeAoyGJDXliG53AWzSqRaLOz4cxjh1Ery3OB5+qUNycrDY6Aa
	 +a+jp2fqd5k3K4KiHReGRb++4zcsGk3lbqKo9BvW5L1BcHHCTTZr8kbd+OpiQF65vz
	 iCgIDqaABwAhGZLEch/ezUSHpaspeBARoJ2xbpE6w4xXqEgFSGkwYHth8sbdXksCh9
	 M6Ap2DI/sN/SVy8dXXd5gSl1uBFtEDNQdHCacQE2WDarfbMo8206wPf9/anpRAcypC
	 wYsvGsHIWG7Ly28b69k/T8MUjhL6qju9ijWlVzL2p0SLBnKWxsqaF4WLU+YrW6pSeq
	 CU2JabraUqQGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 480F4408E3;
	Fri,  1 Jan 2027 11:57:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 419A012E6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:57:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3306A408E3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x8pGN1LWIWXg for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:57:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EED35407B3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EED35407B3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:57:04 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id DD13C2003C8;
 Fri,  1 Jan 2027 12:57:01 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 12:57:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:57:01 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231131018.53655-1-thomas.petazzoni@bootlin.com>
References: <20261231131018.53655-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <23d1b6aa13047aa4d763ec3fa7cd74fc@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/boost: properly propagate openmpi
 dependencies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 14:10, Thomas Petazzoni via buildroot wrote:
> In commit dd93329d1d9b906185f1e00c15e22c18cda66e6e ("package/openmpi:
> only enable on 64-bit architectures"), the openmpi dependencies were
> changed, propagated to BR2_PACKAGE_BOOST_MPI, but those were in turn
> not propagated to BR2_PACKAGE_BOOST_GRAPH_PARALLEL, which selects
> BR2_PACKAGE_BOOST_MPI. This causes this kind of build failure:
> 
> Makefile:588: *** openmpi is in the dependency chain of boost that has 
> added it to its _DEPENDENCIES variable without selecting it or 
> depending on it from Config.in.  Stop.
> 
> Fixes: dd93329d1d9b906185f1e00c15e22c18cda66e6e ("package/openmpi: only 
> enable on 64-bit architectures")
> Fixes: 
> https://autobuild.buildroot.org/results/bdd27c7b40e92f7875ed579286d3e305c8323f20/
> Cc: Yegor Yefremov <yegorslists@googlemail.com>
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
