Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE0606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 11:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jpw5W5s1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E236440D08;
	Sat, 19 Dec 2026 11:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zd4xcX_zOMdV; Sat, 19 Dec 2026 11:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4410A40C2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797679160;
	b=e84zMahYOHolxtKU586NUVGPPW8C6p5jmvi5aLWJcaNWM4ySEmCmx4zS0SIcLHC/sxpR
	 n0n9dw1SPRdtlcRubMHcupIckz8U/K93XYpplrTwLOD968eZv9t9MzuWD6/infHG2eu+1
	 NYabVm12JPFClluc5cYlyn52VQSWwjDGGPzrgbeGLkv+TB+CEWMQ8gazHMcHRo8UrSalr
	 mKsp5Sq5VZwJ7UUZdjx6l33HqQXQVzqzuMQZDTAVtlqvm7vJFEno+n0pBIY7ne5d0HhA7
	 vccgC7bnNybJSgMJSNj8vOpBKT/wGIQyQIH6wUpNRc3RfLnS4JDHyWDyJJqgW9SLhoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797679160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=N9W/Ay37pQKAyAelI42rg0cXsSnPh9LsQYJDie49DgI=;
	b=FJiAHm0VSM1Z9sDNB3Q7/qsGjPIKApGePOYZeFdyMZup17u/5/5uSKErRTeeaGWff9Yu
	 V64ubOepiJrlfR9DIl95THmo9p+bWVuG9AWfj7Mo4vrXkcDqQs1/2/jYzyEcwtfjZa/T/
	 T7rXAt5ATvkmTyh1tUsp8bjdgyAeQr6UYNkqXd/Q6u/KqwLTbnnsWTva/FRCxGJAcyEBg
	 YV748zIhDWU9YRUXexgdk/Vw67j90+aY7AP5VrK2P2fn6ew3pYsjOaK6OgyDbsP/UEGJY
	 qNCozRtFDw4jO1UXXQ1JrsooaKvg5Er6hmsQrnWDToB7gLqi0bQQxTi22ykKIsnsrgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797679160;
	bh=N9W/Ay37pQKAyAelI42rg0cXsSnPh9LsQYJDie49DgI=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Jpw5W5s1tOH/rjeZgWSbEkmr7OJPFvW9WMWOAD4ELsiTbB0r/GcOpyWE6PlACmH64
	 9W+6G412Pex2plwPMAuoQ94JrNP5q/l7+40JQI+X2TOxdzczee1OVEQpKvP1ilNPVT
	 g3csVF7nyH4nayB6E/r/FTgltL9kbYgIaw1x/uFupdgoHQAEWtdS16QLQom8STFUmt
	 Fj6aplzMT/k7a6A2K6p3q2c4MvyqLU5TlgsgmBorkyT64lSRgdxgNJeQ1TnInIAAa9
	 ODdqD0CHxkYle3wex0VmT5S/hglgj1DotbAL4m6HLWm7rjaub2UaNdmU8gno/CmvBG
	 2M6+jp2mKSWsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4410A40C2A;
	Sat, 19 Dec 2026 11:19:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F24F76C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:19:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D808160622
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aHhC_WVRX774 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 11:19:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B6C460604
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B6C460604
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:19:16 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id D52BD19F5AF;
 Sat, 19 Dec 2026 12:19:12 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 12:19:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 12:19:12 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org, Bagas Sanjaya <bagasdotme@gmail.com>
In-Reply-To: <20261214173542.902600-1-peter@korsgaard.com>
References: <20261214173542.902600-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <76abee24219765cce00547f2eaf7383f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/git: security bump to version 2.54.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 18:35, Peter Korsgaard wrote:
> Fixes the following security issues:
> 
> CVE-2026-111760: Recursive clones are susceptible to Remote Code 
> Execution
> https://github.com/git/git/security/advisories/GHSA-vp2w-7xxj-jvxr
> 
> CVE-2026-113408: Path traversal in Git allows writing to arbitrary file 
> via
> cloning and committing to bad repository
> https://gitlab.com/gitlab-org/git/-/work_items/809
> 
> CVE-2026-114467: Out-of-bounds write possible in Git when git-merge(1) 
> used
> on tag with more than two GPG signatures
> https://gitlab.com/gitlab-org/git/-/work_items/810
> 
> CVE-2026-114469: Out-of-bounds read can crash git-apply(1) when binary 
> patch
> inflates to very large size
> https://gitlab.com/gitlab-org/git/-/work_items/811
> 
> CVE-2026-105437: Heap corruption during large merges
> https://gitlab.com/gitlab-org/git/-/work_items/814
> 
> CVE-2026-114466: Arbitrary data can be read or written through
> git-fast-import(1) and git-fast-export(1) features not marked unsafe
> https://gitlab.com/gitlab-org/git/-/work_items/812
> 
> For details, see the Github writeup:
> https://blog.github.com/open-source/git/git-security-vulnerabilities-announced-7/
> 
> Release notes:
> https://lore.kernel.org/git/xmqqh5hosgw5.fsf@gitster.g/
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
