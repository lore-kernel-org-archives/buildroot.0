Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AEE606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=boi2pT/3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12FBF40AFA;
	Thu, 10 Dec 2026 10:48:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ijidhe_I8_tG; Thu, 10 Dec 2026 10:48:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 370644053C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899702;
	b=E/o8b/1Pze63rs5nwKyFq/4PmkB9jM4ZXMQsFQ4poCZ1FBwwuzvITnEfEMXFXy5DQ9Xn
	 aHaEg0Jjx2RHHcAFmLQKPoUzSLD9cY8uHmPyMORB9fnXeNxqQ+xClK2Rx1z5fS4JxuvuW
	 0+NTyqeV1f7dj86hCKS05bB1ntGDlXZqGVcIiflloMj96kK1+k0huJFlec4DpAoLugGjM
	 Dvqek0HyhLSub2Ld9XvTqLDC5yJOAWfVdmrZn2WnuXqRmIz4cm6qWLXlE8DhIa+1JwhOy
	 MQsj1pW4GEN6pGxOsC8N1VqWRDmLWocavti7+AAAeZndFMj5lKAxC2RkTuAgJeihlbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=tfbuyLAHl3YG065GJLcd4hjZTaVB1ZNkPnGvKAnNv5k=;
	b=XFsUZYz756lGp7A+zZJMuNNmQu2s6vcsk/84gMcBkI3wTDKlxtRaqcR/o8Ov+eEJiVVA
	 Bf4t8Mkps7bTxnEI/Sb7IN6JWp/eQHH3K/Rqu9HJa43bxvVwLsbQlk2k/pmbmVWWRGQyL
	 evAdH7BpvmMnX5XFEHA8VX8lcvjLZAAaHqCYajuT9ehZKdNu8/AirN+07cFLtQkXBPzVy
	 uaA3xwIB+puwCAh2wV1K1unMV3Eo3T8aArz6lgRYhBLqyARc9zAB2sYNAlgsxCvE7EI33
	 E8e3gNmyHpgQvgMiO4Bivhv0+5L5CUcx39VUEw2ebIycBVJZCdAzjNLaOZvi+cr7UIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796899702;
	bh=tfbuyLAHl3YG065GJLcd4hjZTaVB1ZNkPnGvKAnNv5k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=boi2pT/3BocMfqZJG016j9n86pIGN/BestDCLJ3WHSctfk2tZ55qsKcYQ/bO5oFrK
	 xd1IeKPaLUCzvmm6f+A8I3ubjF46FbtKGup2HqTJNgcNX3IShEu/h34DIJAtSCRVJ6
	 R4EF5pzmYDubakzGY12XMMIaB1LB+5YK2IjZf0iiXxP28LxqgZ7FnbzXIwPuT3xECC
	 5mdla3JexfrxTnpSlmNW5qDeO5fLs5MdedX542I/Caiqw0c6WyGw69TmE7zjV2VoQl
	 a3qgWds2HNNVJVlAVZu0e/Jxo+T1uwhqdKojHmkE4OM7ezLcKi1jPMEUOi7xHCULRc
	 PVEjw7Wg6yDyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 370644053C;
	Thu, 10 Dec 2026 10:48:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 306F147A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:48:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 171D96085E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:48:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xzv9GRoEeyGk for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:48:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 416EB6080F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 416EB6080F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:48:19 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id F27262C81BA5;
 Thu, 10 Dec 2026 11:48:17 +0100 (CET)
Message-ID: <9acbdaab-f1a5-492a-8e8b-522a4ffebc0b@bubu1.eu>
Date: Thu, 10 Dec 2026 11:48:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
References: <20261209221701.996366-1-ps.report@gmx.net>
Content-Language: en-US
In-Reply-To: <20261209221701.996366-1-ps.report@gmx.net>
Subject: Re: [Buildroot] [PATCH v1] package/apache: security bump version to
 2.4.72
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

Hi Peter

On 12/9/26 23:17, Peter Seiderer via buildroot wrote:
> - bump verison to 2.4.72 (for details see [1])
> - fixes CVE-2026-58577, CVE-2026-141404, CVE-2026-140065, CVE-2026-138785,
>    CVE-2026-138782, CVE-2026-137884, CVE-2026-137827, CVE-2026-136280,
>    CVE-2026-135118, CVE-2026-130902, CVE-2026-130807, CVE-2026-128881,
>    CVE-2026-121991, CVE-2026-106165
> 
> [1] https://archive.apache.org/dist/httpd/CHANGES_2.4.72
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> ---
I've applied Bernd's patch instead here. (It came with a bit more 
details about the CVE's in the commit message).

Thanks for your contribution,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
