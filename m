Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1339606A688
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 10:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CBuBLf+G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6681960639;
	Thu, 31 Dec 2026 10:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iMdi6Z7BP6Zn; Thu, 31 Dec 2026 10:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9AA0C60663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798713813;
	b=OEi14uNPegENWU2maiGCsYbt+/FX1kqsp2eZ2oTUWM60BjyHfqrASuu+KY2IphIY8s6K
	 L0eHvOVcsSfPl5uh91BroiIUbm252cVzQBWIrY6i6cqO5O81ipBLHEbKXvDXWZuJ8kQY4
	 Rc/8pAjLLWkK3vq+ZdN1URMqMCRGIvBy8VkxKPJqkoE6fMzzbkiHwZFJNBqdv1kFZqh+R
	 54Ru6/QPNQskbe5xip/eIt0BGiECmdCAcCOsisN47OGihb+3u8v4JRLVrnzmEE5uE0Lo5
	 2hxjniNy+1/+uKmOx1/Z5MYpojlkBgEqJKEqlCSkqM9aqn/T01LeSypbPqhermzMt1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798713813;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Q1x9AlLqvh/tkrV33M70XQRSIGmtiLQDODjTgXVBN0w=;
	b=aXCALue/0Z91lKFHIO27rYSB0YEycNkZGcoCJL7t82cjSkINOAV9EDAjFp17xb1K3q6F
	 tfSaJpG4hX+zD1VwtH8Syb/P1Gl6OxLo0FrL42VyGH5MAI23FnvJ53M+hC8269OfjxDU8
	 KhgZjs8MyIF7eMQsnShpGcwH4vTwioeh5q6/7qH8hqlHxZlIh1zBmFXuxzIz/u66WqyKY
	 lPJkUWCbIWiRSg3Vg7g/A6DOb9bmj7+OqmJdxDvMy7+xHE6GfFR9f8PVHV4iLPpk8ci4P
	 i9W8RgScoflR/VPPfo/BSb7Zdd5w/sgpQGt201SjDCDBMbmHhwbFMmizlAJiTbSZOuw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798713813;
	bh=Q1x9AlLqvh/tkrV33M70XQRSIGmtiLQDODjTgXVBN0w=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CBuBLf+GpYeBGlCp8xJhvLrPd95e+6IxaaE5IbRtq7cicj02+JCw13ccZlYzHVUNk
	 g5qPBjdp4ri/2C8v2Gz/PhWUfl5EZeoDeWOKrSlI0HB2d1OM19T3fwuPLLwGOiEy3C
	 4o3gy9LZpwTkcMx3bi7O0Z76TNxUSBpQuMzkQCb8FL/7rfFTTIrdWBy9Fo86bDWXnX
	 AOdJoxS87F3S5aa6CTUuuoYk8pcC2Nt/KLFDXRgK/fWKsiPPSI5khgv8KjsP1VUkdA
	 lRcngzWe0WIIechKw+i9KQD4izjBdpCN46Aiea8hHRhTA1hvhSdkmwh2jIJRwql6NR
	 wfQ1NLCXdT7bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AA0C60663;
	Thu, 31 Dec 2026 10:43:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F38E8D7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:43:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5A9880AAB
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:43:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Scgv9ZE3m6NT for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 10:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DBC6A806E8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DBC6A806E8
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:43:30 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 63AC419F59C;
 Thu, 31 Dec 2026 11:43:27 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 11:43:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 11:43:27 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231025610.35550-1-jerrysteve1101@gmail.com>
References: <20261231025610.35550-1-jerrysteve1101@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <7eea09bf33d4f998fcb6c9eaedb9440e@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/fastfetch: update the kernel
 headers patch Upstream tag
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

On 31/12/2026 03:56, Jun Yan wrote:
> The patch was merged into fastfetch, so point to the commit instead of
> the pull request.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
