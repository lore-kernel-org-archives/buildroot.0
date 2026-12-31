Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA205606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=om8RnCGQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D3F560663;
	Thu, 31 Dec 2026 11:58:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jIx1B8pGM9bz; Thu, 31 Dec 2026 11:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 76A2060668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798718330;
	b=G+Qb+p3xp7Ky+eQNWNEhvi3BYYma5mus6xOuWX3434bmyDs6wl7XPIDm7WEsOAl+IuDC
	 qHm9dx4SQDAN73slv6vEABx7JCsu2lLpq8v7TfsD0sYE25JlR971AvXa2GTtbhXITq9Kg
	 0JXNTmdZo9T9dvF4OB5SJWpGuFcfo9RY0AGKnQGqXYz0FI8wy36+tAmyFjnIhhIWGq+Je
	 nPQYsaZMrra3qLDYFxfDJorJ7rk9CxHRku04RxJgI8E3tK8yaDfeqYOQNH8X1VmjckTje
	 ga6FA8xBIBZI9VAXOXT8nii++q0xivWe5s5Oo49/MiqI5e+ihkDo3V4era8lhYluFfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798718330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=R/qsEfty99NuDYuTSJtXlzElxy4/74VCLMgvr2oveOk=;
	b=rEj8Tsq3fSwqEIdDAuo7X+iQxAgdP7cr7smVXBpVCXkz04UqyZnDV3M8ewK5WTjp5knY
	 j0a9p07upHK2oQS2YQKnynuEIXnHKEPEjSn6PlxEKt6DAogImjBpwccbok4hafQD+KWIZ
	 f0YBhhPUCjm1dylpLIM0NGZXG3tNgVkg2sBy/fHknH9x+S8hbtd5tTZ5jIE9PsGY+9QxP
	 KoEpEUz1pQBW8SYm9L+fYhETfwEZgsigwasUDNGom1/S1AEp9dn7gpHmjWRh+0GUtuVrn
	 Y3pLgOE6F6EVMbDEcoZHhpVudSZ+l0llQf0yj/unWgMbalBE80gE+OGULB0Jxm9W5ZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798718330;
	bh=R/qsEfty99NuDYuTSJtXlzElxy4/74VCLMgvr2oveOk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=om8RnCGQcJh8fAG0lifosvgZqgQZUSg8EaIbXZZXQ/yfDFEXTLN8bIEdMl4gU4EDY
	 9qTQBF/fFxtK+GE7fPwJ8mJw/wSY/s5J/9wQqSkN/bJIzK1qXWo1DNOescr1//INmZ
	 THKPa9cs+wUcRhrKmoFP0xOi8MKBHI7kFk6SNg/dO7htcclsEUsUDbzYq0TUfIgd72
	 cScFUy5LlHDlefasPwaNpMjgkIowZu8LO7zwED5ADJwSd+pgRQTdQbzSdWSfrLKRCM
	 FteQ7AQ/3VliGZEirIgra1CqdmUaolDXF1dgpVbrCZsjSYoUBJwdeFjSSIkmR5An6O
	 wrcVh7kBLA5rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76A2060668;
	Thu, 31 Dec 2026 11:58:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DDE8E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:58:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5F43640149
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2szZ6Ijs63b for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4A36E40074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A36E40074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:58:47 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 2C86760136;
 Thu, 31 Dec 2026 12:58:43 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 12:58:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:58:43 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
In-Reply-To: <20261231072212.2690742-1-yegorslists@googlemail.com>
References: <20261231072212.2690742-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <3edec3a6203a9042027063f96149f7a0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-executing: fix build without
 host-python-wheel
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

On 31/12/2026 08:22, Yegor Yefremov wrote:
> Backport an upstream submitted patch that removes the wheel dependency
> from executing's build dependencies, as this is not needed on modern
> setuptools.
> 
> Fixes:
> https://autobuild.buildroot.org/results/d7252df3250e28b38f973ee8e31aeee006a7a6ca
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 
> ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
