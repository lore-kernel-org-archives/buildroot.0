Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8EA606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 14:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iYWBkucb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BADD04104C;
	Fri, 18 Dec 2026 14:05:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XMlO6T0gnJhO; Fri, 18 Dec 2026 14:05:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D56B141048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602721;
	b=qpGBag4Se8MPL0k+qNW79H1t68u+MlaK/IuiSziVEEyP2iUS/rqFjtS2uaNkOOPdeGz5
	 QxQj/HS3ohF+/JHNGZnlnTaElXEwjl5e80cM9WY2DwqnoHf4m+xoQpjph1PFx6+e0b0CT
	 4GqLwpZakZ7s5iGzFIrneDdVomJWLftZYCUhy1H6K6qXuVYqBmxuTVCsZMDu+iGD/aViZ
	 1iZlIWVcnLZDKi8tH56hZwvkJsy52bOFTxYzURCHdWGqwug7W2C6fNFfFEVNczKjuXinY
	 0ZlvDbc61gyxGEa2oNDJvHMw4pDUKzkNvcht0CpT5LLYngi50CqIB6E3+a5ikxlBd8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Zc7tU/O45jzsAQDNC1j1byzCuywi8KwqiIOWiREAlXs=;
	b=N4cygv2BsQxa8p+FGwux+GmNXpbUFMFeN+uiNNGvCUrUusDQIczmLCMxC4XQNpkU2pG7
	 WmuiekZPWm3RufH/x7QJERtjh0KcVyWSd6ccovvoRlPjBND/4hLWLI62jA10ZR9bpRklD
	 kfE4GHtFN5dKSjyuZvg4gIMhn7HYViUqsD8sueHjO73nO2EIW4ggTb2gct11T1Fdsg+Xs
	 V8rTFxn8sOjElo8554meq9CJNV7QVkwRbf8db8ZMznnn+XslQoIPfTN4PTTye63OXQ3uk
	 QAVWaP7gAmgwKKwE7wBx2xLqY/dNXd3uXnAdeYtRPC3mF5QgxcmkOkCWVYwYfhtfhQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797602720;
	bh=Zc7tU/O45jzsAQDNC1j1byzCuywi8KwqiIOWiREAlXs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iYWBkucbFsdxW2xFRoZ6bLroTBQbzth1e579h1l11PwLg8hm3zthbJ8dEeOQ6FvxJ
	 z5A/iV+LrPOZF5Fm2e7hya4n+gmwPSG5aRNI5OnB95ZxM5Ly0kZSE3j1p44Krp0otF
	 0xc5I3WnF9m8AIcpoFm/VwIneVp9a8xm/QwZu65dVj6nFWXAWQA362iRKWLvkzePcF
	 SyjAr5HwGKiLyynBeX7mu/4+PkXacbz2gPibJsnWms5dnM2SzG6+dphyZK35SzCUbk
	 NhC3RYxSuJujpneWWrsTTcqMBYsCfrnrvpE2q10rZw4QYRhvcVcF0zMVF2v0Yd5hkW
	 1Rlk2MOREUIpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D56B141048;
	Fri, 18 Dec 2026 14:05:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE318364
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 14:05:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CFEB7822CB
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 14:05:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YB96yeGjWIBA for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 14:05:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 174CD8224C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 174CD8224C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 14:05:17 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 40A9C2C84F68;
 Fri, 18 Dec 2026 15:05:15 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: Peter Seiderer <ps.report@gmx.net>, Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 18 Dec 2026 15:05:05 +0100
Message-ID: <20261218140506.1610569-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205515.3025811-1-yegorslists@googlemail.com>
References: <20261209205515.3025811-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libffi: fix linking with glibc <
 2.34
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/09/26 21:55, Yegor Yefremov wrote:
> Since libffi 3.8.3, closures.c calls pthread_atfork(). Before glibc
> 2.34, this function is only provided by libpthread_nonshared.a, which
> is pulled in by -lpthread. libffi isn't linked with it, so libffi.so
> ends up with an undefined reference, and every program linking
> against it fails, e.g. libglib2:
>
>   [...]/sysroot/usr/lib64/libffi.so.8: undefined reference to `pthread_atfork'
>   collect2: error: ld returned 1 exit status
>
> Add a patch, submitted upstream, that searches for pthread_atfork()
> in configure and adds -lpthread when libc doesn't provide it.
> LIBFFI_AUTORECONF is already set.
>
> This issue has been present since commit 07c0bc3755d7 ("package/libffi:
> security bump version to 3.8.3"), which brought in the upstream
> pthread_atfork() change. It only affects master, but should be
> backported along with that commit.
>
> Fixes: 07c0bc3755d7468380262401c2602ab65579355b ("package/libffi: security bump version to 3.8.3")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

I rewrote the commit message to focus on the buildroot impact this has
and the problem this fixes. The libffi internals weren't really helping
here for reviewing this, at least not after this was merged upstream.

Also replaced the upstream tag with the merged commit reference.

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
