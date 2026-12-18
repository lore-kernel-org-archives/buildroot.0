Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA824606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 13:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qCNDq6CW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BEAFF40D93;
	Fri, 18 Dec 2026 13:22:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYxLftwQ-rnt; Fri, 18 Dec 2026 13:22:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E11CC40D61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600136;
	b=nu/Sp/4jXto8YlwWLGGBr2x4zgajlV8TNXEB0Dn6LO7rmlnO2eCrgkzCoH8yYr7+266P
	 RqdYC3ghK8I3XmTNJGjPSVk+W5H6XxsPc1KZ2Srwn8yTx0OzIk92tyYmx6sse+V7A+tiT
	 aIm+fJUo12R+4RBFG5c5+MNbzazGkUadsagyRLkh5/0vImje63dFdVRZdE9j79zmzUrOD
	 eLCmszo5gx6SLPbWvjaw/vpb9PYcywW9pfM02rC/8keKPsKoeK1CvFioUdTeIbK0qH3dy
	 rXYlcT7wak7Z0onhph/k3Fx8i8lwReiz08mbU6TWKS0PZoZ+RKtOwa4RtS69MQd717g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+CW0aFNxE2Nx0NmZk/6MyjXOaI/J+BV6/kQ6UlSKKGw=;
	b=srU0d3hVw6fEzHcDgZHPDDgdFuw1LCsGGRzwDxL6dsgA/mJG9XXzGULu4kt+frQUjzlH
	 xxU6JE1HkZ5J1KkcPWBwLzqsn47LF/cNL+Tc0R1nNL99OHcV12PEwEJjoHRujbskWl9cT
	 jFDW7YvjHjYQ8pQTVi4RCMhQg24/LInojWB2yoZ/e/x6VHZsu738D2oogTpO2997p2GmU
	 NvvQvrviz3OgzETK2bf5eZV6huTM8F8gH5uU9tVpzlZ2sTk2CGuV/2LWoEKUumjS0IYD2
	 NQmVSQz0sdglw/yw70Nhn2WOURi5tRbvlbJrGKClN8cBr1+a9JbtqZOPkTvrgVMqrJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797600136;
	bh=+CW0aFNxE2Nx0NmZk/6MyjXOaI/J+BV6/kQ6UlSKKGw=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qCNDq6CWHNkEdaNH7Ef592dVBsVO1IXdvioakcx1duVfT+yj/SsN4aJFNSNQ/Hq5+
	 k9L2UNcD2vD4dbjynPCnWym6Q1GkgqQrO7mcr+zz0+dGgUc/KLTw+4Gkxpw/InuAGv
	 b7gE/sz0ddCZ9zhRfMpzimlyPdTgGQ6QElMd5ax5vqbE092i9cmpwcqKAqiUU/YHJp
	 dbYDMTKdUirAgie1p7miFnRhDV5NMA8Q/kpIhH/gPM2aC4UDun/YUTGNQKr8RNeTMl
	 rnIJE0eAanlfb6hs0EVir7VfUZ7pvhUZDQ9Cw++ywk9Ns+CqRo7R83HNtng+G9RyHc
	 Bw3qGiiMbmBBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E11CC40D61;
	Fri, 18 Dec 2026 13:22:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49CAC475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 39B7940D61
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bqm7wlnggZ7f for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 13:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A9D3240C96
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A9D3240C96
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 13:22:09 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 6FFA82C85530;
 Fri, 18 Dec 2026 14:22:07 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 14:21:49 +0100
Message-ID: <20261218132152.1604598-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218072522.1829738-1-yegorslists@googlemail.com>
References: <20261218072522.1829738-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-httplib2: fix build without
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

On 12/18/26 08:25, Yegor Yefremov wrote:
> httplib2 lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch, submitted upstream, that drops wheel from these
> requirements, as setuptools >= 70.1 doesn't need it. This fixes both
> the target and the host variant, which are built with the host Python
> interpreter.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/4d461ca181f6b27af46d723f386682c037d1a1e0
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
