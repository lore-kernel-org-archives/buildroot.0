Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1998606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 17:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fSW+bKSz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5E896082C;
	Wed,  2 Dec 2026 17:08:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CcOvJmacwZoq; Wed,  2 Dec 2026 17:08:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D2246606B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796231322;
	b=Iivk6I969ZGoAxUbP4aDjRpZ7ThEZqDuHFF3WbvgByD5nxpR3eKxzxhi9oGRKU1O/B3Z
	 Qf9yKjMj1Kk5QC1hifHIo6FD78R7Cwh0WlQqIlgy8gieKIbZg/lcmn7JWL4ISt+hAVcyf
	 7du2P+dvDQ0tzqu8bQz3ZqqENAyMz1yJy1uaFTbTafjNSRVkTIoIL3CA/KLFuHcz0LSbx
	 tAEJyyQWw2tdsMM9Q/qE1nIlfFMdczVpt4Yui0Z7OATSMQQOTsp75cF7ccVQ4uwD7o8TL
	 A6BqXJMyMyAG/3VSGwbaKhMYWFPw+WaSXZ6x8eOlfbVLp9Vkv+CyDbZJanKN2fpG4bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796231322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=uBgy9zN98PGFm90Fm0f0y7mPKEh0mIn75KE2M6e6VEY=;
	b=eGyRXb6uO9A7EjajE0TTlvN9vpnfIl4kFBuabjIJrBk7KsJdEazgbIpTXFkTwcP4ccRL
	 XxYWMfnvAkULS22FYVe6RYGgy8aW2ItdZyE3gVb4PaZySzAfsmEEbB+zJ+9F79wDI22PF
	 0bcmdMLzKja7ititNqFRinpBG49VOCKJ3m5e6CFcjHCTmVktQiN7I3rsZj1+n9iwGh3U3
	 r3GlNzg4liPbwAnh5m1Srf75Y9SGecPNPJVNDY8yWc5DikZYQ/UkTxafM62ddPe6gZcrK
	 0iJ+yZAHJ/Ze/H2doqTx+9VAPmZK/JTQINxzlD/sE60d0XcZAzvgzQGTavTQaE1U5kQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796231322;
	bh=uBgy9zN98PGFm90Fm0f0y7mPKEh0mIn75KE2M6e6VEY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=fSW+bKSzJkIqlYdw6lGT/sRkZLI2mXpfWXh5kppPeTwUS1kEy8N6WSrUpa3anLMGq
	 VJLdmnBFNiuODkMxi/EmR7flN7IrUQRlEPjb+zyyBGcTuyJpMCDRhzLxf9zCF7U4J5
	 hUjDqzbNHMTkGf8gGPNnTVZB9PUCB0Y6AvC3fiEabDdERFWNLAcS8CWw0hAVkDYjhc
	 jhHLKTaD1/NBsep/B70zwPjwULDU+7pmUMLKxMzZYi8TJhExvX8UcOZkO1JHvRyBI2
	 hqJ8kNLpY9CKI4mR6rtf95yV6gQZmAPUu5wbP9b4UgALZShwwN5uQ40Q/Z/+/Lozyi
	 oLw7ppIRiQdww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2246606B6;
	Wed,  2 Dec 2026 17:08:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E7AE3C0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:08:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CD02400D2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:08:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LexVqa8A-IWJ for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 17:08:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1DC6940012
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1DC6940012
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:08:39 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 3E47B2C84DF0;
 Wed, 02 Dec 2026 18:08:36 +0100 (CET)
Message-ID: <c1e114b3-e767-4da7-8c98-32c44ab02737@bubu1.eu>
Date: Wed, 2 Dec 2026 18:08:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201005425.1554017-1-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201005425.1554017-1-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-charset-normalizer: bump to
 version 3.5.3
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,
I've marked this as changes requested, for two of reasons, see below.

On 12/1/26 01:54, James Hilliard wrote:
> The relaxed setuptools upper bound now includes the version in
> Buildroot, so the build dependency check no longer needs to be
> disabled.
> 
> Select unicodedata, which the detector imports at runtime.

This wasn't introduced by this release as far as I can see. Can you 
split this out as a separate patch (that can be separately backported)?

There is a new problem though:
https://github.com/jawah/charset_normalizer/blob/master/setup.py#L60-L62

This introduces a PGO build step, which doesn't really have a chance of 
working in a cross build. I think it's a no-op on arch mismatch builds 
but would byte on same-arch cross-builds (but different libc or 
something). I've haven't actually tried triggering an error here, but I 
think the only sensible thing is to set CHARSET_NORMALIZER_USE_PGO=0

(Good work by upstream in not even mentioning this in the release notes. 
:-/)

[...]

Best,
Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
