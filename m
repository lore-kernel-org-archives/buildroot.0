Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E269606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qX5qLUYM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74E2F606EB;
	Fri, 18 Dec 2026 17:11:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bXOopPmjEVDo; Fri, 18 Dec 2026 17:11:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A021D606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613916;
	b=FTve5PdzaehqL879j8FhVsTERk1EJ9MnX/WPt5/lGUoG7I6exoHtY2vTCO08/x8QrYCP
	 iABYfOhcNcuvrYMU4vHpSIslbrItub9N6YL9baZyxq04lioSdz0UdE85V0FSS65Vi6B0B
	 5otW0Mx9FspoYNMuMq1gGvt3c6t8v7THw7xBXSgH7Cg4d0WdmlIUcGiAaHiAt8BkX5WXr
	 FOQoafwoV8Wn8u8qvhKbhjo3Ok9PVVBAFadn6MLnwFcWmCQsslvMbCxcU7ycr1tdp2JDG
	 x933aHmngfBd7leVTm2PuOncOxp6sNBp5eaPAoUvVPNk8qeNIPXeMrJAfh846qcI7/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=AsAI3Wq4vJgMrSkUOuQ5DaMcUByuKnqMvgiTkEKW++g=;
	b=guV76xkNoBb4ZRD913Sti0wZt+JTkR8MMBL0yudc2+De0C8EmPuMAmZZ4qED/IBBPquT
	 o1vlx+kOJq9HZggCC4G0X8cCmD7ZEIstilYYPVnpTSjLMejWqL7AyKmv8xdUW82oxFCpK
	 Iq/rhC7uJYllI+bS9apN10PG5D4d3EizCn2ruhTh3mZ5ihpX7HmZePNBxn3MWKbA1oIpM
	 xPh2cCDihes8fyO0Xcox4N5IANtXTs4ItsW35V0Pb2c/DcY+EidWeq2txLYTuXpf+dbH5
	 l0koJ8ROQtaH3JuVyUZ0ijE57a/td3d/bvXrznFGjnCsDybxoLBfiPXZfw9Tg3mm7HQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797613916;
	bh=AsAI3Wq4vJgMrSkUOuQ5DaMcUByuKnqMvgiTkEKW++g=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qX5qLUYMXewGpOiEDIwDzcCEQoAHmIlA6YPmj4jTh8BOUfoBrI75zZ/e4F6t91vP0
	 GLQfQXGaUVbdPNkcbnKkw8/rpMKhnHN34Yj1t3vCVdMBu0GVwQgOU0wgu/jy2SdYPC
	 wdhfUBAupjXtGJ6zLoS3x+yjMs94nLKVztLECPfYzhWuxx1ygRJy42kfOqISlV1K2q
	 /NKVg5xIr8425JId+uvhYL7XMO030pDjUr6ODPHNwdm/OjlZPIskx+ZYQvnYrGQa3c
	 n/c1o5Se5hJePFmY1d1L3DTBTK9o5IROd3S4Fm6Pti5C+G8wr+33i4HmFPf1Uul5bA
	 OcdfvrHOKAvlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A021D606B3;
	Fri, 18 Dec 2026 17:11:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3525825C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:11:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1AC7681ED5
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:11:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VjGDgWXNb5t2 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:11:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3CFF581E84
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3CFF581E84
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:11:54 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 614C52C857E4;
 Fri, 18 Dec 2026 18:11:52 +0100 (CET)
Message-ID: <25984ba8-5703-44c0-bff9-69c419c83e52@bubu1.eu>
Date: Fri, 18 Dec 2026 18:11:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Michael Nosthoff <buildroot@heine.tech>, buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
References: <20260204203250.3141089-1-buildroot@heine.tech>
Content-Language: en-US
In-Reply-To: <20260204203250.3141089-1-buildroot@heine.tech>
Subject: Re: [Buildroot] [PATCH] package/gqrx: drop boost dependency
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2/4/26 21:32, Michael Nosthoff via buildroot wrote:
> gqrx only used boost to support older versions of gnuradio since v2.12 [0].
> it dropped that support entirely since v2.16 [1].
> 
> So with the bump to v2.17.7 in 6cf4f6cdb663d224bef0b96fedc183b27781a28b
> this dependency can be removed.
> 
> [0] https://github.com/gqrx-sdr/gqrx/commit/43931aa5860932832d52e4e42cbca47bb0a412ba
> [1] https://github.com/gqrx-sdr/gqrx/commit/5052dbc060076a5b3883ab823ec3fd2e327a42dd
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> ---
Applied after fixing the stale comments still pointing to boost for 
propagated dependencies. Thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
