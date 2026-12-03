Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F8C606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 20:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z6RNibnr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 484B260E04;
	Thu,  3 Dec 2026 20:01:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id leapFvHWFQCb; Thu,  3 Dec 2026 20:01:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0849D60ED7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796328076;
	b=aLfMPz7WHbvL1YiI3/3X2zrS9AzCJTJRXlbQmQDIfYktjIOkjZ8XqSE4d2hBGNApdInx
	 0wSDxHQR5koqnr5/k47ZLTz55+mYZMZH1Rqq4p2t7rX4EoiBPtWIIFf9dvZSXd5OKF96U
	 kaYK57uEm1o0EgtgaHoVKGLSZC0uxFgIY+UHB4PSJDm/EHWFQ7+y6s7FgRJcW0t1Ckwgs
	 7My1wbAYuQhub4hWG6ok6YWdYgZvA2mVLvGUlHX69oG6xe8hEw9ar8lKnwcyN2PQeku5S
	 liE/ZYC+53ml/W6XspCqwzpZ5C1vejA83tEUCe6SJk14viCwqzbyxyfhpKVF7uSalSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796328076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ASLJywaD14AZw30UpQhag8gqSl+J1VMp71CAmqISfDM=;
	b=dUSReBBYupBBR/pOV40S13Sk747pAgoZho3jYV5CXct3SquvvFc953+Hygt4+45U9urO
	 KJv22Jg5+hn5w9HMJgx9h41VN2zh+yp1E9aiZw8U6O9iTdRVuSUuM4hZpp4XCORh7ly5U
	 FzQ8sryhwnOmhTkik1P/DzoFjgXPN1H4F47d2X7K4HU2qPAWSXlRXR6RZsJOJKPjZBDwJ
	 jkLPAW4WWbMV8AX30h+3zokElubfGeBfeHRJ0/+pdRInvg05glKodguh3FAs4O+gQu4pJ
	 xsNXRKibqvQrqDshf8sjGt9QQqTu2GfEokGuLaCHWNmI4/FvgbrMdZ7jwzuTI/nzWLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796328076;
	bh=ASLJywaD14AZw30UpQhag8gqSl+J1VMp71CAmqISfDM=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Z6RNibnrgl7t6+py+m329zK+j4tANK3aB+Tcn9XWW84lnpK+HZ55yp8+iTyhLveVd
	 w+GMfr+q3/oB554qFi1xufEgbLjQcqMm2txoPHhxs4jsJhndea6rArB8DCWdxaa0fP
	 9Tly9krwuMAmR0dN/Puco/1XVvNyDwjzjqeTqojT/IFhGpEOj2K9WOXqrmgE5Fh4II
	 qWjw9/3KrtL2D4wiO7HkY1S9NVeKgiR4QbCdNNzBswRjDt3ukelEYsAvZi9W96kNUh
	 d7v0E2OG2+MX0uEJMA+/TK+h9hvTEZSURin5EMat0IAMaMA3sW8aQ7QDUNkPjfHdyR
	 qtmdP5DIv/2Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0849D60ED7;
	Thu,  3 Dec 2026 20:01:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 918B09D4
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:01:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7640C400BA
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:01:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEEaRm-Pnznh for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 20:01:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D8D9400E4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D8D9400E4
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:01:11 +0000 (UTC)
Received: from [10.42.0.16] (ip-109-41-112-93.web.vodafone.de [109.41.112.93])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 896BC2C81C00;
 Thu, 03 Dec 2026 21:01:06 +0100 (CET)
Message-ID: <4651743c-6aa7-463b-a9e5-763184140608@bubu1.eu>
Date: Thu, 3 Dec 2026 21:01:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261203051641.2638676-1-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261203051641.2638676-1-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH v2 1/2] package/python-charset-normalizer:
 add missing unicodedata dependency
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

On 12/3/26 06:16, James Hilliard wrote:
> charset_normalizer.utils imports unicodedata at runtime. Select the
> module so that importing charset_normalizer also works when it would
> otherwise be disabled in the target Python interpreter.
> 
> Fixes: 88a8565de08c ("package/python-charset-normalizer: new package")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
