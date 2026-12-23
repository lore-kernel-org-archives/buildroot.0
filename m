Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA96606A33E
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P+eycb2j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gfXNtP/Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17C7E80FFA;
	Wed, 23 Dec 2026 14:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3BHFXvBFJEG9; Wed, 23 Dec 2026 14:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44CA780FDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035077;
	b=dff5W0P1rOnSQ3HzZOc/fGzPSpvMXzGew5kCfuKqpUAcvZDCdQahhxsoU/rnZO/a+bP8
	 86RMDKvo4gSkntz6l22ypyFrIjGCnZXRi+AwOtDTFV9ufu0Q7S+CzzHY3qtlNjLiYlAey
	 drXonl0F6XANWQe+UgkJ/3rQKHMvOnVtMe+YsZfcTPNXrAefQfyp7TnC+i9kW4P1UyAIj
	 hQEQfMCehk1JGH+UlfJaY2FF6LY8RO4ISOEkrRNimpwJ0H0zjmMY/jZfpxSB/iUjlKbFV
	 4n5WnyFoCk/OXC7/6fc83Maxkf34ErSsHT7mijxnH2KMkuknJ2y7Iq14HTqhKe+s09A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pqSBujrW3I/DQ9mAoWopwlDiZWAifoEgLjtieBlXbPA=;
	b=WY+aLhrWmJhxiszWT8wnFk6mDGZ7iST+ZCYjisYc6zqYONnTmnRzm//5JF1jjVAFwvxN
	 19Aew7ga+HlB5F0+9Vq0x7QH2yD20HkeOS/h+RhH1PWJcqzm74c8/xjh3TFlcm9WhmjZR
	 Y6yCb21OraiNdrm0YoNs2IBP86bL0S+ThapZjvhg+2XMX62J5G9i0yZR80oImJLF1YQJf
	 7k1HybMk5sq1n1ff180x52Z0uBLXN9cR9uWX538o8hTndNkXMmWkt1K5APuDQPmx2VEsg
	 ZmuEWAHx0b/XWCT/I7AgRsrZFjaZY2ZsxYyoN6W0PsPndNQH8cRiXGK8SEY7c3uSw1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035077;
	bh=pqSBujrW3I/DQ9mAoWopwlDiZWAifoEgLjtieBlXbPA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P+eycb2jQecexzqXVxyGIT7uKUc8QLiRFEc37u1Ie5b3FOpdgcPMBZ71gfj1qxCMG
	 UL2Qa/vomE7XnzDeeFjTebe6XlNjgdSJzVNzaob9SoFCIpVFILuLjb70GpNyvu9Jo0
	 wW8hyvy8Fr/WfcSTz3Bqh588ZVYK0+860i9vEsNATdKQKOj6dEn9p2GTnS4XTQWFEu
	 BBIXE7qDjYJkKKS9MfyToKB6Euyo1P3gwJaT5j9qGlzMETRAfh2FUDFA8yc/jZV/R+
	 sOBKF/3haQyI7zE0xHpseBeTAmmyR4VrFUnv9S/1AeRX9lhx9sNNHgX5n44/JLoVjk
	 CJmsx+BYm+VwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44CA780FDD;
	Wed, 23 Dec 2026 14:11:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CDE1FD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFC2160B29
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HOO1b_mazQ-O for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBF0060B25
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gfXNtP/Q
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBF0060B25
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:11 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3fxWkuwV5J9gN3fxGkta; Wed, 23 Dec 2026 15:11:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035071; bh=WHvtSTOsBJpoSeaI+IonwurvuxCDx7gLPWbYTWF/JBc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gfXNtP/Q1dsRJ/R/KpKc2zGrYOsu96+SLbqBfCaAs6aTnyn75jJROaXEVX1FVQPwz
 6pu9FFaf+6hT4h+iDR/akt7HnwfzF53XSIc/Fz8KxmbpGKQNy9Xp0ctR6bWpwj+sg+
 yO4BwHYEIvEJhGTyOwYFnxAmrxt2H3lFKhkHOxpA1nYvnAfNaw47cJJqtjuUzBYXHI
 bqWFSoabqiiLVxn7k6TH6IL1iQhK4ToyPtLb6YS+fc9fB3LysCTCq3wJ6May0obLge
 ODpr6PP3kbu3XkhNEiVOiowiMV5P1aSz5Lmj8BvhBOoHW13z8OlquM7tqM2WKFXT++
 e2V8p6B4hGXMQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Mahammed Sadik Shaik <s-sadik@ti.com>
Cc: buildroot@buildroot.org, Bryan Brattlof <bb@ti.com>,
 thomas.petazzoni@bootlin.com, Bajjuri Praneeth <praneeth@ti.com>
Date: Wed, 23 Dec 2026 15:11:11 +0100
Message-ID: <20261223141111.3536891-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922084708.391207-1-s-sadik@ti.com>
References: <20260922084708.391207-1-s-sadik@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLaonNkMdVi4f8boSOLE2U/4NOrGU4cZoDTSK6bbTKs7Fwex7N4Iz3Bm6W2L980VTZnd0vpV0w5gkA1i40i9DVWnzNc7Y1DenOqkZZBT1FoAK3vAgGz9
 2crcZR3jpIY06Za6iWVA8DEC0Z0tLST83IdPCJJGumDwp/kv8JcP347ukp27ljDOpVrMSdw9VUSqLIlrzu3JA8PUHDWN8MrF8t7Hr1bTde2POHVTgBeEU0Ei
 HACgH/vj7kavTEOAqEEfpsvPRaX5So8D0PJrLaC9Moj5pP9DdABogRQd/4APky9DgsjBXoIMzZJXwJBS4NSQLN02VZmxpvSBQ+7oSKGGZ/w=
Subject: Re: [Buildroot] [PATCH] boot/ti-k3-r5-loader: install all tiboot3
 variants to BINARIES_DIR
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mahammed,

> +	for f in $(@D)/tiboot3-*.bin; do \
> +		[ -e "$$f" ] && cp "$$f" $(BINARIES_DIR)/; \
> +	done

I tried the loop with no matching variants. The glob stays literal, the
test returns 1 and the loop also returns 1. That fails the install step
on a board producing only tiboot3.bin.

Please use [ -e "$$f" ] || continue before the copy. Please also
propagate a failed cp immediately so a later successful copy cannot hide
it.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
