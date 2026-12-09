Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36617606A338
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 12:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F2Rup3OO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C905F404F4;
	Wed,  9 Dec 2026 12:30:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3tYMdwcQLhLz; Wed,  9 Dec 2026 12:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CDFF7404E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796819413;
	b=CEAMec4bvhBanYLCeHLAWE21K2PwA4Ir8z7aBBwYBufce/4MkdiGBnowFZXiQRgUUSrT
	 X8gfXxkJ6hRQIX1T4pLVuVz4tqqqplRh9zlvryknH6dxcoWGOPzw32xoN2DHTbsrHfivC
	 aNHT3jOg9nreKU4dHzQrFBrFjhg0f6QJj10jx70L3OwuwIpNUYD14fKQrsiFPdK9Dmj1/
	 NTjX9ChVryd0QxTYXV8bTwtInSKDImwodWGMTGvr6onwyYPebt3o6oC73eVRvOgWDdbwk
	 ZZqtZ6LaNpR3jdwAAybhRUa/w0OUQU3Sy9MUTxWVYYxbwzziC0yCGMwA2rxKT7NzPIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Di+JGtbI46t1/GUisHY/8q21VRq3RBKwu0tN9I98xDw=;
	b=HD4u1yIyvfYx/1RmJZud8X68xHHAepeYd3wcWdVB6upyoRHRzhGuli6zAhQv04SfTN+H
	 eYpRZeYGFVlOLTRSg6IA1Vj6RS0a7DYkmGfNHVTdUh/VoS3vPAXUdMeKgPF5ye9CVYSbM
	 JxP5T52HlCLvMrBP5v0uoyL0zUkbH5W5dUDSAVTBZOFmcuuJZfuA3wUqpiRwSuHrBpCz9
	 3RHu1SzV7yrV0iK75p9IGP3qlzYTFdoA9FQQSAOBZm+3fw0Wapqgfl37SuPUOGbiutkIh
	 Enz7Y1iaRKKvVBVqQM1YgIfoZLid8UCXdJmKGdXKsUcRdd8yfqzjHrT0pqnffKryv+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796819413;
	bh=Di+JGtbI46t1/GUisHY/8q21VRq3RBKwu0tN9I98xDw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F2Rup3OOC5l6L/56Ib9Y022wGdksyqZHlavIS69qyyVUUmBa2xo9xVY64fQH9BgXp
	 C32U8lNPYv6per/4H+1VQhpmoGvxg/WhU4WU/Dez6wVPR35RE5XPzwtDsUoQOTq0YD
	 Log56n2kRm1fYCu+426SzEpoN22aGZsBqC9drbdDmaGxDNRapN8PXcDsUwoikHqP07
	 e/qKVaNRVJU3s7IM5njPeNzADs/LHMyuGIHiIEaaRAnbtB5oc5YAipvOTpTmF+eudl
	 RZqDf9NwqIb1EbJAUjpoCvfhJRgLUFEWpgzEd1tSprx3ID/EoOaP5sITKFmVzPq8rL
	 j2b3xPuASTWtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDFF7404E8;
	Wed,  9 Dec 2026 12:30:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BA27F317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:30:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9FBA4404E8
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P3v4RY_VEt7M for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 12:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E0BD404E0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E0BD404E0
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:30:09 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 595552C80B68;
 Wed, 09 Dec 2026 13:30:07 +0100 (CET)
Message-ID: <d130dadc-53b0-423f-b342-3e420d4cc559@bubu1.eu>
Date: Wed, 9 Dec 2026 13:30:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
References: <20260530073921.263279-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20260530073921.263279-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/flatbuffers: bump version to
 25.12.19-2026-02-06-03fffb2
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
	TVD_SPACE_RATIO,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/30/26 09:39, Bernd Kuhls wrote:
> https://github.com/google/flatbuffers/releases/tag/ 
> v25.12.19-2026-02-06-03fffb2
> https://github.com/google/flatbuffers/releases/tag/v25.12.19
> https://github.com/google/flatbuffers/releases/tag/v25.9.23
> 
> Rebased patch.
> 
> Signed-off-by: Bernd Kuhls<bernd@kuhls.net>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
