Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1392606A330
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 15:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rM8p0S5z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC19B80F92;
	Wed,  2 Dec 2026 15:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id muRwOiPH6-YX; Wed,  2 Dec 2026 15:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFAF780F78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227126;
	b=ENjgloloJYz8/nplkjgiWfQyIUMdaiwfuMkkwJVdgWXZ4NcWRB8DcIMXha92u+CKzux3
	 XLrrfLAOfUX2rcmBFM+cIZGcCg/YJ7Go4mtBKKiaxMt8Ff1xtsPns5PiY5pE6rauDjH/c
	 88u+817tKMxz5RAA28Xb37z5NaJNUiGR8lz+txga+6NccGBl4VZmrcG8qjDkWo83tG8mJ
	 IwK9FYhuZO5xhBmitICPFrEvqR9odsyLb52lklnL/SV4F3VO5kyofpozpMzv0+QITLvrx
	 KnvkN13ECWR9dCYA1PKNVPj8A5cCu/ye3nWNYBiU5Ih+oNJI/6Vc8Opyd6ll+USGM7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=koNgcpwIkBok4ybjKPLER+XKwaLPjCzsPzTBXGq1ggM=;
	b=aBqMh6fydWBfvcFgZM9fGu3o9Q7ffljdwTbtfpjRWKs/1UMi2VrTIYKHxuagN/AIUwiD
	 nw06OBEaiR0tx3xeBw7giJlSo+HL4BYBmW3e4+hkMOfPUYvLw+OGqSmMMGpfy0XgQL4Xd
	 QGByYuMouW/ovIx8ku8ldtPClsA8oA0xCIFvSHDGnPoV019R36vaINmQJZF5COQYSyE/9
	 6MrVQ4jy4sODF/S5UeUMzT3+AIvYlpt6noc6yQF4q1041ZjXX262euDiRCNYs0Pl+ZtU9
	 WNhEfj89xE65kLRP7mMLtR6or+QfvLeujf+3azDT3y4JDWisNPBaBJaoNRWCQygMgYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796227126;
	bh=koNgcpwIkBok4ybjKPLER+XKwaLPjCzsPzTBXGq1ggM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rM8p0S5z2OyzMCBZ/MC7pGa4tw8Lec0BsR4W6asNj+5bsEqWywGi4SXZvXShsqHqH
	 V4Mxjw9Hlz/3nMwcfxRH3v4fa6xTcG+p+94RogH8oqtITkUqsG7V6WcM9Do5xilzhO
	 ejn7lGznbQIpGXyNeY9zLvMZe5lwhg4HEkJZOZffW/tZUGZ00e44uwrL4dS9LWL0mX
	 Jre3iAMy+FIfKgqP1eNIqAHux7d1h8fUoYMB9sVd9AlEFpPZptWU7E7AVQLHAf96l0
	 dP9f3A8AkOOcrUnQ0OiLE/rwQZivwKxX7FxOIFpy6FIGEWzQpejo3DPr9PBQkBgQaM
	 cQMtZb6KRLAkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFAF780F78;
	Wed,  2 Dec 2026 15:58:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D29C52E4
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:58:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B9134400F5
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nPpwH266H6_x for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 15:58:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2552400E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2552400E6
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:58:41 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A54282C85114;
 Wed, 02 Dec 2026 16:58:38 +0100 (CET)
Message-ID: <c3d2a319-f3a3-448f-a598-d656b0093eb1@bubu1.eu>
Date: Wed, 2 Dec 2026 16:58:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261201180917.4109727-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261201180917.4109727-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/python-tpm2-pytss: remove
 obsolete dependency on python-asn1crypto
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

On 12/1/26 19:09, Fiona Klute via buildroot wrote:
> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
> 
> The dependency on asn1crypto was removed in 3.0.0, see:
> https://github.com/tpm2-software/tpm2-pytss/commit/91a4fcea50d616bac26a1c9137581c5c2826aea7
> 
> Fixes: ef347d2bd156e7b6cdd984dd7b3d888cf78f8e5a ("package/python-tpm2-pytss: bump to version 3.0.0")
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
> ---
Applied to master, thanks! Unfortunately this package is still a bit of 
a mess, partly on our side, but mostly upstream.

* we have select BR2_PACKAGE_PYTHON_PYYAML but that's unused and 
undeclared since 3.0 as well 
https://github.com/tpm2-software/tpm2-pytss/commit/66acdbd76abbb666f7d9f80b63dbaca96002eb31
* we also have select BR2_PACKAGE_PYTHON_PACKAGING. That's also unused, 
but still declared upstream (at both runtime and build time even: 
https://github.com/tpm2-software/tpm2-pytss/blob/master/setup.cfg#L32 + L37)
* upstream then also has a bogus build time dependency on cryptography 
(in our _DEPENDENCIES list). It's only used at runtime though.

We could definitely drop the pyyaml select, we could (I think) also drop 
the packaging select without harm. Getting rid of the build time 
cryptography dependency would require patching setup.cfg or passing 
--skip-dependency-check to the build though.

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
