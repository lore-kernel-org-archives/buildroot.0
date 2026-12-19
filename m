Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C48606A334
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 23:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MdmdfGzp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 855A140982;
	Sat, 19 Dec 2026 23:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBOAnGAjQ4GF; Sat, 19 Dec 2026 23:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9574840A0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797722174;
	b=Q23Ad1YVlT4+tKiCzSH0fPwi3xDt4LNRbWwVPwnjhqPToclf+NCWL9eN/cY3pIYYTO0x
	 QetsqzIQHxFO0nTZkfQTw84HcDAiYIlnL9E5wVYJCFz3ntPISbb3+jd2NbKZ8pC7y3G6k
	 +1qTgZbzm8T92pafpk23Hg9ZRVMrMk6MMc9TBb4gUpSUubGVPrBuDoXJVPlwTryEeQws+
	 Ym05ve3d1Dn2qUf92qXugzGiT5ZV/Ye9ubPFD1FhIUqiaW20zVSuraqkHgPSChUDs3lKD
	 qd44aUb+oz0KKNbi524fSyS+OIJcgHBjI0UjxPUDeYkO+9098wNqa6fgT6UDq2ksfYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797722174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Zk1+cwMPLbXI6NLgMwGabhCQWYlWZB/OGJjBeXa7kgU=;
	b=lVMnq2vVmKvtOlNrAmEaLV4p05sFJXUD2jHhKzJXHiLQ9nZgN+PrgqfNIpqqyFL2Am6A
	 7AqBhDOUYpFJJ2gU8pF5Hk32WmrfLzHGuK+glopUSc/a//QzzhFiuOK5s7jYNbFSMJiBC
	 JhZvRB97JeIPVhKP71ii7cha8D/xn5QPNt9irgIN85S8VyuGAHRABWhhoyh5M1kJwVUPu
	 sjdOrWhonrXiHim6UsNeAdtR0DA0VR5CVgrGF27aYw/p90FJOZf90/xMmO6w+ntlI4m0L
	 SHaJMzpN/iM/xt9oRdjzSaaZGSZOMLHNdKEYt7ioiPcC/3UzT4TwLO1q390w+GHur2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797722174;
	bh=Zk1+cwMPLbXI6NLgMwGabhCQWYlWZB/OGJjBeXa7kgU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MdmdfGzpqww+bOD1BOe9pq5C6+LzYD0fdpZc8GYJroBS4dSe+f5HGKVJkwVa0zn2h
	 wFHis6hNHqskvTu/IYLgRainMtsv97fVK5ncITaDifX+/K5LF3MKVJg+00VEpNq6wg
	 iBfnhBSYRyLpCpU1LHlqS2RrEYcXSkHzI/JqiTiQtTnEz1+pRdX3Yz4L/dwAy2YyFR
	 heRFdyJ6J2HoA88xQG+Qrj8OzimPCNKjf9tcbnU0UUMlXPaS24V2bDR2QUBSiZ71nf
	 ZBgGY0rJdK/dL17147kQgif8u+3lwDEWDUMMoAnhDPmw/XqGEywkUEIjNWcwfhKvsG
	 9ky8x1Cm0fSlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9574840A0F;
	Sat, 19 Dec 2026 23:16:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FE42C6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:16:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1D4E581066
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qHiPvRw2_V5P for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 23:16:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39E0F80A96
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39E0F80A96
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:16:10 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8898E2C85137;
 Sun, 20 Dec 2026 00:16:08 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Colin Foster <colin.foster@in-advantage.com>
Date: Sun, 20 Dec 2026 00:15:57 +0100
Message-ID: <20261219231558.229118-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219223202.3026791-1-yegorslists@googlemail.com>
References: <20261219223202.3026791-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-tftpy: fix build without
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

On 12/19/26 23:32, Yegor Yefremov wrote:
> tftpy lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch, submitted upstream, that drops wheel from these
> requirements, as setuptools.build_meta doesn't need it. This fixes
> both the target and the host variant, which are built with the host
> Python interpreter.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/92f476b7d5a6054ebc62e1b35423d8052c2183c5
>
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

One note: I find these claude generated commit messages pretty much
always overly verbose while at the same time not focusing on the
essential points. This has all the info that should be in this commit
message, yes, but at the same time it could also be so much more
conscice, especially as we've done the same fix multiuple times by now.

Could you try to make your commit messages a bit less verbose? (I did
not imaging ever saying this a year ago...)

In this case something like "Backport an upstream submitted patch that
removes the wheel dependency from tftpy's build dependencies, as this is not
needed on modern setuptools" plus the fixes tag would be quite enough
here, I think?

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
