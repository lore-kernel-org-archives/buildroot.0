Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2CF606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DcD1rdCw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD08660AC7;
	Tue,  8 Dec 2026 20:20:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ZSfo8pST6Tf; Tue,  8 Dec 2026 20:19:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F8476088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761199;
	b=qY9Gzp9OJJ7YkES9bLr3c8D7yEGDbziUCD3qTeDVJDfojibEAese7Bx0vJSv66/cDn70
	 YpXyZ3pOAlyuL+Ow/OmA7bEvDgp7iY0zK6Je7CoBhcYxSij0o/NBskFxU1n1BIXGudewp
	 5sgt8pNLN0kAQYRnwDW9rsCnG4VK0GrjgSOpF4/j3cN0m2o1k9Anjz476ehZWJ3KG4ADs
	 gYgTnrHz2jUFOOGfYFNGFGRnhzy2jrjA7gZVCyLoZ3gTp+Nq0eiP2h6LxmoRmygluUNbs
	 CIGurzzB173wx370Yfz6ZvjVlloM+1G87AYtdtZjA0/AhexeSXNajRhqtyKRujWfaSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761199;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=wNHLd3tWjU/eiDKyYU5GVZ+rdrIgXDYCtB3RH4huDoo=;
	b=bGHWlxlt+hBQnvqNPgQS7FfwtC5CYMnvxbGWbEZXu0WoBW0uCVIGZpvxPO6nJb3Jxypf
	 tcMceoSUR/3NLyjW9BKUiovzcrYnx9qArmeyWsWBU2i+DFGmUETYv6JFi0G32w5cg8V8n
	 D4fUMJxlt32bO+OJ2EK8vX89QTH4LsFrVujOl4y2U5R/DDpzuMfv6QW0wYups/QAbwfv0
	 a9s1F6w9qz9oKM8Mg5UHcy5twOjU739c/K23sydw8U1aQRybyfqFsUtk2KMaRO/TxybFS
	 44uLzD35tTZYuRuUvYn2Xkn5hPqiYdOTo7jsAOpObajCFQ+QYkOUU3k4oOewK7XyTYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796761199;
	bh=wNHLd3tWjU/eiDKyYU5GVZ+rdrIgXDYCtB3RH4huDoo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DcD1rdCwfvsKaZuQkrzE2cIgfGjZLqEmyKxQNRICyPGsLExAx465bfOPiSzmWNIJx
	 m+vuyTHCNgHiwjBctsC59Ic3CrG2x6v+/aP87DG/vlE/U2WYlGwQjRvDUJhXRzmL1x
	 HCXsmwe8w87Kg4RN2v4BEJAEA/j5taTM59VLtS4AYGFHp/gqHcotCa4HE+jGJe5K3J
	 f4Bo0dQ0QigOYXnkPszSQ2eAbWwa8qbef2AypAnQDS3+IZfJj5hG3aquAN2VQLDnKF
	 wIQtvmXb13MZAM3mzJUH5Lzyp2rQG0crcuzxQQRHkq8wmmINEvuExmnpa/CVTLZdyu
	 37oF0HQYKppIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F8476088B;
	Tue,  8 Dec 2026 20:19:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 37ACF317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:19:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1DA4F6088B
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:19:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HVtrVI5WmoUW for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 59588606EA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 59588606EA
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:19:56 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A73B42C853B7;
 Tue, 08 Dec 2026 21:19:54 +0100 (CET)
Message-ID: <457e73d4-e616-4dfd-ae96-784c0fd5d229@bubu1.eu>
Date: Tue, 8 Dec 2026 21:19:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org,
 Michael Nosthoff <buildroot@heine.tech>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261122221014.3945599-1-bernd@kuhls.net>
 <20261122221014.3945599-18-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261122221014.3945599-18-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 17/20] package/boost: system: update
 description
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

Hi Bernd, Michael,

On 11/22/26 23:10, Bernd Kuhls wrote:
> From: Michael Nosthoff <buildroot@heine.tech>
> 
> After removing the stub library in 1.89 a CMake config
> was added in 1.91 to not break 3rd party packages requiring.
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
This needs to be either folded into the version bump or be after it. 
Folding it in is probably easiest.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
