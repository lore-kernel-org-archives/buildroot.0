Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D1F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BNJbmPPV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8831980DE9;
	Tue, 22 Dec 2026 23:55:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9GzfwLIZxnBo; Tue, 22 Dec 2026 23:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E232580BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797983755;
	b=KFoX+KtcVLTZu5fPdgvyAphFFNrla9ato6HLELvwp2wsvj/H8Jib89Szk6aoiVKqsEhI
	 7IQ+1QrT2P0LhPbdaSh/Tm82mTrRmk4IyHGt2gppQGTRAZjCEVt37q09cij3rOQOM/wa/
	 DfBdvwscZ/KLqRM9kafE8p+zLM8+ahOqaBxKYF/Ob7ISKjzmLYtrK+K79fa7HSfE6Mxkj
	 Dp6qM+Up+5n9tBo23AArsvJyVNEC8nQPklxAp6zRfDIAbd0RO1gxFbZn6qTTs1e3lLnrT
	 MI6PGNtr0pkvwKZ9x5b4+Y5T4Knj3m+EKgPkod04Mi7qCGZYJIPT89QioN7AiY1NlMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CP/DXNtc9cPpn+o3vC2nTkgjBW0s8sRMBVa0Lwy5d6E=;
	b=h5ZXuCjt390+Ku9alssDnhmvxWW3Yf/Zmvve6HMB0Q9MzlB2Pq2yOUNvP0RoEjA3QTN+
	 SR1PgxpryUdCtTmT1am6hTQ9PsEDQdOJbgnwN2aTC6+89pwOyisHOA0QMIBjf3xQNH/dG
	 IPhrYnQf+ByxT7HA0Kp3/aXh7s8N4F5/NJunFNudTbPaHETg9IoPAOucLvruKLyRTVI6o
	 SIl6gvfjzZnRFAzKxNpjSil7D1rSyobnf4pmKn8WPxWOWBE0vmx8Wiu+6j++8YWXKFjvG
	 TO0jIOywVaopHzM5hpR7fr6761gl07rF9YQWzSaPIEYHti6Uc1pmWNYiR6XMIjfG/Xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797983755;
	bh=CP/DXNtc9cPpn+o3vC2nTkgjBW0s8sRMBVa0Lwy5d6E=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BNJbmPPVXyOyBqEtAo57GfdgfzNutIFwTkE7g90sEayN1AbdSzgqGcxLSlMwP9efc
	 kun5gvHYkqroERA324C5Rgt7x5YxXeOghd5gSf7ZVBd/3P/EOR/No0rn444+eG65/p
	 c7IgSNvj8ETGhCuraqnMmtscqZg0QFLXJBOspVblhlB+gAh/JMnDLe1Q2ihtjrUeoC
	 g1i0zfa5VWRESPiaBldIGgcdva5aGDTTJyI2CEcUKnDlJVVJmXP0k3+CHzoRRnpz0K
	 lEniYZHRRYuZUrwShCQvDKQqBWbhh7kkQSJvD+NG3Drut5aaAOjLxx0y51INp/szIb
	 pLD7BFrcjuy4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E232580BE5;
	Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 65918352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4AB2560A8E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FiA0i3mAqZav for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:55:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A9B86070A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5A9B86070A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:50 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A607E2C855A7;
 Wed, 23 Dec 2026 00:55:48 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 23 Dec 2026 00:55:28 +0100
Message-ID: <20261222235534.478811-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 01/16] package/python-asttokens: fix build
 without host-python-wheel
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

On 12/22/26 09:39, Giulio Benetti wrote:
> asttokens lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch, submitted upstream, that drops wheel from these
> requirements, as setuptools >= 70.1 doesn't need it.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/35f2cfac4cb08bdd65ccbd193ac39c624b1ca5a3
>
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Patches 01-09 applied to master, thanks!
I added Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 to all of them.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
