Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A77606A6B2
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 18:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FwJD7yuG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0AAC61B9F;
	Wed,  2 Dec 2026 18:44:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfH7AkbZRrGz; Wed,  2 Dec 2026 18:44:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 565F760E64
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796236901;
	b=bpYOJcZLCDRcN+hu1VmE7y9dxHAaTic6tH9pp0rCqT/y4OZNPQAxoAInI+VAQXExs4gD
	 8dEm32VRboNgWs3QfSJX6BhN+qtwqLdYQOW15nO6UiIPzjH/N1PxDsuAlAi/brcok7NkM
	 tOHPq3ZyL2l3cbyZbMstaSQbXxmNmV0zyjjnZInZrzIx+xnig3OcbB9Uk8iFv3SlJCaTx
	 JUrWez8VHRWufuFl9ZQiXqq9rILKF3480VbbPbuJxIIdmZG0M5QDNiaHR8LfAKkm60AY0
	 jgYV/rEMzjREGtsk3QY4aU0R053/YZ7274EtWTFu495RJJfB0izyJOj4JQvQ4KIASUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796236901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=aG+wf/5EV5Ts32EkTblVBO1YOSgZUxepFac1pmcu3Lk=;
	b=ryyLn0O0FfQoLg8tgIifnFwRZRZWjLyG0YWNK+rO0dXcBAkMj8vlM/Wa5GT7C/vYneXO
	 dZrgiFtxFNcOaVzRYPfgKdTtMQVv8JZbexLpe2KI9okAqjnddQiLYbv03YaaKt82DmfMX
	 dzINdG6hOOep5gwtGjX189AZ3hK5mvDYMyE7lhICiK+IFaFrQlWSQrsfTjV1y/fIEOfJo
	 0hspHSpIOO+l6IokQI9ADb4iPB896kvbENF0QQsxIYzZPg1JLqgxQiZuuYeoPmfr95bnn
	 DDt1cFyawE2+qlDSfMgNXLfXTPpmYAcGDCD7OpR31XnSPfyzRIeX0jUHqBFONWnZM7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796236901;
	bh=aG+wf/5EV5Ts32EkTblVBO1YOSgZUxepFac1pmcu3Lk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FwJD7yuGKg22L15CtDokbQbiz9KmpUSxD6IZ1MEuGoWXuvgP/22Kdl6Iy9nIN7nXE
	 fVha4mNGDXPxOsXbB117TjAcfO1XovqwUqVepJB2CYIuUfMI2msxif9cA2OWCJnIFi
	 KDttRpGzMR0fB4bDUdD2w6dJeL8Om6MEFvLgc2HCEgB2m0dCfz1gYYpPCuZcy/LcN7
	 yydF8C20uK2zM9G0BZRNVAWKWTWXsfzzMGvdX/ORZPjHOQZmaK5f4O9lnwclq70JuA
	 0TL9JJfPP1/IlkZtNZG5Hd9mmCKQdRDbMAbBKTX8hpce89DGP2ZosxXuBhs+9dkvLY
	 O2xzf6Y9TWJvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 565F760E64;
	Wed,  2 Dec 2026 18:41:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A57E5158
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:41:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 964F881F4F
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:41:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woOylJA0CbLK for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 18:41:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4D7282257
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4D7282257
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 18:41:38 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796236895; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:I0AdzTFjCdcNwCNTWzAKzQqYkBlz
 s0OMGT5EqMPl5XG1ruRbvyzjkU0Dw95pMvGVv2hfeUJsc7GhSd7hssasPqKueDevGdlf0xmavg5
 djaiNcG+cw+utch3iAbWh1kvjQEyQqN5S4Av1YDyzbYrabUgRg6oXoj7XL7huqlQIkI2FMCEuRD
 HMm2BGe4BVVbS4jbcLQJaeQQFml8j4zs9x0HZ5bBEmDxZ8xjTH8yXpM9SDkRvaYXHCIInesm3CE
 R8cGzPtVHaUL+k6oYIekZCgLIWq+D83Z6W0b5OViAndDx0kKJbkCU2HJVhYuHdeh3FbsiZDMWI8
 2QnpMlAkRC8EKQ==;
Message-Instance: m=1; h=sha256: 6XhPdYBO333LCR9HCNfpViHd+bripn4hgcE8mqKQKTs=:
 DV6ZakaNHkg2rT58R7TFLGdoJtVsSIv+jlUCZk3vJCU=, sha512:
 UqzjZqRo5dI2hO/JI8ail/BSTdQRDcG+OqKBYrwhcnZvnf8KrDHTqq9njUog65WWDgntLwN4NID3YlsBuTZ/IQ==:
 w0Aacw8SM5GU35AIdPg1NSv9CGuJ/MK3a9G2x4R/C+khLnCVz4ElHs83r7ZJIe8uPCjvD2sj4lT2JoFEmsD5BA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MNKhs-1xojHo1DwY-00WYOM; Wed, 02
 Dec 2026 19:41:34 +0100
Message-ID: <1d536857-81b4-4fdf-b440-c3800c7c9866@gmx.de>
Date: Wed, 2 Dec 2026 19:41:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261201180917.4109727-1-fiona.klute@gmx.de>
 <c3d2a319-f3a3-448f-a598-d656b0093eb1@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <c3d2a319-f3a3-448f-a598-d656b0093eb1@bubu1.eu>
X-Provags-ID: V03:K1:YUxLcHH9gA+pEsZmGgDVUCxZPeGPG2kVqAIPQWsAmwFWBq75Mv3
 eqYHaZU63mfFv7ql7QMtjm7QClsknAYAQyTFApQA3iAG0JutX4tiZOvzyuOgv8WQKFwc/+T
 w+bomrb/8QeoFmwy5MbMAsf57N7z1rHMaSNuPUZLeKnHBB7ZWgCrNFdQTj9TawSPlLxHX3m
 q6aKVAYk7ByrBnGU6rwWw==
UI-OutboundReport: notjunk:1;M01:P0:/BFY21LFvRc=;ND6HXjSN5QI17BlM0uhQKkEX4iy
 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
 A3CDVyTD43/kg/mNr03Mi/bN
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
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 02.12.26 um 16:58 schrieb Marcus Hoffmann:
> On 12/1/26 19:09, Fiona Klute via buildroot wrote:
>> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
>>
>> The dependency on asn1crypto was removed in 3.0.0, see:
>> https://github.com/tpm2-software/tpm2-pytss/ 
>> commit/91a4fcea50d616bac26a1c9137581c5c2826aea7
>>
>> Fixes: ef347d2bd156e7b6cdd984dd7b3d888cf78f8e5a ("package/python-tpm2- 
>> pytss: bump to version 3.0.0")
>>
>> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
>> ---
> Applied to master, thanks! Unfortunately this package is still a bit of 
> a mess, partly on our side, but mostly upstream.
> 
> * we have select BR2_PACKAGE_PYTHON_PYYAML but that's unused and 
> undeclared since 3.0 as well https://github.com/tpm2-software/tpm2- 
> pytss/commit/66acdbd76abbb666f7d9f80b63dbaca96002eb31
> * we also have select BR2_PACKAGE_PYTHON_PACKAGING. That's also unused, 
> but still declared upstream (at both runtime and build time even: 
> https://github.com/tpm2-software/tpm2-pytss/blob/master/setup.cfg#L32 + 
> L37)
> * upstream then also has a bogus build time dependency on cryptography 
> (in our _DEPENDENCIES list). It's only used at runtime though.
> 
> We could definitely drop the pyyaml select, we could (I think) also drop 
> the packaging select without harm. Getting rid of the build time 
> cryptography dependency would require patching setup.cfg or passing -- 
> skip-dependency-check to the build though.
Good point, I just sent a patch to remove the pyyaml dependency.

"packaging" is declared in setup.cfg, I think removing it would require 
skipping the dependency check as well or an upstream fix, so I've left 
it alone for now.

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
