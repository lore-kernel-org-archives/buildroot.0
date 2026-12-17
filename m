Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5950F606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iJmv4nEA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36F7460BB9;
	Thu, 17 Dec 2026 23:15:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JLrRcX7qNaeh; Thu, 17 Dec 2026 23:15:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33D1D60AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797549344;
	b=bHU6K1hG401ta/nPZRu4ZDr/ZFnD+Rh5oJIX+2WiSIAsvH4mtidFHDdrg7vXC+q4ppuW
	 IWijaIjAkpvA1EljLLHHCOzgHq3twe9nEGIU9fQoWh5ww/uHwWwBRmb+ZD9pbOzT9naK0
	 7tGdBzYtU0QRCl+j1J+IJDrt+8mIUp4RZI6Bzufx8vZ+Hc9PJ/59yn9HimWz33eBCkbzP
	 2662Rulbb9JDi9S3IFtA0dN9D+ksDuiZBMhee6wcleLmrYr7o3DzoGDX0vbvDaQARlMOc
	 HcU4BcsizDUhYKEcpKjCGswJV+3BVXwgCTFIK2vI+B52IgZWczQebaO54O2PVEoNwIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797549344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=X8suNCJkMDyOyur4qwVE9rwut2hU8BhDgd16/9ZgNcU=;
	b=lGwB6LH9Ka4xb/se5X5HOdtbv6tRRILbHMCM9dCsf5Yw+PRuGni9iGZWbjrX035O2fvB
	 pTPjFDnh+DNai1z9up7rJSCiOltPd/9PmHB53+evl+aKRWEnsd6czml9a3fWk33f0DAvh
	 qD/kNdPHCRks7k2/ql2AJi9B/O5MVJGxqJydvyLD1SxHcERzQdgqaJAxXoOYiH3T+zYml
	 mz9oIWT4/ALU1AWpWwQIrgnG7uhk6f2aQJRKtKn+LUpb38ZrZBhaMsVdlY5X0a4TCUDjq
	 66v5j2Zd6VnQ9Fv1QPXrwuDEueSmSGx6DfuFJA3N7WWh8Ap4FqC9G4coNhwKF5tm6Og==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797549344;
	bh=X8suNCJkMDyOyur4qwVE9rwut2hU8BhDgd16/9ZgNcU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iJmv4nEA5ySVGG3vgf9rsumDZbpQfYJWBC18oOHGkqs5mn9+pJgwMhCL9DmBMaYIE
	 o+dQ7A5XWBg6yn4s7abfIWdyk/ftWS/GLJyTGCLl/bDwbF8/0kpHXO5qQ9MaFyqc8p
	 D2VVZcGObG+6F0QvrUzdd5+EnNfQWtz/G8HrO6C2SJ7UOdG61jAnvozaw/hkJVmu2z
	 bSJM6XwyCUv3uAjD9PCDqB2DrECRgtf8Q5SVmKJDPuMLNodgiqejMpQSEaZe7gPoru
	 GhDE4tvWJtA2SFPqUMeKTrTUfNVUMCls+vIdp9tD0k3OEMwNWKnFKuOvF05XP0YLWG
	 x7BUrKpeHwdFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33D1D60AC9;
	Thu, 17 Dec 2026 23:15:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 752CC2A8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:15:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5AE8E402AE
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:15:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3LneLSOCQ7-l for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:15:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E8D2040286
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E8D2040286
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:15:38 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D593D2C81C63;
 Fri, 18 Dec 2026 00:15:36 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: "Wojciech M . Zabolotny" <wzab01@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 00:15:22 +0100
Message-ID: <20261217231523.1266599-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217090548.1504426-1-yegorslists@googlemail.com>
References: <20261217090548.1504426-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-pyusb: fix build without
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 10:05, Yegor Yefremov wrote:
> pyusb 1.3.1 lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Backport the upstream commit that drops wheel from these requirements,
> as setuptools >= 70.1 doesn't need it. This fixes both the target and
> the host variant, which are built with the host Python interpreter.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/63b5130e569ddd9eb7f3f93242f1edcc6c2064c0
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
