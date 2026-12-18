Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF8A606A32F
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 13:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dslOiG+f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6601481116;
	Fri, 18 Dec 2026 13:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6xm8yhOnZFVe; Fri, 18 Dec 2026 13:22:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 853E481E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600132;
	b=UwpurJwXat6w4SSUyrCPPKl9oTRmHgLecmQKxjTwn2ypG9+/FBmMi02RHtsX4jhqKkSw
	 ptvLzqO+bZejkD5GHGBuIJX2mFtdK1r/z8pAhU81faV0LL+ffgLA1loKfjJioaVWco0G+
	 e6hQdGO+2kSG8LO7XFP9O6X4kPG/9S7W8x0i/qdEbyTXLfR2Kt9289r35rPmboR4Wzgcy
	 JoK38yVZaUOfVasMBIJW0+juWAIs5G55pwa4ZqoPsQDgv6Z+OZbHkL5pvCZRKQGD9SaIU
	 VCxFRxHI6aoWVze8/yxP4sWSh5X75X9/ven9WFGCF1uLkbLkjPZTeZ86UxKjl4fl08A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600132;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=i2Hd4KrgAAq8nNmSqs4GA53IuOnPQY5J2PEdF48Oq50=;
	b=GbASjtrx7FXyEqRPYw+cLhIT6WDlbfo57SVzS6G/cz22O1Qw6NSL6SXqEmRpIsvnGVKi
	 OiP94Imm+JPLAOWEEUcq7WIOURsy9LJ6hv+RyUin2brZ+iMSnDRz6wQ0Y6lGT4IOpguVL
	 QGA8YgM/j55DG2nq9cPmuxeoVuyK1FCwj0/hT0GZdcjRWzLEi4TYnjJVgDChTJbne3w0p
	 ZuvZCmJsAOG/GF/TgfI66becRXWBUH0/GIxF5Z/wTfREYcFozVE1bIymM/8ArKGSuKgPJ
	 Xj3vuLQ+SEndZG7s4bNKFXSPmGcpJRaoHs7zRHGupqXt8/eSV3PIbzlZhp2/enxqySA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797600132;
	bh=i2Hd4KrgAAq8nNmSqs4GA53IuOnPQY5J2PEdF48Oq50=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dslOiG+fCvSnoNYTMM7dHm6AMvVVmZZ/9ewe9vYzwub/IzbNHcGtgBjmWqXNJR9Dp
	 7WmsoFHZ9PQxcg6moePKv5j5E4IxHCLLAc02gwBSgkeJvELhbOgbGW5UQ2HkC6skPH
	 UZVCPvzv9IFv3Bh2zMegTFSIP9oNVBAc68JR/7JhNXS+5T2uoAFisO+z8qe33XfG7d
	 WfjQ4kgQQBDzlC53Ls7II8Wl8jbclaQo7pwTFcsYOlicPvbUWWEQR6VI2f8TU4J9UY
	 ptsS0qftE9r5Jy6mn9w0gzgKV9kT5RZzgFYEJrOrM0uyJNIcHlUDndJsAxalC66sXF
	 IZMx+PdKb4VhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 853E481E9C;
	Fri, 18 Dec 2026 13:22:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC81D475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CE514402F5
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z6O2nPNm9OZO for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 13:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A956940128
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A956940128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:10 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A44512C85531;
 Fri, 18 Dec 2026 14:22:08 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 14:21:50 +0100
Message-ID: <20261218132152.1604598-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218082504.1908756-1-yegorslists@googlemail.com>
References: <20261218082504.1908756-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-uswid: fix build without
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

On 12/18/26 09:25, Yegor Yefremov wrote:
> uswid lists wheel in setup_requires in its setup.py, which setuptools
> reports as a build requirement, so the build fails when nothing else
> has installed host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch, submitted upstream, that drops it, as setuptools >= 70.1
> doesn't need wheel.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/d30155c91b8e45718212261f5cbf09c85fa9a951
>
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
