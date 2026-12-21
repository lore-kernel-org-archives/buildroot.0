Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA45B606A336
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 18:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YuxQ9bQn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C500B40583;
	Mon, 21 Dec 2026 18:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UL7xWNMalVB4; Mon, 21 Dec 2026 18:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C99E640553
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797879434;
	b=iGvpg8615dUcmow8jx3z6Fb81WLyzOX74cM7K1glGcHz6tk4A42u/lenP9D46PuYLUxP
	 RnEvs7eNPomUi0wT6Q9RGQXajtDX6Zxo57vhRJBLd3x4qzQ3JpyVOv/DGtzw4upSCRbRh
	 WgUf716K9DQrOX/yUKPFXoq1wfJ7dnlCk8HE2EHAXRsqZxqGTIAOhhoMoDOnsdOui0sBj
	 TEmvomV9HjQ2+uacbm8jiR9X1PccU9dipTDMbgZl1vVqHVlyzObea7avZz19dxaWb/Y8T
	 zL64PNQiPHpwCcZIS7Q4uKO/hIk4qRJuC69uPDLC22zaNG3tNqb8tOqzvyaizIsRSIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NKC4+7NoI7XBVwGLig5SQ/+sXzxldgM1tvVuFgigb4c=;
	b=PVnH3kYI4YpuGXPXxF6Fjc6hydXHac547QQGC0Ojc1XYxZ3QUPTrup0sr+MF4WJU9Z7E
	 dhC54VNiVXRv57Rn9Y2qwE/WAJK7/jI3NMMXhtq/kaR3pnWUgiBqNPRcQIZsyL6mF5zzm
	 TV08wXxrbO0AYTtQYDb9K9pJGlCfnK7ZnRX0o4uN0PRjfb5gmRxzt8kZKWrf0mDulbqhX
	 eSv5skrn/69OyrTQZRJd1eJoQ4D+ol3Z8SOBsIvZNOARii5vzJiCRRgevX8zC7W90wQSU
	 XHz4YoH3I9XvpHZrwtFRC3ZS4Np9+0XFhXHKaQVvLWrN5nYRD1DumPx9XsQ6qAeE1Hw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797879434;
	bh=NKC4+7NoI7XBVwGLig5SQ/+sXzxldgM1tvVuFgigb4c=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YuxQ9bQnB43QxVvrjwJyOVZir9ncQqcLnrlQT9vl7J1zFtFlE8uABA6q24AHInijm
	 nVp2a7H7FFXphs/LI/I7w96T8p5KhI0ncD3fOSN6IzolDX5hz/zn3/PyeDC1zp3blo
	 aKyo/zFnRHWSwyazc0GR4CTCgGO32F8lxEbLnH6ZBkmHMsVB+2Se1V3GIijwcfPy3V
	 O+191q243Lm8fAgEBL9s7Osxs/Yo5XpGnyBGo7qrtW1qZw+8VRWbQOesSL1STc2etB
	 1A82w6ljhYrD0j1lkf+3aXJKyRGp1SXozVRRwP2SUcp2o5jSZ21wdZZU4d6MS/TymJ
	 boDqpBstkMSkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C99E640553;
	Mon, 21 Dec 2026 18:57:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83A73F3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 18:57:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 80A2080AE7
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 18:57:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Xho8Gzy6T-l for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 18:57:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FD5180AD3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5FD5180AD3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 18:57:10 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 3C1A12C8565D;
 Mon, 21 Dec 2026 19:57:08 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: Attila Wagner <attila.wagner@onyxinsight.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 21 Dec 2026 19:56:45 +0100
Message-ID: <20261221185647.351321-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221113511.3247843-1-yegorslists@googlemail.com>
References: <20261221113511.3247843-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-canopen: fix build without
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

On 12/21/26 12:35, Yegor Yefremov wrote:
> Backport an upstream submitted patch that removes wheel from canopen's
> build dependencies, as it is not needed with modern setuptools.
>
> Fixes:
> https://autobuild.buildroot.org/results/1db7c85242db43042243c3556f2e32a1451ba919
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
