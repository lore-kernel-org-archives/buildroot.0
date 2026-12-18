Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D87606A33A
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j/WfdDyk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EBA9606F3;
	Fri, 18 Dec 2026 17:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZtwkGa1DioEA; Fri, 18 Dec 2026 17:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 80B14606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797614240;
	b=Ewo8sBmZGCqJpz6VQ9KlW8IgRj/WzbYvukKpj2NZVI+VTAIOv7mpMfrszvBaJKCq0EuQ
	 zN+lvqmJGj0qQxkY1Gba3roJIADzq5F55p8o6MUD4CUiwE4d+foqCTTKgarYdstFNrDZd
	 lxPig/k+SSAEIxkM5KldlUbfCS/r+ctpdK6Fwz7F9XM5dIBMszFKxtlKXKRmMeSkJz5T6
	 /TOh2ocY+2eunXiycgmX4RTeGAN0sOExvYqJxGYjHNxSnYRx9yR3CdkzoT6gZc4JIUzAa
	 tjFDZTXXDW4n+WJUanGGM8LRYVApMsMQK0itnHwpItsNjqc9OkeZg6NsudMmy+IqHEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797614240;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mJTgIDSxS92kg8IZj9CGBZhbubMYCsXvzygcmVNvmHg=;
	b=jRyrCOSW7KaINKtGbUK8McyzbHnoT4hzFX/09+JxXkEw1FWmTxaBUVOAf1GNpQ6v31xA
	 nlJqKuo4zvruSgstteh8qsF8vgT5FzPHikJ+t6pDkGz+73gZP9YLU0uo++MFgMOc0bZfs
	 T1DAm9SpElOEFMIYMrKDxnrF2wUHKZO9aJaI9uVDdEKNz7K2431Tf7QQssqFCOYyg0U1Z
	 YVJeISYksOS5Z41jUToVi2mMFWe5Ox6Mm9MolHkm/pbJXBPRJgTLLWQ7ZrIrrO/jfwfSy
	 D6wyM4vMjCoTJaLB1I4uncvSldWhKq5WKT/VbJIf3YX9km5yABD7R38hswuDxgtldOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797614240;
	bh=mJTgIDSxS92kg8IZj9CGBZhbubMYCsXvzygcmVNvmHg=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=j/WfdDykpCRLrAOmU1GprK+K+71sXRfTcDAxTyPG+5y0v3P8FFGdh81pae5bNo9N+
	 jJHjYBLtulbR0MlKPaRGJYTJZV503YTXz0jhPn3HQKQ2hNL0p/qXsdP5GVGmlC1CPm
	 YEsYs4vFvPFbsBKbfDePbWrLW8kqMpZE8oCRdKdnxrLOt7KxvdBkon/u/Nc6WtRh5Y
	 G4Ney6XsFSna9obaNeTCqzGAdCnUdi5i9iF8SUrf9YklnAHa2jUu03CgSmok3kFLeG
	 AFO8CKry/wpS2qLADe9eRVWbDu7iTDgj8hoSd0XeKXtNmLdRo03Oke6CzR97J2PLWS
	 j67Kbggwhv86w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80B14606E9;
	Fri, 18 Dec 2026 17:17:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE1D0169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9FB7C41051
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4biGqTCFWr6i for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB79F4104C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB79F4104C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:18 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 70E6A2C84FA2;
 Fri, 18 Dec 2026 18:17:16 +0100 (CET)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Date: Fri, 18 Dec 2026 18:17:11 +0100
Message-ID: <20261218171714.111477-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215155757.737658-1-buildroot@heine.tech>
References: <20261215155757.737658-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/6] package/boost: drop Timer dependency on
 Chrono
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 16:57, Michael Nosthoff wrote:
> Since Boost 1.83.0 Timer dropped its dependency on Chrono.
> See:
> https://www.boost.org/releases/1.83.0/
>
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
