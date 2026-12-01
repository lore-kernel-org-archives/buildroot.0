Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E82B606A338
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aMgjHMi0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54517608DE;
	Tue,  1 Dec 2026 20:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l-ukSH-vyz1K; Tue,  1 Dec 2026 20:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E6A8608A9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796155840;
	b=fk7DYWPVW/vzDPuDZs4VpkalVTmpceXK4gy3Cllu/8LnkdG2c/CCDLJvcV+43HCxX4e5
	 jfkqHIqx0KtkytOpjv8sTTCLKxgkX8MwJCXZ2Nu6o+gBwjDXdV5p4rA1d5nl4kswgVaEp
	 z8mdy16TjuV5PQD3R3jB90oDrXICnFzp4sMbltje01vuGHzCNoEnJACRk0KgVrKh/yC+e
	 6Y5m55uIsm9AwIpkzJ5iesnlC/3Oh+9hvi5o88nUoPaFrF8mT9WEckRTSDUS0xF5olgFX
	 4nJc7s+cquwXdyZWW1UiLJIT05hq5KVNafu8x6ROG+59KaONre5OOEqEVc1xMbkc38A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796155840;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=y3Ko4Kjk9sH3rXez7aGcPSPYc1gVc2h+DPEmEJazfdU=;
	b=kzOPNWjfLoBo0Ou0Xrr8bSSX8/8BDz17aCscM89dlNOw2QZZlvUqqZEB/dUZKi/rL2fN
	 ej7aipk+FkyzihYYY8V1vUPWYauykjxQou4A6KLd0XN9lHF2rR38XVbfeKwAASqY7JsGW
	 zN2mzRPS2T66aaC8rTMB0Oicy3rvCzH2P2rdZRFIYBEuHNebM5XVgTwDkiubk/vSegUfS
	 V4mhWa6XKPdhyD2TavAEEJmaPYQWLjCJ6DcdWJYq4HOIiZmlbguJRxYP1pRDFdHV5PK8R
	 xCecUuzM3PL21AXwfvqq77eTuJzrhNsp++ITr1wRj8/p5BKkM7xDrprUlaHmaDZfUtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796155840;
	bh=y3Ko4Kjk9sH3rXez7aGcPSPYc1gVc2h+DPEmEJazfdU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aMgjHMi0nWUV3bqNQRyRFJ8Ci3SI4Ym+mYkudBFPuCvt5gjB7TMC84Zjpo19WWRzk
	 fTs/mbJo4+YJCND8buC7hLHMTK5X2OiYeJtM9puuAOA3JQbsp/yM6HCcMkkjTVgNeK
	 aqSiyhAoV0CjxLMkYvFIdnI/wFe5Zl6PBGgPptN12hHoElxD9+S9/uawPgcG0ARQZH
	 i4LFphqUmhlDeFhLsKhhQDENa9UnuK1t8BmOA922+6usu3uibs58kc2h4EW0b0Lakf
	 cPCUQzCX0Yso7FQ216f+om9dtAhWOrRPsoDpV10M/S61YE6oiMyyQsCf85eMeEHCdo
	 0FbuoAZ50MThQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E6A8608A9;
	Tue,  1 Dec 2026 20:10:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EBB312E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:10:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB0094016B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r9y9wvWm4v6r for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 20:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B6B2B4008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B6B2B4008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:10:37 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E182B2C85298;
 Tue, 01 Dec 2026 21:10:34 +0100 (CET)
Message-ID: <ef0f7828-4622-4ff2-8866-fe8e483c88af@bubu1.eu>
Date: Tue, 1 Dec 2026 21:10:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>
References: <20261201182921.754592-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261201182921.754592-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/1] package/libopenssl: security bump
 version to 3.5.10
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

On 12/1/26 19:29, Bernd Kuhls wrote:
> https://github.com/openssl/openssl/releases/tag/openssl-3.5.10
> 
> This release incorporates the following bug fixes and mitigations:
> 
> Fixed out-of-bounds read in TLS 1.3 key-share processing with Suite B flag.
> (CVE-2026-35190)
> 
> Fixed unbounded out-of-order fragment reassembly in QUIC streams.
> (CVE-2026-84785)
> 
> Fixed possible NULL dereference in non-SMTP DANE clients.
> (CVE-2026-84786)
> 
> Fixed use of uninitialized stack data in QUIC automated peer detection.
> (CVE-2026-88822)
> 
> Fixed AES-GCM-SIV AAD forgery after a zero-length incremental AAD update.
> (CVE-2026-88823)
> 
> Fixed use-after-free on retransmitted QUIC CRYPTO frames.
> (CVE-2026-95691)
> 
> Fixed out-of-bounds read and incorrect IV length handling in AES-GCM-SIV.
> (CVE-2026-95692)
> 
> Fixed use-after-free in PEM_X509_INFO_read_bio_ex() on stack append
> failure.
> (CVE-2026-107493)
> 
> Fixed unbounded QUIC RETIRE_CONNECTION_ID frame sending queue.
> (CVE-2026-107494)
> 
> Fixed infinite loop in CMS_encrypt() with an EC group order of 1.
> (CVE-2026-107496)
> 
> Fixed AES-SIV silently ignoring Additional Authenticated Data supplied
> after plaintext.
> (CVE-2026-120666)
> 
> Fixed relative CRL distribution point names rebuilt per CRL in X.509
> verification.
> (CVE-2026-121482)
> 
> Fixed unbounded memory retention in QUIC server for rejected streams.
> (CVE-2026-124709)
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
