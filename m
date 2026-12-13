Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B36606A688
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z1JzLm0/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CEED40627;
	Sun, 13 Dec 2026 21:34:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJJ9UBqzolxU; Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C59564053A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197669;
	b=TPL9Yf+d1usmNmkh8YME14aJOgZ7rscNR3Kv7PGG80u/WnQLNFeDVA4n/2NhZaJKZXrs
	 LWyq/SWmLKSK+RJOAhJSqzCtCUHUM7B2dHslekI0lpv6B03ETEbhzFAoE0UxH8zyIOitj
	 cBLx4+S4jajWEAkZep8uiSUd1jqqD13Sr0Lkdkh9bP2GAijx+MpfFMRXKmmc+t4Mhimbe
	 ArLn/tUheBDWs110rKGFkmd0AJ5i4WDCDe3McUmDwI2X+wNxOrzLEs/5yGGfR+QaKYF7U
	 iiGUrak+Qzb6gsX5h06YTXpsaUixnxrZSW30q1yyncV0aZChkOnS3qK82UslCzprizg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=RXjm91TEgc1inNTdUHOPJ2Gg/A6IRnFWrRvbEEKQJcTp34CJ7anZZsHd4CEJ4SYAXzsw
	 DkoAMlqNP/r0K3tKvaRCyXD59R7daPb4IWj2pwOVZRPAGtUmGFOChAylb9X/iYkXjxk/o
	 Rfm29p0hXvDQsiYUmaKTC1CgFZn131693utWBuLbjzx7oFrZLVGhY5W0TRTrrWgQeb1z/
	 eW+eiVk1lhA7uotWJfvB4/u49MwbgA7C8TX35FwjhRBf7tKYghlBJJgE+zXm/6dE1h27p
	 Hhlppfa4KKfRSQ4EgxWKgM5jFq7K2ApHRBam+hbLm/zb+TBuDVtS+FcoIk4zy/DwnIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197669;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Z1JzLm0/Siinow2xqM2wjVgC0PRBm1pdcXRbYwf07hLYWvnvhJTPLhFePLGAAXlhB
	 +uMU57hrJ0L1QWfhCr/Tga9tc2wPJQLONorvubLHyHnJKz9nwpoaEXHc2DXvcnQqSb
	 6BAROg3P1HIBhGcE1BW/uR3dx16I4Pn+s7wU82dUzWVyA6HVsUPG1lC2XEArVC6RHL
	 SKM8/AMd1GSjXQJuALeyinkhl+xmgiVmfNQ/C+dHRQ7XC3NDFjrr6fdZ71hUKA672a
	 /q4YF/E68Joiyr5qYoeXA3QOBY+BhZ4UTJsiTEaCG9QrUZV1P3fKVDU15nE3yJ7Kpg
	 YoYZ9qMVmLovg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C59564053A;
	Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 006DAF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5D4680E1D
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f8FMao9WDTGI for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3785280DC7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3785280DC7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:27 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 29873B0053E;
 Sun, 13 Dec 2026 22:34:25 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:34:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:34:25 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-39-james.hilliard1@gmail.com>
References: <20261210223840.3536640-39-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4653d16d7e1453737355b6a2d17dc836@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-types-psutil: bump to
 version 7.2.2.20261206
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
