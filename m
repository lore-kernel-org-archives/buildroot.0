Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06567606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VbY63RB+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B85C8405E5;
	Sun, 13 Dec 2026 14:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6jO4Z___ZG5I; Sun, 13 Dec 2026 14:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8B20405F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797170536;
	b=SP/Peb+wUmekim2++1pJUh37oLWzoQIc9jOFdBt9Hz+cjIfmFSJ+AGcdi4uMjdTMeF40
	 GE8+87sh4nGwQ2kYFkBh7htTWzDanHVvmd77bu1l0JFdpKz1uYm+3QszeB55rJn4djN9f
	 ThD1x/zZjldZvU7qrecMgmSRnGHcbZV5ryMYP0+cKkhG13dXTpoCMB403q25iS0OieuCd
	 zFnlYSHukC5rJ8TGnGal3E2a4tvdj+5lNXYwblcVGLLiAx7jmsqmqWAZZ7unzraXTgrVN
	 NVhSO9eI9bgf5u6w2pGwP0j1/1pRPkyN7F2i00qkC0FniBoheYmaEYxc/kt314KRiMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797170536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=TneM9zBx/x3b5qczZhQpCG4FYfUgk59L7+sIUhg4t8A=;
	b=MdbbzYVCBwFvYNxvdstdQ/IuQYjM0hPfguCaBG8+kHwDjoagRwlyQ94B1ojJqu6i17sF
	 8iiyuYOOF56FVpG04eP8TdS8NL+3xffRNgDKrH0f+IS4KiNBo62YOIU+HCPewuwAWCIgB
	 iHl8XYbElTAl+8msTULdgFkzeLxG5jdVjsKY/FYLyfczFhm6i1MKBWw2mep7nHV/lAi8Y
	 XIYkjAvwmnm5X/acAIol2huDo7quF47MMI5aNKFXU4WLcYQ5IxjJIDoBpfXr2M2SpXkQB
	 4cqQZf7/4+7sqZTKP3SX6BHvufc6DDJpjyBsRhbW7G9/fLJqkJ10iwIPuC8NBVca8oQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797170535;
	bh=TneM9zBx/x3b5qczZhQpCG4FYfUgk59L7+sIUhg4t8A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VbY63RB+iuSBTKUNM1IaqZS4MJmRJ19LOo14xzqlkVjCOdBaUHkScIfBu5NOc4TX9
	 jQQBlcIBppl9HNLJf304w00P88PNR2KYKyyPe/4n2z3azpf7Dd5ZhN6JlkSX74oppM
	 vt7kYx4jSot5PbdomgDVwvFy5ouBX6lWWoFyAsNr7E54hjQsNtURoqPZBkrYlbqOdu
	 5Q4LcVt9slrCNrvwG37j2xTA/Re6e9auDwCHk5QRFYN4efiw1xxpEjaBY71mrje5XG
	 5Vjj/25Fwrwn+5gSK0EDX7UOjtOCjiy1ph3js/TpOeO1o6BEDe0A8HqY0JDay5Jzhs
	 mQRelS4G9qgcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D8B20405F5;
	Sun, 13 Dec 2026 14:02:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F4A5111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:02:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 70D22405F5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mx4HEy2-aGdU for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90588405E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90588405E5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:02:10 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 784AF2C84AE0;
 Sun, 13 Dec 2026 15:02:08 +0100 (CET)
Message-ID: <999b5fe4-f0ea-49a0-9df4-17be5ff9ee3b@bubu1.eu>
Date: Sun, 13 Dec 2026 15:02:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
References: <20260525200107.639014-1-chakrabortyshubham66@gmail.com>
Content-Language: en-US
In-Reply-To: <20260525200107.639014-1-chakrabortyshubham66@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/tk: bump to version 9.0.3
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 5/25/26 22:01, Shubham Chakraborty wrote:
> - 64-bit Capacity: Data values larger than 2Gb
> - Unicode and Encodings: full codepoint range, added encodings, encoding profiles to govern I/O, and more.
> 
> For detailed changes, see the upstream changelog:
> - https://www.tcl-lang.org/software/tcltk/9.0.html
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> ---
Tk 9.0 needs to be bumped together with tcl 9.0, so this needs to be 
sent in the same series.

I'll have some more remarks on the tcl series as well, so I'll mark this 
as changes requested and you can resend this as a single series.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
