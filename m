Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD79606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m8CuF9m8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE02C6069F;
	Sun,  6 Dec 2026 15:55:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4tO3tYu0HV68; Sun,  6 Dec 2026 15:55:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA27C605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796572536;
	b=KMvjrz2NHEdfmPbx+g7tgLtPmhrhvbhFUjIZmucmuZqNrx5PXCYUP0WEMA8QzBEbDvXQ
	 UQkXoVNTZV6fqIHGD8k+fh0FTKyituDgGqifIihOL7ENXhHqoqecjoUCNq369B0oKCRG2
	 lSYRDVv22DhqLgk6JfcP5GC7R/driyTZI2WfkAKl6iIrLQzIkHiNuvjej0i3NEHh4dR+c
	 UqtLjmfNTf1hFgho7/Js1XCNbEuhIuZLxax178hAsHjeqDvR4fu+ZogjTmPRI2IDlTk1+
	 HJVPy8+TZytOuYIGaUaA3sdI2agH31Ea0WONJ5RG1P5IZK7rt5QlMYDGk7dX7J31hiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796572536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=QbVt9O9bjz58ISNafGEY5fgbWvv+mAOpgJSv4WaYCrM=;
	b=FvQpkzkevQas+7fMR84fimrE4tP8QrBQ0lN/ZgfiBcb/e0PGT7MzmZZmtR5Aln1MVJKQ
	 Rua1KHxuyrrJbLZUQw2yQQcEz4t4LkLZ02oBvKlNdxzmwk0uzLe7zCeSxYiSrDhRwjIaW
	 siyd3dkOqNXLuw2GK+eQCAf0IrwMdOYao7m1BmNoYMoztDAem2p3s228pRoNSdppEQByk
	 USSy4L0TRt7SjkFpDKI+DUogLaGIDSOYA2VoZmwlqdqhHa/sQ0F77oMQXlmFxFQQ9NsCx
	 rItzE6BlMTaz43/UyKvtFpbnO3GsKqyCLP5MMl/4VfZxgzqsAx3MR9EO/gzvtKWWkJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796572536;
	bh=QbVt9O9bjz58ISNafGEY5fgbWvv+mAOpgJSv4WaYCrM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=m8CuF9m80E7mQM5ZcUOPTuziS4jkN1/bqx7xg3/iFZqyIzn6nCUkWe7MEydwNc5Li
	 smuIiGawsNYwPwMSoxZqA5OvlC77egsCYYD5DHz2bczrf4HS0IN8Nl2fSkWnXTFv4N
	 e1XqqbMdM8lDuhI1D2NKklXM7mzNB2w18LnaFR9wZxsZ+o+b2rCeuQmPiCvZcqhrRg
	 B9ROffTifk5P5BxwuAp1mRY/+ibgbkJ4HfqjUx7k9lg/TfR2jpJh8M63tsxkkiNXHb
	 oSR4kGfFChw7h0FSwfOu4sVOxtsG3zudfzO4Vyo8pcjDsTQ91ayltg1MfP5gwPD4+E
	 u4JaRngHeCFfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA27C605FD;
	Sun,  6 Dec 2026 15:55:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CD2236A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:55:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A927605FD
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:55:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWpoXu285tnP for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBB26605E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EBB26605E5
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:55:33 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C4F0E2C85333;
 Sun, 06 Dec 2026 16:55:31 +0100 (CET)
Message-ID: <c1c98a10-7a3d-4d6a-b7c6-317f3c3bc805@bubu1.eu>
Date: Sun, 6 Dec 2026 16:55:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: Eugene Tarassov <eugene@largest.net>, Norbert Lange
 <nolange79@gmail.com>, Giulio Benetti <giulio.benetti@benettiengineering.com>
References: <20260222105630.549807-1-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20260222105630.549807-1-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 1/3] package/tcf-agent: rename patch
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

Hi Bernd, Giulio,

On 2/22/26 11:56, Bernd Kuhls wrote:
> Buildroot commit 408352207c18084c331b23aa739cde98cd52d000 added
> 0001-fix-uClibc-ng-compile.patch while another patch numbered 0001
> already existed.
> Rename the patch former for proper numbering of patches.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
This fell through the cracks during the patchwork migration. It was 
marked as superseeded in the old patchwork. Possibly because a newer 
patch that bumped to 1.11.0 existed at the time but was later marked as 
"changes requested" by Thomas.

Anyway, now that I've dug this out:
Series applied to master, thanks!

(Updating the package is still outstanding, if somebody wants to take that?)

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
