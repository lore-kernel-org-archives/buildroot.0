Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48011606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 23:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kKkRr9Gc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1ED0D60AEA;
	Tue,  8 Dec 2026 23:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3jlqxKolHsUe; Tue,  8 Dec 2026 23:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B56D60AFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796772656;
	b=lqFKT6VuBi7degnWQAblw/iFod5flQgxSiH9BkQM4WaEYkDMT7LANUgDeZV1/b7c881D
	 cnwzIqVUc++gCBVhPGwJsfvc0TQ67JhMU/Y4blRxGiXaJ20ZZle7HPNYXJkJ24kpsDW87
	 WPb1/k6HhTIEBKkrrgu0sTm3wqg1CbP2ORQnxM1fQaRNvGtnLmZOK3JDlSK94UZFaEz2L
	 ydtf9x1RG+0Lul9ctvxtbZZRx/4a6U3ED41mI3DXP/RdOXLRKUyNVRd9D0aFaVS4BE737
	 cQpHghX1gbsQ8XOqgJMqXfNrouUwcWABB8mIIRdDGX0bEEmeHtXVa/qbt5HeaAzun6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796772656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=pzvVtGctbkRVIIwWlovlzvQQyVao7OLLh7v7258cj4s=;
	b=IKW30qG7IE0zKMK/XXmEMrvhyzyYj5EUc17o+fA4O3YY0RdenpPjQLMZU68RrN5muUkF
	 9fOYVP1y4KA+gY7Gi04P0k6jgrorH7rzFviiOKHRvHOzHowLgrVRslbh6j5vG7kChQ9Xb
	 XZSmWYsid+G84lcJ6KbVQoywhgFT99+BDbQzSH6Aivi5us/xoXMJoyKL4qTd58nrDnnwr
	 fx2PkafPuHnBqvUhoFso2sqh576w+3E6jJVZB9QmC83+IN56fxPpVGKGvdXSZQsg4XEqf
	 34aHubaIrrXStli7OLlafjc9/siBeWqcZ0OoMCVON6ArpLUkbNgXL436pAu//qGleoQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796772656;
	bh=pzvVtGctbkRVIIwWlovlzvQQyVao7OLLh7v7258cj4s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kKkRr9GcYYpRk0+tfphCZ1kLGB9KsTzfehOjAouoD8T9v/93cpwahVcByv4QopPfH
	 wdIRHpPLmXJoonW+Bn3ED4qjyjRbxRkgz9ZMpKY9gfpQRdb7B1nj5wCU1zLbmGoZXs
	 Yw9CwQb1Hm6/LKHWqhjaJa+QlmjiSgJuebwY+6R5lrphrwCKpZkuftUD+OwCXRXSbc
	 39u5xdXgsKqqu3WRj+CNk9VLVJXAp5AY/0vwyTuWGwZMyhAh37CzaEI86ZOM7hPn5i
	 gzLGPOmathtQrOGUcUG1B3UZs9BnGtsTM+SQ+wvGgwn2J8kkCBCjBAlclpD2pVVuJW
	 LYf8v2c+kSAQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B56D60AFB;
	Tue,  8 Dec 2026 23:30:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0676F317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:30:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DF0D7807A3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:30:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZLa0aw4-XBiE for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 23:30:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79EA0806FF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 79EA0806FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:30:52 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 44C042C81D6D;
 Wed, 09 Dec 2026 00:30:50 +0100 (CET)
Message-ID: <542a6b1f-83b8-49dc-b6ba-c74cdd473ca0@bubu1.eu>
Date: Wed, 9 Dec 2026 00:30:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
References: <20261208231227.4141471-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261208231227.4141471-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/python-uvloop: bump to version
 0.24.0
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

On 12/9/26 00:12, Giulio Benetti wrote:
> Release notes:
> https://github.com/MagicStack/uvloop/releases/tag/v0.24.0
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
