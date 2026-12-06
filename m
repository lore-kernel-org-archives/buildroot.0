Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3AF606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 16:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sWPzrxkg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 714146069F;
	Sun,  6 Dec 2026 16:33:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zofi8jAcsp-H; Sun,  6 Dec 2026 16:33:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABBA860634
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796574796;
	b=mbwS8C5KoHiA5G4Dphq52h+hgDcywteL1Js9jXMkSxHm6yJsB3z2fF3CbSWGWRM5cJs1
	 74N0yBQg6/UYYho5oWCSZt36x9+LYHXX9u31V0/6U/PZUCt4/1y++zhTQHexjUYJa1T7P
	 /mWtlKNIAcggvk9FClXypfVBIGM4MV80MJZwLwZi3KGaOSBH5wHg86o/83Fs0aGpc3VCB
	 BT7cHLlmKc5cFRiygNGnEvDp4OaCZdyN8cIY+PHHJblncWVVt96dc/w2jXcos3Ygu30rP
	 S9D/BbDdtknlO9Mo4ZeCj3NyCLY2aesXt4YuYL8OrnMv59FnJ/NH2vqsFtGxb/IlCTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796574796;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ZW7m/O52/4W9VLPnWYrpoTCLEJmFIbsDsOR0S5I2ndA=;
	b=Tq3RQQo3Yh+g/csFZ7+fi+90ujFYD6sPdGo+jIS++BLtZNuZlJE6/7pmJp1OLbOsSyWB
	 aho+G3vQ56oL8qJ0sYs3+LP5oi3EQ2/QjinMHi7FWIx2Uv+DSz7dQdQMuKZ5elBVQDpQo
	 xuirQFDwZfkvYrRMf3/z/LCX1Q0+bJ1ye//xY+neH5pI63lxoqCmgfAUNJRE0lxkv5MXf
	 j7EnuIumhij25WGoJCa8nMpe1b8VhqreueqwtHq9E+4OOiRPi6z6bVXwq95fdrVepjucx
	 IQAb9wwSWfTWIerq5ONb48pjZlLEnjXmcHm6PAHRElRmvmfLXBOnEyrp3tRIdVYtHOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796574796;
	bh=ZW7m/O52/4W9VLPnWYrpoTCLEJmFIbsDsOR0S5I2ndA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sWPzrxkglFh+hGnWlrg+g5ERPvm8nQ8Ah75yvadB2/s6LUKp0nI1gXBO9ch9kgVUh
	 UIReER5zJwMEVF4qYtFbfqmpA+4n8M1P1z6a8Fc0qEKwSjRUTPJpe30Fb/JSZzZLlz
	 mxVpgvFneGor+fNlbKUcnGDDEdFYrGwXknt9WScwCnBkkkEryCNT6Cj1dWHfqH+E2P
	 xVRzr1lX1XI7mCX7PiwPyyOurWHVpumbhxpMfrg+QK8u1TZr9R9bTiJwNDtam5lJwQ
	 eoNOeFnqNJzlPlwPeb+vAL8Q6Px+CYTYG0oWKG1GkxTIqIqf2lf3UD1A2fXa206VRC
	 JbvPpoPINqUmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABBA860634;
	Sun,  6 Dec 2026 16:33:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 858A876B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:33:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77D224005F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:33:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BiXrit5azHbb for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 16:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9BC4E40024
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9BC4E40024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:33:11 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id AE3A42C8227E;
 Sun, 06 Dec 2026 17:33:09 +0100 (CET)
Message-ID: <d42b126f-d98b-449f-83af-1ead77011889@bubu1.eu>
Date: Sun, 6 Dec 2026 17:33:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-5-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-5-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 5/9] package/superiotool: fix static build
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 19:02, Giulio Benetti wrote:
> superiotool links with -lpci only, so on static builds the libraries
> libpci.a depends on, like zlib, are missing:
> 
> names-parse.c:(.text+0x1d): undefined reference to `gzopen64'
> 
> Retrieve the libraries to link with from pkg-config, which also returns
> the private libraries of libpci on static builds.
> 
> Fixes:
> https://autobuild.buildroot.org/results/cfa/cfa6bd8f81fc76bf7777dc861e94f20dcbffe2e5/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
