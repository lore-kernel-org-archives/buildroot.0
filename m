Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7708606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fumejb6j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QsLps05s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A535560A9A;
	Wed, 23 Dec 2026 08:54:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYo0Iz7xsiPN; Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57D2A60A86
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016061;
	b=Xz+T/S/yHDhaAS0Biw2rdjnyCMM5XGH8hdRqbz2zWLs2xoN8wiFImovThC+L6gzC8lXD
	 8oFikRg60gDvW6v7z9HQMhVx3uHV6kSyMKVfgEKEGmnyMXmveuXutMdroJ0MzdGRDeG2Z
	 TOmj7n1sc/tQ/36ZrS14TL4EsuE1u/hlW6rGiXRROF2DndwBrgts4ZMlVL/msqlxew2mi
	 WwnDkY6WvfLu+Wzyj/WG3fGzJSzWca+2xw2McS1wI07mAecr6pQIT1aA5usAmoyjD2/ZL
	 aHz1ZCFIA89IjqJoXsOMBZzGppn+Ga9L9IRcT36OCz+v3Q4xq9ry9DOW0EvMd3jrhFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FzzDfei0/fjah//l9j7KVXQ02dH6BPiFp3NY7I67dic=;
	b=N+N9rGYy3KwHwl/d9yBWvs2yxWD2oqaSfdhLMwlysUqtaH4hgM7Hz05Wp0XZg+NnQNl2
	 ppZYoZGXYMM9BJzPAhHMuK5hv9qRDBQjYSN5RZryhaGPeJjoGOtSVB9+A9cYhIoHrMF4N
	 YAVttUPccH39POcdsMM2KwpEfr1mIGhKIbhHHZ46y+R90Tg1t5scmOB2cxdzB4xoceLYL
	 FZY6KPAaTR2SiDUEmwhrYbnO90G4rcvxnInNBeLw9kJCPkgKNAw8FZs2wlMI0bt4+V1Df
	 Lcmakb+QprEuLtj60VjoKrIi8HUbFMvzzeDnC++3+b5IevblEzwLCbeKhHkV5VdNs4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016061;
	bh=FzzDfei0/fjah//l9j7KVXQ02dH6BPiFp3NY7I67dic=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fumejb6j7EOgm8BKfLqqZ3Kw2suJHK3VDEcw/rzZXl8smRFSpeBSXg+L6AQCrYmjr
	 7sYlrBJwbKpoDV/CLuz/8vF4/OE1Jz9JUsjP6+/lFzukuSLkWTYwIkBOnedZ9VK6LT
	 MwoUUM2s3FjAa4qR91nKsDdMVW46wTOx3zAPwrH1fC2bXFqd3vOodGyiChRPoGHgWm
	 oF1Gcml441oQOCSmQ/Cl+CimcNSIiT2W6PdTcxq3Ls0XyHIi/d7JH+xwgjX9sT1SJq
	 5EiZbqEB096h3HXxZMtF+HAA0kb+4Eial5QUBNQRm9I6jt4td2sKXA24YPuytKYR+n
	 H1X45SgZtaeQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57D2A60A86;
	Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A2E7E22B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8765B40AFB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sTFa0-YH4Lus for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9278B40AF0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QsLps05s
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9278B40AF0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6zx4W0J6VShgI70xh7iW; Wed, 23 Dec 2026 09:54:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016058; bh=q75yCK7W/QGeiMYVBuj60w09fKOMeWdBs5RQ8XcuB54=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QsLps05sAO/67K5qHnQqFRkX7NS9pVXoW4o3RYWB3lvPEzdf4Z3mpJeP9MNOW68Jp
 xvFwWwd/AH9UVStJDchib2f262mmrLY/htmcn3MbMQ3AzH4t/Zw1V2S4YM4a4ueUEQ
 3+xn4Aze6lEEH+FZ7JvmyySrLAM0vgNCJQ86Y8g5DbSf3fEmtluDSrI6g5G+Tp6Vtg
 oovUgwTMqZlSHrTccy+wzmzZSf8wut9wO6fd7JrWS5HRDmRrSrLzIpIKiZQU8oh9bf
 ZqCg/8R2G52QKZ6VLf1loY+IEWkW/EKttSJ53mnex135tAFjc2jJkfXO/4BV1QVG8k
 UxDmjaJbsqpMA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:17 +0100
Message-ID: <179801602128.3730859.2750265568314462884@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172052.2721-1-frcomdev@gmail.com>
References: <20260428172052.2721-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDcoIsw4nYrxuWYJcdmuf/VTPsZ0MlTwMaBw17mcoBYyB4J7aCs6gVbflfqB/m6hwb7fPYMaxMsrM3FjzGDZ+h4Wi+5Gx/ISKrCleBFG+BVJezJ5sucG
 qvfEFtTGJkX9cs+dqmc2bM03bihh2PNqkpiXdFAOINit4N9n6lCm1QPX5YpEnhFZdVikd6SxzstEmD/OuphlnbT73alWMQ8G9Sj/24203lCyFP2HNUMa0LuK
 j98YpF1f2mxVq8yFiaiPWw==
Subject: Re: [Buildroot] [PATCH 08/13] package/python-opencanary: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> +	select BR2_PACKAGE_PYTHON_BCRYPT
> +	select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY

I enabled this package on SPARC and got unmet direct dependencies for
bcrypt, cryptography, pyOpenSSL and service-identity. Please propagate
BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS and check the remaining
selects.

> +	select BR2_PACKAGE_PYTHON_FPDF2   # voir note ci-dessous
> +	select BR2_PACKAGE_PYTHON_HPFEEDS

The 0.9.7 metadata pins fpdf==1.7.2, hpfeeds==3.0.0 and PyPDF2==1.26.0.
This series provides fpdf2 2.8.7, hpfeeds 3.1.0 and PyPDF2 3.0.1. Please
document how those substitutions were tested and remove the dangling
French comment.

> +PYTHON_OPENCANARY_LICENSE = BSD-2-Clause

The LICENSE file in the tarball has a third clause prohibiting
endorsement. Please use BSD-3-Clause.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
