Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5B0606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FuDZONtA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 946A980E1F;
	Tue,  8 Dec 2026 15:21:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FdP10lH2o2sa; Tue,  8 Dec 2026 15:21:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B955480E03
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743261;
	b=nc5ZwxWvQzcNyL6troepjpk4mTRp8SQW3xcoWORMnD8d6K+KM+pqmy0wyzxgZIMAmbvP
	 AOHK+7oCwwhMgwjXf6cuhPIj4Okxs98CQmP/+/bCeNFbVRPiC7wEV4HtfpHvQZxAM5qkz
	 EEZ8+R75OEm9WJXl1N3rRwXglnd/85WdJlArbeDxKRoFTedlQbMzILckLNgDnAQ2LlIR1
	 ik4fMckPHZiDiBcLY6U2C/WjsG9NpRR/xQRtzlt3Ffi6Y8ZScXI62Oo3wdHrWnwTQgY20
	 CB31WtxFN+4nzmjhCOPXKWV08AF2Vho99jZYKK4VTtBCtk4rzk0k3xp6HJNBIPYuN6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=W9c/vDHGo4gI34lqJpvJ7gqE4YjGQo7bUxIkSqT5TCs=;
	b=dumPFdNBr3m5v1xBk1sdv/wV/HsxNByHpsfZmpVqGP7NcTLws9n9kAFEoShLgD6Avzm2
	 +G/gJ4qCAhoTS7R2dh8GttiaG7ghIOiorNJlhNjLSeqsLvMGawnBwmnP0vn/JHnohu5em
	 QlmWVvZa4vVIdUTTdzL4s9UWnaHsZMRkSXhwvWWY0YxUP2nDdhX9WTlFv14olJw654tw5
	 M+QvQOINA2HJI4vH6zTIl7beGCEDb2s2QA4BZ+jagVyHhsAyWAOW1F/e5OITP5a24zSGn
	 poVJhrIEbteBG61lbjr826r2M3eh+BA4IM377EfByv3pj3km6NCv+jEYJv0ZXyHHDpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796743261;
	bh=W9c/vDHGo4gI34lqJpvJ7gqE4YjGQo7bUxIkSqT5TCs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=FuDZONtAHAu4UuHXlMEF6IJWTMbF8qdh1mzs1HmCcGvKgdw0LtlPfiMyI3E04PwFH
	 dXQvrD+U9MENJpwZaaEI7pAp2PfoAVQBRiY9IIbHTFtGcbzxMExebm1U63JRtuQt7X
	 JowgLjlmu1ay7oCO4sDsRUJJvTGwwjZEvIBmhEKoyCKEOpCAuPi5TwKQEzVsuOxJs4
	 Yb5CwrJ6qagMU4Gc6xrFHs7ArGeuYw3+Yi8yp6BvmsuOS3rH2l01NxqnvM0PulRCLQ
	 rn5bgdMa7g48JaMgHZeYTUbVpZZL3lQvEKCEq4IiwOzIFigNaRWuRkpZWCpIUNopSO
	 1sT61DSFDYTDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B955480E03;
	Tue,  8 Dec 2026 15:21:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91349325
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:21:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 778A940565
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:21:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JP-mqjhsJ7we for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 15:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91809405B2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91809405B2
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:20:58 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D4FB42C825C8;
 Tue, 08 Dec 2026 16:20:56 +0100 (CET)
Message-ID: <0df202cd-0521-4496-8aca-427f0abe78a8@bubu1.eu>
Date: Tue, 8 Dec 2026 16:20:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261127190032.1405754-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261127190032.1405754-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH v2 1/1] package/dovecot: fix build with
 LibreSSL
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

On 11/27/26 20:00, Bernd Kuhls wrote:
> Buildroot commit 894cbeddafddf9322411fcb5257861c1d0df3ea7 bumped the
> package from 2.3.21.1 to 2.4.5. This bump includes upstream commit
> https://github.com/dovecot/core/ 
> commit/0fa4382844bccb599b651aeb36fed6dfe1870568
> first released in version 2.4.0 that causes build errors with LibreSSL:
> 
> test-crypto.c: In function 'test_sign_verify_ed448':
> test-crypto.c:2021:64: error: 'SN_ED448' undeclared (first use in this
>   function); did you mean 'SN_Ed448'?
> 
> To fix the problem we backport an upstream commit.
> 
> Fixes:
> https://autobuild.buildroot.net/ 
> results/551/55174cea9d743d277d044a8703be5edaf5afa0de/
> 
> Fixes: 894cbeddafddf9322411fcb5257861c1d0df3ea7
> 
> Signed-off-by: Bernd Kuhls<bernd@kuhls.net>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
