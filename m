Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BF2606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PoZlVgqV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C73526088B;
	Tue,  8 Dec 2026 16:20:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f5McbN72paxu; Tue,  8 Dec 2026 16:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 017FC605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796746819;
	b=NK5Ef7WuW1XgrBiISMKTmi9AU+2kjQzS/WP1wqLcw5G63akRo/yYQj0K5Vjrl+nVmsKX
	 PPKf0HgOw7b9MilZD/LWGqVc2xjA5KKGSuFXMywsLqko6jL3jvxQ7cKZBEdXfD7zxJ2B0
	 fCrrZ/8/Xgo/QUj4w50M7HRSRzyA3oDJuaDeuFSqClguYQSZVafnRpjczwuBhTqgkpun+
	 oWsSXYh7bCXNVN0OutSfZum6JBFCdNo5D19nd3RiAbJjT10RXTz+63myVC8kkTILj8hcu
	 lMRHHvNhr0IfaHAeY7KvxnSXdEXbY4U7zkbzxzcBQ//sRVuOdiocl1yKxhm2Wk6jqFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796746819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6pu7w+Nh7dHCY4FGssPdXjIY0hy5wwpfiGSxTPzkNBI=;
	b=gwCCty+pGtCmzQdkne6JfCMX4xQzpvKbofNLTRnnJ3Wdebh7lHo7Z4U/mtPSRy4YCtmO
	 srKRBAV1F3WOpqa15MSmTQ/jl6JYGBQw8awKxItdBb6hGKu1tV7B3mgAS7ucFis3QfDxu
	 vL/3F+3T8TmnQlwLPNP+P1Lx/kSmolmHB+5FGnIk0/4XYiEf7Yu7HkEArxo88013+ipbP
	 9TlFKc6jOrVfHF/ERtp/eb6EDEj8avez1AeBs7mnR0NSJbntER4joBG0sQkX2IHTM131A
	 SQu3WYOn6PvL8dcx3hmWI1+sqIpacxjNJ4mLDt4NlDmhg8QRCT5CjPSPGePI9EMIEzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796746819;
	bh=6pu7w+Nh7dHCY4FGssPdXjIY0hy5wwpfiGSxTPzkNBI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PoZlVgqVXkl9dXPlezRziCs+M3lxcqMir+J3lyQlL8rxrygsBRyXTR/VL1A24vMPb
	 Mhe37l5YWsyno8umr8o+iFMeGVyIhx62CgXa+Ld6wnfaJw5+CgdIySgrawVT8EFH+h
	 N5yiFmR0kRmDrsL0YgfatFx3xHVClWU0CC/d74a5c6emQFUbqjbaHojFKK4vzXxYEh
	 LRfw4A0hp0+MHzop2kxcuq5jHdLwONuLJxC8r4iImbfQ8aI8jGMvw4Y99oukCgbOEh
	 N+zQRCIaKwYxaqJk6+asHF77GMsAQBH7qhv10B9DocqUZ5/wznu4FwCc0JVN3daE/K
	 cHYYwtuCatZ/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 017FC605EF;
	Tue,  8 Dec 2026 16:20:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3A0325C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C980380DF8
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 50MDqtESzP-N for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 16:20:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB84E80D2D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AB84E80D2D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:20:15 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 1F4512C84AD9;
 Tue, 08 Dec 2026 17:20:13 +0100 (CET)
Message-ID: <9fbf3ff9-3b70-4ea9-a421-64ffb6a6e244@bubu1.eu>
Date: Tue, 8 Dec 2026 17:20:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Thomas Devoogdt <thomas@devoogdt.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 "Claude Opus 5.5" <noreply@anthropic.com>
References: <20261125101706.12032-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261125101706.12032-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH v2] package/librdkafka: fix build with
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 11:17, Giulio Benetti wrote:
> librdkafka doesn't support LibreSSL, since it uses OpenSSL functions that
> LibreSSL doesn't provide, so the build fails with:
> 
> src/rdrand.c:81:23: error: implicit declaration of function 'RAND_priv_bytes'; did you mean 'RAND_pseudo_bytes'? [-Wimplicit-function-declaration]
> src/rdkafka_ssl.c:1269:9: error: implicit declaration of function 'SSL_certs_clear' [-Wimplicit-function-declaration]
> src/rdkafka_ssl.c:1679:21: error: implicit declaration of function 'SSL_CTX_use_cert_and_key'; did you mean 'SSL_CTX_use_certificate'? [-Wimplicit-function-declaration]
> src/rdkafka_ssl.c:1773:9: error: implicit declaration of function 'SSL_CTX_set_cert_cb'; did you mean 'SSL_CTX_set_verify'? [-Wimplicit-function-declaration]
> 
> So let's enable SSL support only when BR2_PACKAGE_LIBOPENSSL is selected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/fb7/ 
> fb71058572ec270c46ff5de542c186c73bc06ceb/
> 
> Fixes: 390d60ac667ca9c8464f1770d68a93625f5d4c64 ("package/librdkafka: new package")
> Co-Authored-By: Claude Opus 5.5<noreply@anthropic.com>
> Signed-off-by: Giulio Benetti<giulio.benetti@benettiengineering.com>
> ---

Applied to master after rewording the commit title to not imply that 
this adds support to build with libressl, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
