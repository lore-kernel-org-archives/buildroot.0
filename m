Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D76606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A+JV/HfG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FCB640744;
	Sun, 13 Dec 2026 21:27:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMS5o8ixBeke; Sun, 13 Dec 2026 21:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4012740721
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197227;
	b=d/IVUnmkIocJHAIUsKjyX6WqobmIjdNWk8Ho76Cs6BxryrDEs6xc6IVOAxt9hifHxfjZ
	 voaTb5vaqgQnmPi8qpesaXDeZht3EmUPYpuyTEmlGW3254qngBuXaiNiVpAbC4aRU7ZuJ
	 5QpEAlZM01/5Q3D7HajIqXXYSrcFhfw5yhnT3fcS6WNgSLPxBjesBE0lYHfNkDoSKly+r
	 tydNoVZPCKyZEhCX0u4JWEBczFOPrKviRllmVSVdxvK5XzCwh2JwTD73FYEvZqZHVn88Z
	 scIH4VV5NOll5m9VfyUm1QwXyodhVaqaMs22XNIQdH8SK1fSP+Jx9JVppJVve3rd0Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=VnOc6D/bkh+uF8JRS5RWgbkhzVI3dQAfIoutqqb39gpFAx3kbHH48k+E7OMPY2i8d29e
	 B4gN7kCxkfICtO2k+KOwOhp86CCnQ6h4+t3gSnt2fQhOIBnNnhOstUJ3Gh+4xqFv4hm5H
	 DvuAKdK6vp0KAOFQjym7tP15LHoAHVPerY7ZFql7mzftGdXtZWm2mZ9JXNi3DehZa4x0Y
	 2umvdaFK+pRgk8K5M34/utsJW5rAMM/D+W08wiYz0jSyD6ZaZXnnq5C33cP9VPu7orgiu
	 dn0Yfqiumu44sEudtEP4SayEKbJdxtHTQNqK6G6yMmkVD5RPvk0ZRGQGbYAccOxctWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197227;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=A+JV/HfGjQ12Zj6UU71KnrAd5UYIs090Cci5jy77HL8gPA/itHp0HNLkqC7gkudYM
	 de57AUBjeuMcQ/765tqWtULZXbelxVfPeqWFuZ37kIjPAgNGNGbSTsG/N9m13ug014
	 0TI4bNbxN+eE5hme+cuD7cQgF+9Pb3vc3AcJyN9/3ECTqIc/u7yIVJyNdqvMXi+2Kf
	 bnv7dZwnPmk0XjkLc/ocdg1t6Y7xExK+ushbIIQ8EfHY2DsXWmTu1IS/M81xOGuAzb
	 pAvhzk3Hn7RRTof5mo9NuEom8idj5nCvnPcHHIwgs6O5jV+a4c+4mk63Rg/EhonY3S
	 rcl2C8ccLUnUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4012740721;
	Sun, 13 Dec 2026 21:27:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CA7C8F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4E674400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3wZ1orWzOlhx for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E1C140087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E1C140087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:05 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id BE976B00548;
 Sun, 13 Dec 2026 22:27:01 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:27:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:27:01 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-27-james.hilliard1@gmail.com>
References: <20261210223840.3536640-27-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <b4233b0e962082e3e3839fff69080b23@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-pyspnego: bump to version
 0.13.0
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
