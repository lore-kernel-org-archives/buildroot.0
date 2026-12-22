Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F8E606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m6TflBUA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z9e7Nsr4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C98F160A9A;
	Tue, 22 Dec 2026 22:53:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JhpOVvlcJjtT; Tue, 22 Dec 2026 22:53:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDDB660A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980020;
	b=AfRaWXwelUDCxs08xeZH/H/jpEZ4rBNHtFgh9AULHLVo7V5EF2cgu+oq1waDugSUJw6u
	 UnvyigM/Od3tS/645ucknjvIdtFFFv+upYIWKIjc2QkJDA5+xCCjfh5gpdBmhWYH76Zs9
	 SsUGIkPkFWkIKAbnVq/MMIiLoLZ8IX2Vng6DxjtNGVL6dHqVmITD1xfYebOYffA4lBEtL
	 zGCLi3jJpVqOP07He+Z+6/uw8f8l32bxaFfBYZjcMYy1/mbAVEbBnYfVO8U7BeRAwE5Yw
	 sOHcQLlExwHFcub9asQYfKLkVETVFnqcczSp0DbMyQZAz5a1F5lTRS5hprbGTF8q/VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dyfTOzQVPJdsGhcJIA9ZSzLAAPRvYGHJVnipEJ1Qw3g=;
	b=N34y37M0SAkvBf50TFtmAeU4qlfLm5w9STWpyRwoDhXKlGabiCW9Ty/V3bxhZjRbnb04
	 TyFW0okhxQzwogwFQBtvxRqfN684Eh7ixfFbL+VZMbGoIjAV7DfpdfJ2shUL4xXPkYrD/
	 7qIm/nEw29qSOOwGpZ3v4aiLjevaL2QuW4GWjx/8o9EkXGWJcJqAHhZo1tYS9lTxh4qA6
	 cos5+POdx6zSpdwyCCsjej5rmHMOA7sq4VpoTKxrFWBSlBs8/n5SRW7OBZvgbXlaFgw0u
	 0VlkY3fjLltbUDA+PHXujs4MiGiKJZKC1j7Vy0FNqCX5gKf7Jt2WNAvgyyFeO3TzpRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980020;
	bh=dyfTOzQVPJdsGhcJIA9ZSzLAAPRvYGHJVnipEJ1Qw3g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m6TflBUAfSrQm2p8mq4eLTX7N2omqdZVxFzlJMQGsMwlqxc0omWThHCJbk2Fro045
	 3BFfdpqzWjisxZdc81F5k9SyERW87IUJecWWoRL598fr7iCE6w5EhFdLSgmtVayFdY
	 sgOtrYqXyan1SgLElFawuEIHDslOnzHAgEEQFkF3LxsTyNReQA48at6V+pT1xgAbde
	 /Mvd+YgM/6XBfKp1tWc946w2U8T3WXu/V7Hhp8ajx/1jqeMSWrVjF3ZjjW25uSgMdC
	 L9OPmVoA9bRaM2jpj1kpeZpNelQzB4WSLBrHX94nLV4KxdoxoznjYqUjgkbJAsip5r
	 /3tOl9IDp9R9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDDB660A9B;
	Tue, 22 Dec 2026 22:53:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE83430A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9FCD840201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VZiBA6K-BNbq for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AFBA44019A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Z9e7Nsr4
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFBA44019A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jdxSCrdW4Wdg8jdxf51Q; Tue, 22 Dec 2026 23:53:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980013; bh=Zj7Sg8dwa3x9yICtpmwiBMLrcq9aL89Ewby/xyJgz8k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Z9e7Nsr4obmALM4oGg5TX7M0m2tPQJyyTlVJcaGbMLxXcpexUMsyjeiLSJ3SbG4Gm
 uO8gNUV3CxrDVl37nFZRzN3oMc8llrqXFasF/Ty4XsyOutJYRpVCDTJ3qQ5fBo2wl6
 a0AO1thYJ+WV7nUPpZ/HUp3CLC8qDbkx1fC4vfQuic10iV1ewmtKzgCrqhYFF2JYQa
 ECJ67P3MUCj6D9v/ClSumPH4k3U5ADGJaFlsQpHjSMpeGm2w3qIWqV1zB+nMTR24bW
 MgFCfLDSfsgRxSpdA0Uf8/4lBpn2eVQ6b/u6gcJ8szYUtJ5wvc3X77Sd0uWZKfzZ1H
 zsa4h3/NanSAw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:53:32 +0100
Message-ID: <20261222225333.1490570-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260217215539.4116167-1-james.hilliard1@gmail.com>
References: <20260217215539.4116167-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK7EKAuL3hF4vU+uGM5AXCK8UgsLYVDBQUHOMNuZyaZ/nE6vuUI94vYUV2INLPk2xX/qhLYo28Xr2Xy0l/Qtkei/jA83cOvtTZ/jNISziIMFG05XDcXJ
 kZ+70R6mto2GdTu821DLRolAEI+iT4tVEdzkhYQm8rSIR2qVlCLypizkfnwPJg9mC9Xr/vQzXKN4J2doEu8eInjso5+fUzKVC1DZNN7JUHxaL38QRo+R8Ep2
 wRLezC7DvTJjhnpqFzrB9zso4F0hvY6oN+rBn+sKedtCoyJj6eTrqphPFzgnumM/958IQoV7YuVmdaONAGYNVUnVnl+4xbrgWVTCO007BVYJZMUHjU7/X9fy
 gna2j15K
Subject: Re: [Buildroot] [PATCH 1/1] package/python-nkeys: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 17/02/2026, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Build tested on top of current master (033496e3b6) with
bootlin-x86-64-glibc: it builds, the tarball hashes match, and nkeys
is installed in site-packages. setuptools is the right setup type
(pyproject.toml uses setuptools.build_meta), and PyPI lists pynacl as
its only dependency, which is selected. Only small things:

 - the commit log is empty: a line saying what nkeys is and who uses
   it (is there a user coming, e.g. nats-py?) would help
 - a DEVELOPERS entry would be nice

With those:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
