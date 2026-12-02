Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9676D606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 15:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jNVRcYfc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 694A8605CC;
	Wed,  2 Dec 2026 15:09:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r-0Xiax5zKuA; Wed,  2 Dec 2026 15:09:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20C2C60642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796224148;
	b=lFshVWsFSo0etbeowOFwJo4YD9LbeS68+8vfM9VE0x6RVUGo2UzxawQiaZqnC4BRmTq4
	 lh9VZhwqzxfhB/7crib0LpR7Fu45i1GIpGzSqsLS82e7WtzZvyLrDeSUhBH/877RJeE9S
	 kyrQh0zBrkS8amW3XLdZN/xgkbV77uF+nPfQW6zHWMny/boFkq1l1GpBdkDqg424mFuqG
	 vBQKx/l5RFsxbpWw9Usi0lujniINDQ+BTzTuANv0D2LqjjkUA79/NOHnoSwISUwEq+Bsn
	 SppGR6ApV+K4+8rcmOZL8aqzXSKjwuN/7RSQciQVAxN/acDRDyrPtkRBF82bvOcY2uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=hq3P6Gp3jg8kGRDKlV6/Cnrtt/EMjYO/jh6I+ogQEqc=;
	b=bcYYo/R1P40jPZQfMD2xbkGSi/qo5n/DRVJ+S9Z0YXML0aUKduMyJoR5dyrX8517SSJg
	 Bha9XW/SwaEGemcsP7hcpFqJK/iQIDtSdHHBI16dlMUkY5dzfU8jtdwPQHpXqAFGuL+hz
	 laH2clhWtITVql9WYAoBClW6hgv1EMQOGfTp/w2+7R1JMOSPhp6NIW0vifJVBfYMkVqLN
	 kj0bSND8yB/L5LCn2EbW1eYqeaE+J6jJv3GEtIBnV3c0j9KFHrrX/GVCwXNSxApzB+Kr5
	 zWM+9RgDG8XFll6iWrRc7zho/8mu1Q4xNKrmjfArwsggqbQnjNnSE8i77dfr5iX7Blg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796224148;
	bh=hq3P6Gp3jg8kGRDKlV6/Cnrtt/EMjYO/jh6I+ogQEqc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jNVRcYfc91S47BoPfotOxc2EqvCQmoToiLFRP3v8ViMeJjBruDleGhNKDrRm6yAX6
	 40bEqy7w/Hq8R5nTKKRNnCMT/KMITNZqXQCIPHLY4QPmRYpD7KzkbW5D6Kn/KHCaim
	 nmnqMaaZSlqanRGdec34dmwWRpPoQUuEao1Jvu0ZNAAlnUje4QuXExRBi59Y1U2xXB
	 iuIxrPLF9JjT1bmijN/HhLaPD0aQVjiDrOZEqhJjA2Vso6VOMWWiFS1dJXgPheitgC
	 Idp7OzbmD8CJH4jcuFzktcd7wV6Oz50M3lUqN7FFbQMY0kg0BhlXalGIi5i9vnuu7j
	 K/KXJFhL18GUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20C2C60642;
	Wed,  2 Dec 2026 15:09:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C10763D9
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:09:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6FE140781
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:09:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZK0z0ZhieCC7 for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 15:09:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7CB1240676
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7CB1240676
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:09:02 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 9F2F22C84DC0;
 Wed, 02 Dec 2026 16:09:00 +0100 (CET)
Message-ID: <31531d10-fae3-494d-a92d-b3497f7f22f6@bubu1.eu>
Date: Wed, 2 Dec 2026 16:08:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: Geoffrey Ragot <geoffreyragot@gmail.com>
References: <20261201020116.1873731-41-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201020116.1873731-41-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-pyyaml: bump to version 6.0.4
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:00, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Pushed to master as a security bump. (Fixes a DOS 
https://github.com/yaml/pyyaml/pull/937)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
