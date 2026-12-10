Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11023606A323
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 01:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IsN8Hnwk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21EB940C12;
	Thu, 10 Dec 2026 01:02:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBJoq7i5aBVt; Thu, 10 Dec 2026 01:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A120E40C09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796864548;
	b=IDA/CKorNArZwxundHwXr1r2y6kJ4SiGdUsGcqGF02GHCG+A3bVV0wotYLD2CG8men0n
	 HifUdQFViwKuUDSiJ17FALMTHxiykLM/3xkmCRWRFSlBjI28Uc9Wqrtz9ejIRLQ096fp5
	 GnTDu6ZriJ/PldHNgPvcUWaHljXK60gX6fmHXi9/u8TzacvqwiN/BeZZhwOYJWnyTyUg9
	 f3l7e8WFBjNXbFPPfn995121G4VmxZXPAcWFk8D9brhgOjWDw5kdZd5AVn2JoH75N8PLX
	 QM357j83Ynnrc3VPHbk2CnBjIQxdZaAWzZIDW3LhyIyKvbY+BeeY5de8sM3zsYuXoag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796864548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=JUjU4r6QijBHTXPyGr0ENYHricsTbEd2G4YhqU8Evgc=;
	b=FMZO4SRO73XFJ3yhYsENt3ZPY4diBDw0mutp306UMoUtT1t3ydbm4v7r9lthWjLAl6hv
	 hL+fp54rJcgZS1xSJl6QbYk+oq7PeogmITzY1bC2CuH+13U7KII4zgPGdVtlb9+le1E0J
	 EYZhZ7yVrGfwjXtq2UrtLAAeTthw87F3GWZOUEiOeiPLWsJIDytsp4kZRdsrCpWHqRC5d
	 chOrY4fj5I8qchNHLPDGbiLaKvEBTn7Ows9+ZRfi9OVSJwuGSNlUSWJRiLJE6/vSj0awN
	 VuvSA43Bw6CiNWNvqKU/ptPd13skryJZ7LxHV/2GPk9kX3YvnNP+8ehSVK3k9y9rkqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796864548;
	bh=JUjU4r6QijBHTXPyGr0ENYHricsTbEd2G4YhqU8Evgc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IsN8HnwkQAmfQdn2kxWo9+KZ0mRAnMicXWFMqPSCW71x2aZEbRqUstit38iRiG57L
	 JDnltR+0bCtQtVp9mhWn10z/0/juQk4KCjymI4vEDiLZE3q1LRoih9U/K6UacZiYzd
	 VAM8UBOuw14767iQIEHx99T4pr9PT3SOWDdr5PG8YF0oWhYTVWvYwkz6Opw/7HspyV
	 iRaQB+trRYzKK4HcE0c1HipwVx87YULtRXlokRlHTzOTussaQl2+un/jxuut4Pt4Y7
	 56XWur/gX8wIkTSKtUuk6/ufMdZmdUCm5Ycl+iU0PNPcBaIP3nWmuFgs5jGtPKC33u
	 fQyZVbZi+8rEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A120E40C09;
	Thu, 10 Dec 2026 01:02:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B7E92FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:02:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B4BA80A88
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R4hLZC8U2jSf for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 01:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E25180A87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E25180A87
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:02:24 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 3F2AF2C81DB4;
 Thu, 10 Dec 2026 02:02:22 +0100 (CET)
Message-ID: <39c19513-1525-4cdd-bc42-036e861623ba@bubu1.eu>
Date: Thu, 10 Dec 2026 02:02:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Scott Fan <fancp2007@gmail.com>, buildroot@buildroot.org
Cc: Daniel Lang <dalang@gmx.at>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Refik Tuzakli <tuzakli.refik@gmail.com>
References: <20260310134131.418353-1-fancp2007@gmail.com>
 <20260310134131.418353-2-fancp2007@gmail.com>
Content-Language: en-US
In-Reply-To: <20260310134131.418353-2-fancp2007@gmail.com>
Subject: Re: [Buildroot] [PATCH 2/2] package/paho-mqtt-cpp: bump to version
 1.6.0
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

On 3/10/26 14:41, Scott Fan wrote:
> This release bumped Paho C submodule to v1.3.16 and updated directory name
> to externals/paho.mqtt.c
> 
> Release notes:
> https://github.com/eclipse-paho/paho.mqtt.cpp/releases/tag/v1.6.0
> 
> Changelog:
> https://github.com/eclipse-paho/paho.mqtt.cpp/blob/v1.6.0/CHANGELOG.md
> 
> As of 1.5.0, a C++17 compiler is required to compile the library.
> 
> Also add missing LICENSE to the list of license files.

The hash for the LICENSE file was wrong (copied from paho-mqtt-c), I 
fixed that when applying.

Additionally I dropped the new redundant GCC bug 64735 dependency as 
that only affects gcc < 7.

> 
> Signed-off-by: Scott Fan <fancp2007@gmail.com>
> ---
Sorry for the long delay. Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
